import { defineConfig } from "astro/config";
import starlight from "@astrojs/starlight";

export default defineConfig({
  site: "https://charx.example.com",
  integrations: [
    starlight({
      title: "charx",
      description: "Tiny ASCII predicates. Immaculate pattern energy.",
      favicon: "/favicon.svg",
      customCss: ["./src/styles/custom.css"],
      social: [
        {
          icon: "github",
          label: "GitHub",
          href: "https://github.com/AliSajid/charx",
        },
      ],
      editLink: {
        baseUrl: "https://github.com/AliSajid/charx/edit/main/docs/",
      },
      sidebar: [
        {
          label: "Start here",
          items: [
            { label: "The ASCII Awakening", slug: "index" },
            { label: "Installation & first contact", slug: "getting-started" },
            { label: "Comparison", slug: "the-missing-ampersand" },
          ],
        },
        {
          label: "Field manual",
          items: [
            { label: "Pattern recipes", slug: "guides/patterns" },
            { label: "Real-world questions", slug: "real-world" },
            { label: "API reference", slug: "reference" },
            { label: "Compatibility & scope", slug: "compatibility" },
          ],
        },
        {
          label: "The project",
          items: [{ label: "Contributing", slug: "contributing" }],
        },
      ],
    }),
  ],
});
