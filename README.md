This is a [Next.js](https://nextjs.org) project bootstrapped with [`create-next-app`](https://nextjs.org/docs/app/api-reference/cli/create-next-app).

## Dokon Hisobchi - Shop Accountant

A shop management application built with Next.js and Supabase.

## Database Setup

This project uses Supabase as the database. The schema includes tables for products, sales, and sale items.

### 1. Create a Supabase Project

1. Go to [supabase.com](https://supabase.com) and create a new project.
2. Note down your project URL and anon key.

### 2. Environment Variables

Create a `.env.local` file in the root directory and add:

```
NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
```

### 3. Apply Database Schema

The database schema is defined in `supabase/migrations/20240427150000_initial_schema.sql`.

To apply it to your Supabase project:

1. Install Supabase CLI (if not already installed).
2. Link your project: `supabase link --project-ref your-project-ref`
3. Push the migration: `supabase db push`

Alternatively, you can run the SQL directly in the Supabase SQL editor.

### 4. Storage Bucket

Create a storage bucket named `product-images` in your Supabase dashboard for product images.

## Getting Started

First, install dependencies:

```bash
npm install
```

Then, run the development server:

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) with your browser to see the result.

## Database Tables

- **products**: Stores product information (name, prices, measurement type, image)
- **sales**: Records daily sales totals and profits
- **sale_items**: Details of what was sold in each sale

## Learn More

To learn more about Next.js, take a look at the following resources:

- [Next.js Documentation](https://nextjs.org/docs) - learn about Next.js features and API.
- [Learn Next.js](https://nextjs.org/learn) - an interactive Next.js tutorial.

You can check out [the Next.js GitHub repository](https://github.com/vercel/next.js) - your feedback and contributions are welcome!

## Deploy on Vercel

The easiest way to deploy your Next.js app is to use the [Vercel Platform](https://vercel.com/new?utm_medium=default-template&filter=next.js&utm_source=create-next-app&utm_campaign=create-next-app-readme) from the creators of Next.js.

Check out our [Next.js deployment documentation](https://nextjs.org/docs/app/building-your-application/deploying) for more details.
