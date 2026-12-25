import type { Metadata } from "next";
import "./globals.css";
import Header from "@/components/Header";
import Footer from "@/components/Footer";
export const metadata: Metadata = { metadataBase: new URL(process.env.NEXT_PUBLIC_SITE_URL || "https://himachaltravelguide.com"), title: { default: "Traveling Himachal Pradesh | Explore the Himalayas", template: "%s | Traveling Himachal Pradesh" }, description: "Discover Himachal Pradesh with destination guides, sightseeing ideas, travel packages and local trip planning.", openGraph: { type:"website", siteName:"Traveling Himachal Pradesh", title:"Traveling Himachal Pradesh", description:"Discover the mountains, culture and destinations of Himachal Pradesh." } };
export default function RootLayout({children}:{children:React.ReactNode}){return <html lang="en"><body><Header/><main>{children}</main><Footer/></body></html>}