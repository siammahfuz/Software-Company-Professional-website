<?php

namespace Database\Seeders;

use App\Models\Project;
use App\Models\ProjectCategory;
use App\Models\ProjectImage;
use Illuminate\Database\Seeder;

class ProjectSeeder extends Seeder
{
    public function run(): void
    {
        $categories = [
            ['E-commerce', 'ecommerce', 'Online stores, marketplaces and product-led commerce platforms.', '#0756D8', 1],
            ['Business Systems', 'business-systems', 'CRM, HRM, invoicing and operational management platforms.', '#1685FF', 2],
            ['Education', 'education', 'Learning, course delivery and school management platforms.', '#0EA5A4', 3],
        ];

        foreach ($categories as [$name, $slug, $description, $color, $order]) {
            ProjectCategory::updateOrCreate(['slug' => $slug], compact('name', 'description', 'color') + ['sort_order' => $order]);
        }

        $ecommerce = ProjectCategory::where('slug', 'ecommerce')->value('id');
        $business = ProjectCategory::where('slug', 'business-systems')->value('id');
        $education = ProjectCategory::where('slug', 'education')->value('id');

        $projects = [
            [
                'project_category_id' => $ecommerce,
                'title' => 'E-Commerce Website',
                'slug' => 'ecommerce-website',
                'cover_image' => 'assets/images/projects/ecommerce-website.jpg',
                'short_description' => 'A complete online store with product discovery, secure checkout, order tracking and a full administration suite.',
                'description' => '<p>This full-stack e-commerce platform was built to demonstrate how a modern online store can combine a polished storefront with dependable operational controls. The application covers the complete commerce lifecycle — from product discovery and wishlists to checkout, payment and fulfilment — in one integrated Laravel and Vue.js system.</p><p>The storefront is built around fast product discovery. Customers can browse structured categories, filter by price and rating, compare product details and move between a basket and wishlist without friction. The checkout flow supports saved addresses and multiple payment options, while the customer account area provides order history and status tracking.</p><p>On the operational side, the administration dashboard gives the store team control over products, stock levels, orders, discount codes, customers and role-based access. The architecture was intentionally designed for extension: marketplace support, subscription billing and warehouse-level inventory synchronisation can be added without reworking the core domain.</p><h3>Project scope</h3><ul><li>Customer storefront and account area</li><li>Product, variant and inventory management</li><li>Cart, checkout and payment integration</li><li>Order lifecycle and fulfilment tracking</li><li>Admin dashboard with role-based access</li></ul>',
                'technologies' => ['Laravel', 'Vue.js', 'MySQL', 'Stripe', 'PayPal', 'Bootstrap'],
                'features' => [
                    'Product catalogue with category, price and rating filters',
                    'Product detail pages with image galleries and variants',
                    'Shopping cart, wishlist and saved addresses',
                    'Secure checkout with Stripe and PayPal integration',
                    'Customer accounts with order history and tracking',
                    'Reviews and ratings',
                    'Coupons, discounts and promotional pricing',
                    'Admin dashboard for products, orders, customers and stock',
                    'Role-based access control',
                    'Responsive mobile-first interface',
                ],
                'github_url' => 'https://github.com/siammahfuz/E-commerce-website',
                'completed_at' => '2024-06-01',
                'is_featured' => true,
                'sort_order' => 1,
            ],
            [
                'project_category_id' => $ecommerce,
                'title' => 'Garments Products Selling Website',
                'slug' => 'garments-products-selling-website',
                'cover_image' => 'assets/images/projects/garments-website.jpg',
                'short_description' => 'A fashion and garments storefront designed around size, colour and fit, with inventory controls built for retail.',
                'description' => '<p>Built for the garments sector, this platform addresses the details that general e-commerce software usually ignores: size charts, fabric information, colour and fit variants, and inventory that changes quickly across seasons.</p><p>Customers can browse men’s, women’s and kids’ collections, filter by size and colour, and view rich product detail pages before checking out. The backend gives the retail team a practical view of stock and orders so that promotional activity does not create overselling or fulfilment surprises.</p><p>The front end is mobile-first, recognising that fashion discovery frequently happens on a phone, and the catalogue architecture supports seasonal collections and future multi-vendor expansion.</p><h3>Project scope</h3><ul><li>Garments-specific catalogue and variants</li><li>Size chart and fabric information</li><li>Advanced filter and search experience</li><li>Inventory and order management</li></ul>',
                'technologies' => ['Laravel', 'Vue.js', 'MySQL', 'Stripe', 'PayPal'],
                'features' => [
                    'Category-led catalogue for men, women and kids',
                    'Size, colour and fit variants',
                    'Size charts and fabric details',
                    'Advanced search and filtering',
                    'Wishlist and shopping cart',
                    'Secure checkout with multiple payment options',
                    'Order confirmation and tracking',
                    'Inventory and stock management',
                    'Seasonal promotions and discounts',
                    'Responsive mobile-first design',
                ],
                'github_url' => 'https://github.com/siammahfuz/Garments-products-selling-website',
                'completed_at' => '2024-08-15',
                'is_featured' => true,
                'sort_order' => 2,
            ],
            [
                'project_category_id' => $education,
                'title' => 'Online Course Selling Website',
                'slug' => 'online-course-selling-website',
                'cover_image' => 'assets/images/projects/course-website.jpg',
                'short_description' => 'A learning platform for course discovery, secure enrollment, video delivery and student progress tracking.',
                'description' => '<p>This online learning platform connects instructors and students in a structured course marketplace. Students can explore the catalogue, preview lessons, enrol securely and continue learning from a personal dashboard.</p><p>Instructors receive tools to publish course content, manage lessons and monitor enrolment, while administrators oversee categories, payments and platform reporting. Progress tracking gives students a clear sense of momentum, and certificates recognise completed programmes.</p><p>The system is designed to grow beyond a simple video library: subscription access, live sessions, drip content and discussion communities can be layered onto the existing course model.</p><h3>Project scope</h3><ul><li>Course catalogue and instructor profiles</li><li>Secure enrolment and payment</li><li>Lesson delivery and progress tracking</li><li>Certificates and student dashboard</li></ul>',
                'technologies' => ['Laravel', 'Vue.js', 'MySQL', 'Stripe', 'PayPal', 'Video streaming'],
                'features' => [
                    'Course catalogue with categories and skill levels',
                    'Instructor profiles and course management',
                    'Course detail pages with previews and syllabus',
                    'Secure enrollment and checkout',
                    'Video lesson delivery',
                    'Student progress tracking',
                    'Certificates on completion',
                    'Reviews and ratings',
                    'Admin dashboard for courses, users and payments',
                    'Responsive learning experience',
                ],
                'github_url' => 'https://github.com/siammahfuz/online-course-selling-website',
                'completed_at' => '2024-10-10',
                'is_featured' => true,
                'sort_order' => 3,
            ],
            [
                'project_category_id' => $business,
                'title' => 'CRM — Customer Relationship Management',
                'slug' => 'crm-customer-relationship-management',
                'cover_image' => 'assets/images/projects/crm-system.jpg',
                'short_description' => 'A sales-focused CRM with lead capture, visual pipelines, activity tracking and customer 360° reporting.',
                'description' => '<p>This CRM was designed to give sales teams a practical alternative to spreadsheets and scattered inboxes. Contacts, companies, leads and opportunities live in one system, with a visual pipeline that makes the state of every deal immediately clear.</p><p>Every interaction — call, email, meeting or note — can be recorded against the customer timeline. Tasks and reminders keep follow-ups moving, while role-based access ensures that sales representatives, managers and administrators see the right information.</p><p>Reporting converts day-to-day activity into management insight: pipeline value, conversion rates, source performance and revenue forecasts. The data model supports custom pipelines and future AI-assisted lead scoring.</p><h3>Project scope</h3><ul><li>Contact and company management</li><li>Lead capture and qualification</li><li>Visual deal pipeline</li><li>Activity tracking and follow-ups</li><li>Sales reporting</li></ul>',
                'technologies' => ['Laravel', 'Vue.js', 'MySQL', 'Chart.js', 'Email integration'],
                'features' => [
                    'Contact and company management',
                    'Lead capture from web forms',
                    'Drag-and-drop opportunity pipeline',
                    'Activity timeline for calls, emails and meetings',
                    'Tasks and follow-up reminders',
                    'Notes and file attachments',
                    'CSV contact import',
                    'Role-based access for reps and managers',
                    'Sales and activity reporting',
                    'Customer 360° view',
                ],
                'github_url' => 'https://github.com/siammahfuz/CRM-Customer-Relationship-Management',
                'completed_at' => '2024-12-05',
                'is_featured' => true,
                'sort_order' => 4,
            ],
            [
                'project_category_id' => $business,
                'title' => 'HRM — Human Resource Management',
                'slug' => 'hrm-human-resource-management',
                'cover_image' => 'assets/images/projects/hrm-system.jpg',
                'short_description' => 'An HR platform covering employee records, attendance, leave, payroll inputs and performance workflows.',
                'description' => '<p>This HRM system brings the employee lifecycle into one secure platform. HR teams can maintain accurate employee records, manage departments and designations, and run attendance and leave processes without relying on manual registers.</p><p>Managers gain visibility into team attendance, pending approvals and performance reviews, while employees can access their own profile, request leave and download payslips through a self-service portal.</p><p>The system was built with multi-branch operations in mind. Shift schedules, holidays and approval chains can be configured to match the organisation rather than forcing the organisation to match the software.</p><h3>Project scope</h3><ul><li>Employee directory and documents</li><li>Attendance and shift tracking</li><li>Leave requests and approvals</li><li>Payroll inputs and payslips</li><li>Performance and onboarding</li></ul>',
                'technologies' => ['Laravel', 'Vue.js', 'MySQL', 'PDF generation', 'Email/SMS'],
                'features' => [
                    'Employee profiles and organisational directory',
                    'Department and designation management',
                    'Attendance tracking with shift support',
                    'Leave request and approval workflow',
                    'Payroll inputs and payslip generation',
                    'Holiday and working calendar',
                    'Document management',
                    'Onboarding checklists',
                    'Performance review workflow',
                    'Employee self-service portal',
                ],
                'github_url' => 'https://github.com/siammahfuz/HRM-Human-Resource-Management-System',
                'completed_at' => '2025-02-20',
                'is_featured' => true,
                'sort_order' => 5,
            ],
            [
                'project_category_id' => $business,
                'title' => 'Invoice Management System',
                'slug' => 'invoice-management-system',
                'cover_image' => 'assets/images/projects/invoice-system.jpg',
                'short_description' => 'Automated invoicing, payment tracking and receivables reporting for service businesses.',
                'description' => '<p>This invoice management platform replaces manual billing with a controlled, auditable workflow. Invoices are generated from reusable templates with line items, tax rules and sequential numbering, then delivered to clients with a clear payment status.</p><p>Finance teams can track paid, unpaid and partially paid invoices, issue credit notes and schedule reminders for overdue accounts. Clients receive a portal where they can review invoice history, download documents and settle payments online.</p><p>Reporting brings receivables ageing, revenue trends and tax summaries into one place, reducing the month-end reconciliation burden and giving leadership a reliable view of cash flow.</p><h3>Project scope</h3><ul><li>Quotation and invoice generation</li><li>Payment tracking and reminders</li><li>Client portal</li><li>Receivables and revenue reporting</li></ul>',
                'technologies' => ['Laravel', 'Vue.js', 'MySQL', 'Stripe', 'PDF engine'],
                'features' => [
                    'Client and vendor management',
                    'Quotations, invoices and credit notes',
                    'Line items, tax and discount handling',
                    'PDF invoice templates',
                    'Payment status tracking',
                    'Recurring invoices',
                    'Overdue reminders',
                    'Expense recording',
                    'Client payment portal',
                    'Receivables ageing and revenue reports',
                ],
                'github_url' => 'https://github.com/siammahfuz/Invoice-Management-System',
                'completed_at' => '2025-04-12',
                'is_featured' => true,
                'sort_order' => 6,
            ],
            [
                'project_category_id' => $education,
                'title' => 'School Management System',
                'slug' => 'school-management-system',
                'cover_image' => 'assets/images/projects/school-system.jpg',
                'short_description' => 'A complete academic and administrative platform for admissions, attendance, exams, fees and parent communication.',
                'description' => '<p>This school management system was built to connect academic and administrative operations in a single platform. Admissions, class and section management, timetables, attendance, exams and fee collection all share one consistent data model.</p><p>Teachers can record attendance and marks efficiently, administrators can generate report cards and fee receipts, and parents receive a portal with visibility into their child’s progress and school notices.</p><p>The platform also supports library issue and return, transport routes and staff records, making it a practical operating system for a school rather than a narrow add-on.</p><h3>Project scope</h3><ul><li>Admissions and student records</li><li>Classes, sections and timetables</li><li>Attendance, exams and results</li><li>Fees, library and transport</li><li>Parent and student portals</li></ul>',
                'technologies' => ['Laravel', 'Vue.js', 'MySQL', 'PDF generation', 'SMS/Email'],
                'features' => [
                    'Student admission and enrollment',
                    'Class and section management',
                    'Timetable and schedule builder',
                    'Attendance tracking',
                    'Exam scheduling and mark entry',
                    'Report cards and grade generation',
                    'Fee collection and receipts',
                    'Teacher and staff profiles',
                    'Notice board and announcements',
                    'Parent and student portal',
                ],
                'github_url' => 'https://github.com/siammahfuz/School-Management-System',
                'completed_at' => '2025-06-18',
                'is_featured' => true,
                'sort_order' => 7,
            ],
        ];

        foreach ($projects as $project) {
            $record = Project::updateOrCreate(
                ['slug' => $project['slug']],
                array_merge($project, ['is_published' => true])
            );

            $record->images()->delete();

            foreach ([1, 2] as $index) {
                $record->images()->create([
                    'image_path' => 'assets/images/projects/gallery/'.$project['slug'].'-'.$index.'.svg',
                    'caption' => $project['title'].' — interface preview '.$index,
                    'sort_order' => $index,
                ]);
            }
        }
    }
}
