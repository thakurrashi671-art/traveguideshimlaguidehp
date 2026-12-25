import type { Config } from "tailwindcss";
const config: Config = { content: ["./app/**/*.{js,ts,jsx,tsx,mdx}", "./components/**/*.{js,ts,jsx,tsx,mdx}"], theme: { extend: { colors: { pine: "#173f35", saffron: "#e9a23b", mist: "#f4f7f5" }, boxShadow: { soft: "0 16px 50px rgba(18,54,44,.10)" } } }, plugins: [] };
export default config;