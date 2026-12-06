<?php

namespace App\Support;

use DOMDocument;
use DOMElement;
use DOMNode;
use DOMText;

class HtmlSanitizer
{
    /**
     * Tags permitted in rich-text content. Everything else is removed while
     * preserving the text inside it.
     */
    private const ALLOWED_TAGS = [
        'p', 'br', 'strong', 'b', 'em', 'i', 'u', 's', 'ul', 'ol', 'li',
        'h2', 'h3', 'h4', 'blockquote', 'a', 'code', 'pre', 'hr',
        'figure', 'figcaption', 'img', 'table', 'thead', 'tbody', 'tr', 'th', 'td',
    ];

    private const ALLOWED_ATTRIBUTES = [
        'href', 'title', 'target', 'rel', 'src', 'alt', 'width', 'height',
        'colspan', 'rowspan',
    ];

    private const DANGEROUS_TAGS = [
        'script', 'style', 'iframe', 'object', 'embed', 'form', 'input',
        'textarea', 'select', 'button', 'link', 'meta', 'base', 'svg', 'math',
    ];

    /**
     * Remove executable or unwanted markup from administrative rich text.
     */
    public static function clean(?string $html): string
    {
        $html = trim((string) $html);

        if ($html === '') {
            return '';
        }

        // Remove dangerous elements together with their contents so that
        // script/style bodies never leak into the rendered page as text.
        $html = preg_replace(
            '#<(script|style|iframe|object|embed|svg|math|form|textarea|select|button)\b[^>]*>.*?</\1\s*>#is',
            '',
            $html
        ) ?? '';

        $html = preg_replace(
            '#<(script|style|iframe|object|embed|svg|math|form|textarea|select|button)\b[^>]*/?>#is',
            '',
            $html
        ) ?? '';

        $allowed = '<'.implode('><', self::ALLOWED_TAGS).'>';
        $stripped = strip_tags($html, $allowed);

        $document = new DOMDocument('1.0', 'UTF-8');
        $previous = libxml_use_internal_errors(true);

        $document->loadHTML(
            '<?xml encoding="utf-8" ?><div>'.$stripped.'</div>',
            LIBXML_HTML_NOIMPLIED | LIBXML_HTML_NODEFDTD
        );

        libxml_clear_errors();
        libxml_use_internal_errors($previous);

        $wrapper = $document->getElementsByTagName('div')->item(0);

        if (! $wrapper) {
            return '';
        }

        self::sanitizeNode($wrapper, $document);

        $output = '';

        foreach ($wrapper->childNodes as $child) {
            $output .= $document->saveHTML($child);
        }

        return trim($output);
    }

    private static function sanitizeNode(DOMNode $node, DOMDocument $document): void
    {
        foreach (iterator_to_array($node->childNodes) as $child) {
            if ($child instanceof DOMText) {
                continue;
            }

            if (! $child instanceof DOMElement) {
                $node->removeChild($child);
                continue;
            }

            $tag = strtolower($child->tagName);

            if (in_array($tag, self::DANGEROUS_TAGS, true)) {
                $node->removeChild($child);
                continue;
            }

            if (! in_array($tag, self::ALLOWED_TAGS, true)) {
                // Unwrap unknown formatting containers while preserving their text.
                while ($child->firstChild) {
                    $node->insertBefore($child->firstChild, $child);
                }
                $node->removeChild($child);
                continue;
            }

            foreach (iterator_to_array($child->attributes) as $attribute) {
                $name = strtolower($attribute->name);
                $value = trim($attribute->value);

                if (! in_array($name, self::ALLOWED_ATTRIBUTES, true)) {
                    $child->removeAttribute($attribute->name);
                    continue;
                }

                if (in_array($name, ['href', 'src'], true)
                    && preg_match('/^\s*(javascript|data|vbscript):/i', $value)) {
                    $child->removeAttribute($attribute->name);
                }
            }

            if ($tag === 'a' && $child->getAttribute('target') === '_blank') {
                $child->setAttribute('rel', 'noopener noreferrer');
            }

            self::sanitizeNode($child, $document);
        }
    }
}
