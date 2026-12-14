import { h } from 'vue'
import DefaultTheme from 'vitepress/theme'
import type { Theme } from 'vitepress'
// Bundled with the site (no CDN at runtime); same type pairing as the sibling sites.
import '@fontsource-variable/inter'
import '@fontsource-variable/jetbrains-mono'
import './custom.css'
import ApiSpec from './components/ApiSpec.vue'
import ChannelSwitch from './components/ChannelSwitch.vue'
import DevBanner from './components/DevBanner.vue'

export default {
  extends: DefaultTheme,
  Layout: () =>
    h(DefaultTheme.Layout, null, {
      'layout-top': () => h(DevBanner),
      // Desktop: in the nav bar. Mobile: a "Version" row under Appearance in the menu
      // (the bar copy hides below 768px; custom.css moves the row above the social links).
      'nav-bar-content-before': () => h(ChannelSwitch),
      'nav-screen-content-after': () => h(ChannelSwitch, { variant: 'screen' }),
    }),
  enhanceApp({ app }) {
    app.component('ApiSpec', ApiSpec)
  },
} satisfies Theme
