# Project code summary

Generated on: 2027-01-01 17:20:09 +0100

## Overview

```mermaid
flowchart LR
  n_components_orbat_branch["components/orbat-branch"] --> n_components_orbat_node["components/orbat-node"]
  n_components_orbat_join_date["components/orbat-join-date"] --> n__admin_users__id_orbat_join_date["/admin/users/:id/orbat-join-date"]
  n_components_orbat_node["components/orbat-node"] --> n__uniform__id_png["/uniform/:id.png"]
  n_components_orbat_node["components/orbat-node"] --> n__user_badges__id_json["/user-badges/:id.json"]
  n_components_orbat_tree["components/orbat-tree"] --> n_components_orbat_branch["components/orbat-branch"]
  n_connectors_admin_user_below_names_orbat_join_date["connectors/admin-user-below-names/orbat-join-date"] --> n_components_orbat_join_date["components/orbat-join-date"]
  n_controllers_admin_plugins_orbat["controllers/admin-plugins/orbat"] --> n_templates_admin_plugins_orbat["templates/admin-plugins/orbat"]
  n_controllers_admin_plugins_orbat["controllers/admin-plugins/orbat"] --> n__admin_site_settings_orbat_json["/admin/site_settings/orbat_json"]
  n_controllers_admin_plugins_orbat["controllers/admin-plugins/orbat"] --> n__admin_plugins_orbat_preview["/admin/plugins/orbat/preview"]
  n_controllers_admin_plugins_orbat["controllers/admin-plugins/orbat"] --> n__admin_plugins_orbat_restore["/admin/plugins/orbat/restore"]
  n_controllers_admin_plugins_orbat["controllers/admin-plugins/orbat"] --> n__admin_site_settings__id["/admin/site_settings/:id"]
  n_routes_admin_plugins_orbat["routes/admin-plugins/orbat"] --> n_templates_admin_plugins_orbat["templates/admin-plugins/orbat"]
  n_routes_admin_plugins_orbat["routes/admin-plugins/orbat"] --> n__admin_plugins_orbat_config_json["/admin/plugins/orbat/config.json"]
  n_routes_orbat["routes/orbat"] --> n_templates_orbat["templates/orbat"]
  n_routes_orbat["routes/orbat"] --> n__orbat_json["/orbat.json"]
  n_templates_admin_plugins_orbat["templates/admin-plugins/orbat"] --> n_components_orbat_tree["components/orbat-tree"]
  n_templates_orbat["templates/orbat"] --> n_components_orbat_tree["components/orbat-tree"]
  n_Discourse_events["Discourse events"] --> n_Orbat__Service_clear_cache["Orbat::Service.clear_cache"]
  n_orbat_public_data["orbat/public#data"] --> n_Orbat__Service_cached_tree["Orbat::Service.cached_tree"]
  n_orbat_admin_show["orbat/admin#show"] --> n_Orbat__Service_preview["Orbat::Service.preview"]
  n_orbat_admin_preview["orbat/admin#preview"] --> n_Orbat__Service_preview["Orbat::Service.preview"]
  n_orbat_admin_restore["orbat/admin#restore"] --> n_Orbat__Service_clear_cache["Orbat::Service.clear_cache"]
  n_orbat_admin_restore["orbat/admin#restore"] --> n_Orbat__Service_cached_tree["Orbat::Service.cached_tree"]
  n_orbat_admin_users_update_join_date["orbat/admin_users#update_join_date"] --> n_Orbat__Service_clear_cache["Orbat::Service.clear_cache"]
  n__orbat["/orbat"] --> n_orbat_public_index["orbat/public#index"]
  n__orbat_json["/orbat.json"] --> n_orbat_public_data["orbat/public#data"]
  n__admin_plugins_orbat["/admin/plugins/orbat"] --> n_admin_plugins_index["admin/plugins#index"]
  n__admin_plugins_orbat_config_json["/admin/plugins/orbat/config.json"] --> n_orbat_admin_show["orbat/admin#show"]
  n__admin_plugins_orbat_preview["/admin/plugins/orbat/preview"] --> n_orbat_admin_preview["orbat/admin#preview"]
  n__admin_plugins_orbat_restore["/admin/plugins/orbat/restore"] --> n_orbat_admin_restore["orbat/admin#restore"]
  n__admin_users__id_orbat_join_date["/admin/users/:id/orbat-join-date"] --> n_orbat_admin_users_update_join_date["orbat/admin_users#update_join_date"]
```

## Files

```text
.gitattributes
README.md
assets/
  javascripts/
    discourse/
      components/
        orbat-branch.gjs
        orbat-join-date.gjs
        orbat-node.gjs
        orbat-tree.gjs
      connectors/
        admin-user-below-names/
          orbat-join-date.gjs
      controllers/
        admin-plugins/
          orbat.js
      discourse-orbat-admin-route-map.js
      discourse-orbat-route-map.js
      initializers/
        orbat-fullwidth.js
        orbat-theme.js
      routes/
        admin-plugins/
          orbat.js
        orbat.js
      services/
        orbat-uniform-preview-cache.js
      templates/
        admin-plugins/
          orbat.gjs
        orbat.gjs
  stylesheets/
    common/
      orbat.scss
config/
  locales/
    client.en.yml
    server.en.yml
  settings.yml
generate_code_summary.sh
lib/
  orbat/
    service.rb
plugin.rb
public/
  images/
    common/
      13AASR.png
      16CSMR.png
      16CSMRv2.png
      16th_air_assault.svg
      216PS.png
      3lsr_sec.svg
      7RHA.png
      HQ.png
      ITC.png
      JFIST.png
      JHC.png
      MI.png
      PF.png
      REME.png
      RLC.png
      ab_art_batt.svg
      ab_fst.svg
      ab_inf_coy.svg
      ab_inf_css_pl.svg
      ab_inf_logi_eod_sec.svg
      ab_inf_mdcl_sec.svg
      ab_inf_ms_pl.svg
      ab_inf_ms_sec.svg
      ab_inf_pl.svg
      ab_inf_sec.svg
      ab_inf_sig_sec.svg
      ab_inf_sup_sec.svg
      adm_pl.svg
      atts_coy.svg
      black_1.png
      black_2.png
      black_3.png
      black_4.png
      black_hq.png
      blue_1.png
      blue_2.png
      blue_3.png
      blue_hq.png
      green_1.png
      green_2.png
      green_3.png
      green_hq.png
      hq.png
      itc_sec.svg
      media_ft.svg
      media_sec.svg
      mi_ft.svg
      red_1.png
      red_2.png
      red_3.png
      red_hq.png
      reme_sec.svg
      rlc_ft.svg
      rlc_sec.svg
      rot_wing_coy.svg
      rro_ft.svg
      rro_sec.svg
spec/
  lib/
    orbat/
      service_spec.rb
  plugin_events_spec.rb
```

## Code

### assets/javascripts/discourse/components/orbat-branch.gjs

````js
import Component from "@glimmer/component";
import { registerDestructor } from "@ember/destroyable";
import { concat } from "@ember/helper";
import { action } from "@ember/object";
import didInsert from "@ember/render-modifiers/modifiers/did-insert";
import didUpdate from "@ember/render-modifiers/modifiers/did-update";
import { scheduleOnce } from "@ember/runloop";
import { trustHTML } from "@ember/template";
import OrbatNode from "./orbat-node";

export default class OrbatBranch extends Component {
  constructor() {
    super(...arguments);
    registerDestructor(this, () => this.#teardown());
  }

  get node() {
    return this.args.node || {};
  }

  get display() {
    return this.args.display || {};
  }

  get children() {
    return this.node.children || [];
  }

  get hasChildren() {
    return this.children.length > 0;
  }

  get hasMultipleChildren() {
    return this.children.length > 1;
  }

  get hasSingleChild() {
    return this.hasChildren && !this.hasMultipleChildren;
  }

  get branchStyle() {
    const declarations = [];
    const marginLeft = this.#normalizeSpacing(
      this.node.marginLeft ?? this.node.margin_left
    );
    const marginRight = this.#normalizeSpacing(
      this.node.marginRight ?? this.node.margin_right
    );

    if (marginLeft) {
      declarations.push(`margin-left: ${marginLeft}`);
    }

    if (marginRight) {
      declarations.push(`margin-right: ${marginRight}`);
    }

    if (!declarations.length) {
      return null;
    }

    return trustHTML(`${declarations.join("; ")};`);
  }

  @action
  setupElement(element) {
    this.element = element;
    this._readyNotified = false;
    this.#observeSize(element);
    scheduleOnce("afterRender", this, this.#updateConnectorMetrics);
  }

  @action
  updateElement(element) {
    if (!this.element) {
      this.setupElement(element);
      return;
    }

    this._readyNotified = false;
    scheduleOnce("afterRender", this, this.#updateConnectorMetrics);
  }

  #observeSize(element) {
    if (!element || !window.ResizeObserver) {
      return;
    }

    if (!this.resizeObserver) {
      this.resizeObserver = new ResizeObserver(() => {
        this.#updateConnectorMetrics();
      });
    }

    this.resizeObserver.observe(element);
  }

  #updateConnectorMetrics() {
    const element = this.element;
    if (!element || !element.isConnected) {
      return;
    }

    const prevSibling = element.previousElementSibling;
    const nextSibling = element.nextElementSibling;
    const styles = getComputedStyle(element);
    const horizontalGap = this.#getHorizontalGap(
      element.parentElement,
      styles
    );
    const leftMarginValue = this.#parsePixelValue(styles.marginLeft);
    const rightMarginValue = this.#parsePixelValue(styles.marginRight);
    const leftMargin = Number.isFinite(leftMarginValue) ? leftMarginValue : 0;
    const rightMargin = Number.isFinite(rightMarginValue) ? rightMarginValue : 0;
    const leftGap =
      prevSibling && this.#isSameRow(prevSibling, element)
        ? horizontalGap / 2 + leftMargin
        : 0;
    const rightGap =
      nextSibling && this.#isSameRow(nextSibling, element)
        ? horizontalGap / 2 + rightMargin
        : 0;

    const width = element.offsetWidth;
    if (!width) {
      element.style.setProperty("--orbat-connector-left-gap", `${leftGap}px`);
      element.style.setProperty("--orbat-connector-right-gap", `${rightGap}px`);
      return;
    }

    const connectorWidthValue = parseFloat(
      styles.getPropertyValue("--orbat-connector-width")
    );
    const connectorWidth =
      Number.isFinite(connectorWidthValue) && connectorWidthValue > 0
        ? connectorWidthValue
        : 1;
    const verticalLeft = Math.max(
      0,
      Math.floor((width - connectorWidth) / 2)
    );
    const leftSpan = Math.max(0, verticalLeft);
    const rightSpan = Math.max(0, width - verticalLeft - connectorWidth);

    element.style.setProperty("--orbat-connector-offset", `${verticalLeft}px`);
    element.style.setProperty("--orbat-connector-left-span", `${leftSpan}px`);
    element.style.setProperty("--orbat-connector-right-span", `${rightSpan}px`);
    element.style.setProperty(
      "--orbat-connector-vertical-left",
      `${verticalLeft}px`
    );
    element.style.setProperty("--orbat-connector-left-gap", `${leftGap}px`);
    element.style.setProperty("--orbat-connector-right-gap", `${rightGap}px`);

    this.#notifyReadyOnce();
  }

  #getHorizontalGap(parentElement, elementStyles) {
    if (!parentElement) {
      return 0;
    }

    const parentStyles = getComputedStyle(parentElement);
    const candidates = [
      parentStyles.columnGap,
      parentStyles.gap,
      parentStyles.gridColumnGap,
    ];

    for (const candidate of candidates) {
      const parsed = this.#parsePixelValue(candidate);
      if (Number.isFinite(parsed) && parsed >= 0) {
        return parsed;
      }
    }

    const fallback = this.#parsePixelValue(
      elementStyles?.getPropertyValue("--orbat-node-gap")
    );

    return Number.isFinite(fallback) && fallback >= 0 ? fallback : 0;
  }

  #parsePixelValue(value) {
    if (value === null || value === undefined) {
      return NaN;
    }

    if (typeof value === "number") {
      return value;
    }

    const parsed = parseFloat(value);
    return Number.isFinite(parsed) ? parsed : NaN;
  }

  #normalizeSpacing(value) {
    if (value === null || value === undefined) {
      return null;
    }

    if (typeof value === "number") {
      return `${value}px`;
    }

    const raw = `${value}`.trim();
    if (!raw) {
      return null;
    }

    if (/^-?\d+(\.\d+)?$/.test(raw)) {
      return `${raw}px`;
    }

    return raw;
  }

  #isSameRow(sibling, element) {
    if (!sibling || !element) {
      return false;
    }

    return Math.abs(sibling.offsetTop - element.offsetTop) < 1;
  }

  #notifyReadyOnce() {
    if (this._readyNotified) {
      return;
    }

    this._readyNotified = true;

    const callback = this.args.notifyReady;
    if (typeof callback === "function") {
      callback();
    }
  }

  #teardown() {
    if (this.resizeObserver) {
      this.resizeObserver.disconnect();
      this.resizeObserver = null;
    }
    this.element = null;
  }

  <template>
    <li
      class={{concat
        "orbat-branch__item"
        (if this.hasChildren " orbat-branch__item--has-children" "")
        (if this.hasSingleChild " orbat-branch__item--single-child" "")
      }}
      style={{this.branchStyle}}
      {{didInsert this.setupElement}}
      {{didUpdate this.updateElement this.children.length}}
    >
      <div class="orbat-branch__node">
        <OrbatNode @node={{this.node}} @display={{this.display}} />
      </div>

      {{#if this.hasChildren}}
        <ul class={{concat "orbat-branch__children " (if this.hasMultipleChildren "orbat-branch__children--multi" "")}}>
          {{#each this.children key="id" as |child|}}
            <OrbatBranch
              @node={{child}}
              @display={{this.display}}
              @notifyReady={{@notifyReady}}
            />
          {{/each}}
        </ul>
      {{/if}}
    </li>
  </template>
}

````

### assets/javascripts/discourse/components/orbat-join-date.gjs

````js
import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { action, get } from "@ember/object";
import didUpdate from "@ember/render-modifiers/modifiers/did-update";
import { ajax } from "discourse/lib/ajax";
import { popupAjaxError } from "discourse/lib/ajax-error";
import DButton from "discourse/ui-kit/d-button";
import { i18n } from "discourse-i18n";

export default class OrbatJoinDate extends Component {
  @tracked joinDate = "";
  @tracked isSaving = false;

  constructor() {
    super(...arguments);
    this.joinDate = this.currentDate;
  }

  get user() {
    return this.args.user;
  }

  get currentDate() {
    return (this.user && get(this.user, "orbat_join_date")) || "";
  }

  get hasManualDate() {
    return !!this.currentDate;
  }

  get isDirty() {
    return (this.joinDate || "") !== this.currentDate;
  }

  get saveDisabled() {
    return this.isSaving || !this.isDirty;
  }

  @action
  syncJoinDate() {
    this.joinDate = this.currentDate;
  }

  @action
  updateJoinDate(event) {
    this.joinDate = event.target.value;
  }

  @action
  async saveJoinDate() {
    if (!this.user || this.saveDisabled) {
      return;
    }

    this.isSaving = true;
    try {
      const response = await ajax(
        `/admin/users/${this.user.id}/orbat-join-date`,
        {
          type: "PUT",
          data: { join_date: this.joinDate || "" },
        }
      );
      const nextDate = response?.join_date || "";
      this.user.set("orbat_join_date", nextDate);
      this.joinDate = nextDate;
    } catch (error) {
      popupAjaxError(error);
    } finally {
      this.isSaving = false;
    }
  }

  @action
  removeJoinDate() {
    this.joinDate = "";
    this.saveJoinDate();
  }

  <template>
    <div class="display-row orbat-join-date" {{didUpdate this.syncJoinDate @user.orbat_join_date}}>
      <div class="field">{{i18n "orbat_admin.user_join_date.label"}}</div>
      <div class="value">
        <input
          type="date"
          value={{this.joinDate}}
          disabled={{this.isSaving}}
          {{on "input" this.updateJoinDate}}
        />
      </div>
      <div class="controls">
        <div class="orbat-join-date__controls">
          <DButton
            @label="orbat_admin.user_join_date.save"
            @action={{this.saveJoinDate}}
            @disabled={{this.saveDisabled}}
            class="btn-default btn-small"
          />
          {{#if this.hasManualDate}}
            <DButton
              @label="orbat_admin.user_join_date.remove"
              @action={{this.removeJoinDate}}
              class="btn-danger btn-small"
            />
          {{/if}}
        </div>
        <div class="orbat-join-date__help">
          {{i18n "orbat_admin.user_join_date.help"}}
        </div>
      </div>
    </div>
  </template>
}

````

### assets/javascripts/discourse/components/orbat-node.gjs

````js
import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { registerDestructor } from "@ember/destroyable";
import { concat } from "@ember/helper";
import { action } from "@ember/object";
import didInsert from "@ember/render-modifiers/modifiers/did-insert";
import didUpdate from "@ember/render-modifiers/modifiers/did-update";
import willDestroy from "@ember/render-modifiers/modifiers/will-destroy";
import { service } from "@ember/service";
import { trustHTML } from "@ember/template";
import getURL, { getURLWithCDN } from "discourse/lib/get-url";
import DiscourseURL from "discourse/lib/url";
import { formatUsername } from "discourse/lib/utilities";
import DUserAvatar from "discourse/ui-kit/d-user-avatar";
import { i18n } from "discourse-i18n";

const ADDITIONAL_QUALIFICATIONS_ORDER = Object.freeze([
  "CIC Phase 1",
  "CIC Phase 2",
  "Basic AT",
  "Machine Gunner",
  "Navigation",
  "3rd Class Marksman",
  "2nd Class Marksman",
  "1st Class Marksman",
  "Sharpshooter",
  "Sniper",
  "Basic Signals",
  "Advanced Signaller",
  "CTM",
  "CTM Bronze",
  "CTM Silver",
  "CTM Gold",
  "CMT",
  "Mortar Operator",
  "Mortar Line Commander",
  "Advanced AT",
  "Heavy Weapons Operator",
  "Forward Observer",
  "JTAC",
  "Paratrooper",
  "Freefaller",
  "Parachute Jump Instructor",
  "Pathfinder",
  "Junior Pilot",
  "Senior Pilot",
  "Apache Pilot Qualification",
  "FTCC",
  "CC",
  "SCBC",
  "PSBC",
  "PCBC",
  "ITC Instructor",
]);
const ADDITIONAL_QUALIFICATIONS_ORDER_MAP = new Map(
  ADDITIONAL_QUALIFICATIONS_ORDER.map((name, index) => [name.toLowerCase(), index])
);
const ADDITIONAL_QUALIFICATIONS_IMAGE_MAP = Object.freeze({
  "cic phase 1": "cicp1__v2.png",
  "cic phase 2": "cicp2__v2.png",
  "basic at": "basicat__v2.jpg",
  "machine gunner": "machinegunner__v2.png",
  navigation: "navigation__v2.jpg",
  "3rd class marksman": "3rdclassmarksman__v2.jpg",
  "2nd class marksman": "2ndclassmarksman__v2.jpg",
  "1st class marksman": "1stclassmarksman__v2.jpg",
  "basic signals": "basicsignals__v2.jpg",
  "advanced signaller": "advancedsignals__v2.jpg",
  "mortar operator": "mortaroperator__v2.jpg",
  "mortar line commander": "mortarlinecommander__v2.jpg",
  "advanced at": "advancedat__v2.jpg",
  "heavy weapons operator": "heavyweaponsoperator__v2.png",
  "forward observer": "forwardobserver__v2.jpg",
  jtac: "jtac__v2.jpg",
  freefaller: "freefaller__v2.jpg",
  "parachute jump instructor": "parachutejumpinstructor__v2.jpg",
  pathfinder: "pathfinder__v2.png",
  "apache pilot qualification": "apachepilotqual__v2.png",
});
const PROJECT_UNIFORM_UNIFORM_DATA_MODULE_ID =
  "discourse/plugins/discourse-project-uniform/discourse/uniform-data";

/**
 * @component orbat-node
 * @param {Object} node - Node data from the ORBAT service
 * @param {Object} display - Display preferences inherited from root
 */
export default class OrbatNode extends Component {
  static UNAVAILABLE_PREVIEW_RECHECK_MS = 30_000;
  static AVAILABLE_PREVIEW_RECHECK_MS = 120_000;
  static UNIFORM_PREVIEW_MARGIN_PX = 8;
  static UNIFORM_PREVIEW_GAP_PX = 8;
  static UNIFORM_PREVIEW_PREFETCH_IDLE_TIMEOUT_MS = 250;
  static UNIFORM_PREVIEW_PREFETCH_CONCURRENCY = 4;
  static UNIFORM_PREVIEW_FOCUS_SUPPRESS_MS = 500;
  static UNIFORM_PREVIEW_QUAL_ITEM_WIDTH_PX = 44;
  static UNIFORM_PREVIEW_QUAL_DEFAULT_GAP_PX = 12;
  static UNIFORM_PREVIEW_DEFAULT_WIDTH_PX = 260;
  static UNIFORM_PREVIEW_DEFAULT_HORIZONTAL_PADDING_PX = 16;

  @service siteSettings;
  @service orbatUniformPreviewCache;

  @tracked labelMeasuredWidth = null;
  @tracked forceSingleLineLabel = false;
  @tracked hoveredUniformPreviewKey = null;
  @tracked uniformPreviewLayoutCache = Object.create(null);

  _labelTextElement = null;
  _measureFrame = null;
  _resizeObserver = null;
  _measureCanvas = null;
  _measureContext = null;
  _singleLineLabelAdjustment = false;
  _uniformPreviewLayoutFrames = new Map();
  _uniformPreviewElements = new Map();
  _uniformPreviewResizeObservers = new Map();
  _uniformPreviewSuppressFocusUntilByKey = new Map();
  _uniformPreviewViewportListening = false;
  _boundHandleUniformPreviewViewportChange = null;
  _usersContainerElement = null;
  _uniformPreviewPrefetchIdleId = null;
  _uniformPreviewPrefetchTimeoutId = null;
  _uniformPreviewPrefetchToken = 0;

  constructor(owner, args) {
    super(owner, args);
    this._boundHandleUniformPreviewViewportChange = () => {
      this.#handleUniformPreviewViewportChange();
    };
    registerDestructor(this, () => {
      this._uniformPreviewPrefetchToken += 1;
      this.#cancelUniformPreviewPrefetch();
      this.#clearUniformPreviewLayoutCache();
      this.#cancelAllUniformPreviewLayoutFrames();
      this.#disconnectAllUniformPreviewResizeObservers();
      this._uniformPreviewSuppressFocusUntilByKey.clear();
      this.#teardownUniformPreviewViewportListeners();
    });
  }

  get node() {
    return this.args.node || {};
  }

  get display() {
    return this.args.display || {};
  }

  get tintExclusionList() {
    return this.#normalizeExclusionList(
      this.display.tintExcludeSvgs ?? this.display.tint_exclude_svgs
    );
  }

  get users() {
    return this.node.users || [];
  }

  get showLabel() {
    return this.args.showLabel !== false;
  }

  get shouldShowHeader() {
    return this.showLabel;
  }

  get hasUsers() {
    return this.users.length > 0;
  }

  get showPlaceholder() {
    return !this.hasUsers && !!this.placeholderText;
  }

  get placeholderText() {
    return (
      this.node.placeholder ||
      this.display.emptyLabel ||
      i18n("orbat.node.empty")
    );
  }

  get wrapperClass() {
    const classes = [
      "orbat-node",
      `orbat-node--theme-${this.node.theme || "neutral"}`,
    ];

    if (this.isNodeHidden) {
      classes.push("orbat-node--hidden");
    }

    if (this.hasActiveUniformPreview) {
      classes.push("orbat-node--uniform-preview-active");
    }

    return classes.join(" ");
  }

  get icon() {
    return this.resolveIcon(this.node.icon);
  }

  get hasIcon() {
    return !!this.icon;
  }

  get iconIsSvg() {
    return this.#isSvgAsset(this.node.icon);
  }

  get iconTintEnabled() {
    return this.#normalizeToggle(this.node.iconTint ?? this.node.icon_tint, true);
  }

  get shouldTintIcon() {
    return (
      this.iconIsSvg &&
      this.iconTintEnabled &&
      !this.#isTintExcluded(this.node.icon, this.tintExclusionList)
    );
  }

  get iconFilterEnabled() {
    if (this.#isPngAsset(this.node.icon)) {
      return false;
    }

    const value = this.node.iconFilter ?? this.node.icon_filter;
    if (value === undefined || value === null) {
      return false;
    }

    return !!value;
  }

  get iconClass() {
    const classes = ["orbat-node__icon"];
    if (this.iconFilterEnabled) {
      classes.push("orbat-node__icon--filtered");
    }
    return classes.join(" ");
  }

  get iconSourceClass() {
    return "orbat-node__icon orbat-node__icon--source";
  }

  get badge() {
    return this.resolveIcon(this.node.badge);
  }

  get hasBadge() {
    return !!this.badge;
  }

  get badgeIsSvg() {
    return this.#isSvgAsset(this.node.badge);
  }

  get badgeTintEnabled() {
    return this.#normalizeToggle(this.node.badgeTint ?? this.node.badge_tint, true);
  }

  get shouldTintBadge() {
    return (
      this.badgeIsSvg &&
      this.badgeTintEnabled &&
      !this.#isTintExcluded(this.node.badge, this.tintExclusionList)
    );
  }

  get badgeFilterEnabled() {
    if (this.#isPngAsset(this.node.badge)) {
      return false;
    }

    const value = this.node.badgeFilter ?? this.node.badge_filter;
    if (value === undefined || value === null) {
      return false;
    }

    return !!value;
  }

  get badgeClass() {
    const classes = ["orbat-node__badge"];
    if (this.badgeFilterEnabled) {
      classes.push("orbat-node__badge--filtered");
    }
    return classes.join(" ");
  }

  get badgeSourceClass() {
    return "orbat-node__badge orbat-node__badge--source";
  }

  get hideNode() {
    return !!(this.node.hideNode ?? this.node.meta?.hideNode);
  }

  get isNodeHidden() {
    return !!this.hideNode;
  }

  get maxLabelWidth() {
    return this.hasIcon ? 80 : 96;
  }

  get badgeWidth() {
    const raw = this.node.badgeWidth ?? this.node.badge_width;
    const width = parseInt(raw, 10);
    return Number.isFinite(width) && width > 0 ? width : null;
  }

  get badgeStyle() {
    if (!this.badgeWidth) {
      return null;
    }

    return trustHTML(
      [
        `width: ${this.badgeWidth}px`,
        `--orbat-node-badge-width: ${this.badgeWidth}px`,
      ].join("; ")
    );
  }

  get badgeMaskStyle() {
    return this.#maskStyle(this.badge, "--orbat-badge-mask");
  }

  get labelFontSize() {
    const raw = this.node.labelFontSize ?? this.node.label_font_size;
    const size = parseInt(raw, 10);
    return Number.isFinite(size) && size > 0 ? size : null;
  }

  get iconMaskStyle() {
    return this.#maskStyle(this.icon, "--orbat-icon-mask");
  }

  get labelContainerStyle() {
    if (!this.labelFontSize) {
      return null;
    }

    return trustHTML(`font-size: ${this.labelFontSize}px;`);
  }

  get labelTextStyle() {
    const declarations = [];

    if (this.labelFontSize) {
      declarations.push(`font-size: ${this.labelFontSize}px`);
    }

    if (this.labelMeasuredWidth) {
      declarations.push(`width: ${this.labelMeasuredWidth}px`);
    }

    if (this.forceSingleLineLabel) {
      declarations.push("white-space: nowrap");
    }

    if (!declarations.length) {
      return null;
    }

    return trustHTML(`${declarations.join("; ")};`);
  }

  get userColumns() {
    if (!this.hasUsers) {
      return [];
    }

    const size = parseInt(this.display.maxPerColumn, 10);
    if (!size || size <= 0) {
      return [this.users];
    }

    const columns = [];
    for (let index = 0; index < this.users.length; index += size) {
      columns.push(this.users.slice(index, index + size));
    }

    return columns;
  }

  get displayNameFallback() {
    return this.display?.emptyLabel || "-";
  }

  get showAvatars() {
    return !!this.display.showAvatars;
  }

  get uniformHoverPreviewEnabled() {
    if (!this.siteSettings?.orbat_uniform_hover_preview_enabled) {
      return false;
    }

    const uniformPluginEnabled = this.siteSettings?.discourse_project_uniform_enabled;
    const uniformPluginPublicEnabled =
      this.siteSettings?.discourse_project_uniform_public_enabled;

    return !!(uniformPluginEnabled && uniformPluginPublicEnabled);
  }

  get hasActiveUniformPreview() {
    const key = this.hoveredUniformPreviewKey;
    if (!key) {
      return false;
    }

    const status = this.#uniformPreviewStateForKey(key)?.status;
    return status === "loading" || status === "available";
  }

  resolveIcon(value) {
    if (!value) {
      return null;
    }

    const raw = `${value}`.trim();
    if (!raw) {
      return null;
    }

    if (/^https?:\/\//i.test(raw)) {
      return raw;
    }

    if (raw.startsWith("/")) {
      return getURLWithCDN(raw);
    }

    const sanitized = raw.replace(/^\/+/g, "");
    let path = sanitized;

    if (!path.includes("/")) {
      path = `images/common/${path}`;
    } else if (!path.startsWith("images/")) {
      path = `images/${path}`;
    }

    return getURLWithCDN(`/plugins/discourse-orbat/${path}`);
  }

  @action
  formatDisplayName(user) {
    if (!user) {
      return this.displayNameFallback;
    }

    const prefix = user.rankPrefix || user.rank_prefix;
    const username = user.username?.trim();

    let baseName = username;

    if (!baseName) {
      baseName = formatUsername(user.username)?.trim();
    }

    if (!baseName) {
      baseName = this.displayNameFallback;
    }

    if (prefix && baseName && !baseName.startsWith(prefix)) {
      return `${prefix} ${baseName}`.trim();
    }

    return baseName || this.displayNameFallback;
  }

  @action
  openSummary(user, event) {
    const destination =
      user?.summaryPath || user?.profilePath || user?.path || `/u/${user?.username}/summary`;

    if (!destination) {
      return;
    }

    if (
      event?.defaultPrevented ||
      event?.button > 0 ||
      event?.metaKey ||
      event?.ctrlKey ||
      event?.shiftKey ||
      event?.altKey
    ) {
      return;
    }

    event.preventDefault();
    DiscourseURL.routeTo(destination);
  }

  @action
  handleUserPointerDown(user) {
    this.#handleUserPressStart(user);
  }

  @action
  handleUserMouseDown(user) {
    this.#handleUserPressStart(user);
  }

  #handleUserPressStart(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    if (!key) {
      return;
    }

    this.#suppressFocusUniformPreviewForKey(key);
  }

  @action
  async handleUserHoverEnter(user, event) {
    if (!this.uniformHoverPreviewEnabled) {
      return;
    }

    const key = this.#uniformPreviewKeyForUser(user);
    if (!key) {
      return;
    }

    if (event?.type === "focusin" && this.#isUniformPreviewFocusSuppressedForKey(key)) {
      return;
    }

    this.hoveredUniformPreviewKey = key;
    await this.#ensureUniformPreviewLoaded(user, key);
  }

  @action
  handleUserHoverLeave(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    if (!key) {
      return;
    }

    this.#deactivateUniformPreviewKey(key);
  }

  @action
  isUniformPreviewVisible(user) {
    if (!this.uniformHoverPreviewEnabled) {
      return false;
    }

    const key = this.#uniformPreviewKeyForUser(user);
    if (!key || this.hoveredUniformPreviewKey !== key) {
      return false;
    }

    const status = this.#uniformPreviewStateForKey(key)?.status;
    return status === "loading" || status === "available";
  }

  @action
  isUniformPreviewLoaded(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    if (!key || this.hoveredUniformPreviewKey !== key) {
      return false;
    }

    return this.#uniformPreviewStateForKey(key)?.status === "available";
  }

  @action
  isUniformPreviewActive(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    if (!key || this.hoveredUniformPreviewKey !== key) {
      return false;
    }

    const status = this.#uniformPreviewStateForKey(key)?.status;
    return status === "loading" || status === "available";
  }

  @action
  uniformPreviewUrl(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    if (!key) {
      return null;
    }

    return this.#uniformPreviewStateForKey(key)?.url || null;
  }

  @action
  uniformPreviewDisplayName(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    const cachedDisplayName = this.#uniformPreviewStateForKey(key)?.displayName;
    if (cachedDisplayName) {
      return cachedDisplayName;
    }

    return this.formatDisplayName(user);
  }

  @action
  uniformPreviewAdditionalQualifications(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    const qualifications = this.#uniformPreviewStateForKey(key)?.additionalQualifications;
    return Array.isArray(qualifications) ? qualifications : [];
  }

  @action
  uniformPreviewAdditionalQualificationRows(user) {
    return this.#balancedUniformPreviewQualificationRows(
      user,
      this.uniformPreviewAdditionalQualifications(user)
    );
  }

  @action
  uniformPreviewHasAdditionalQualifications(user) {
    return this.uniformPreviewAdditionalQualifications(user).length > 0;
  }

  @action
  uniformPreviewQualificationsTitle(user) {
    return i18n(
      this.#isRecruitUser(user)
        ? "orbat.node.qualifications"
        : "orbat.node.additional_qualifications"
    );
  }

  @action
  uniformPreviewAlt(user) {
    return i18n("orbat.node.uniform_preview_alt", {
      username: this.uniformPreviewDisplayName(user),
    });
  }

  @action
  uniformPreviewClass(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    const placeAbove = !!this.#uniformPreviewLayoutForKey(key)?.placeAbove;
    const classes = ["orbat-node__uniform-preview"];
    if (placeAbove) {
      classes.push("orbat-node__uniform-preview--above");
    }
    return classes.join(" ");
  }

  @action
  uniformPreviewStyle(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    const layout = this.#uniformPreviewLayoutForKey(key);
    if (!layout) {
      return trustHTML("visibility: hidden; opacity: 0;");
    }

    return trustHTML(
      `--orbat-uniform-preview-left: ${Math.round(layout.left || 0)}px; --orbat-uniform-preview-top: ${Math.round(layout.top || 0)}px; --orbat-uniform-preview-arrow-left: ${Math.round(layout.arrowLeft || 0)}px; visibility: visible; opacity: 1;`
    );
  }

  @action
  uniformPreviewKey(user) {
    return this.#uniformPreviewKeyForUser(user);
  }

  @action
  registerUsersContainer(element) {
    this._usersContainerElement = element;
    this.#scheduleUniformPreviewPrefetch();
  }

  @action
  refreshUsersContainer(element) {
    if (element) {
      this._usersContainerElement = element;
    }
    this.#scheduleUniformPreviewPrefetch();
  }

  @action
  unregisterUsersContainer(element) {
    if (this._usersContainerElement === element) {
      this._usersContainerElement = null;
    }
    this._uniformPreviewPrefetchToken += 1;
    this.#cancelUniformPreviewPrefetch();
  }

  @action
  registerUniformPreviewElement(element, [user]) {
    const key = this.#uniformPreviewKeyForUser(user);
    if (!key || !element) {
      return;
    }

    this._uniformPreviewElements.set(key, element);
    this.#connectUniformPreviewResizeObserver(key, element);
    this.#ensureUniformPreviewViewportListeners();
    this.#repositionUniformPreview(key, element);
    this.#scheduleUniformPreviewLayout(key, element);
  }

  @action
  updateUniformPreviewElement(element, [user]) {
    const key = this.#uniformPreviewKeyForUser(user);
    if (!key || !element) {
      return;
    }

    this._uniformPreviewElements.set(key, element);
    this.#connectUniformPreviewResizeObserver(key, element);
    this.#ensureUniformPreviewViewportListeners();
    this.#repositionUniformPreview(key, element);
    this.#scheduleUniformPreviewLayout(key, element);
  }

  @action
  unregisterUniformPreviewElement(_element, [user]) {
    const key = this.#uniformPreviewKeyForUser(user);
    if (!key) {
      return;
    }

    this._uniformPreviewElements.delete(key);
    this.#disconnectUniformPreviewResizeObserver(key);
    this.#cancelUniformPreviewLayoutFrame(key);
    this.#clearUniformPreviewLayoutForKey(key);
    this.#teardownUniformPreviewViewportListeners();
  }

  @action
  registerLabelText(element) {
    this._labelTextElement = element;
    this._observeLabelElement(element);
    this._scheduleLabelMeasure();

    if (typeof document !== "undefined" && document.fonts?.ready) {
      document.fonts.ready.then(() => this._scheduleLabelMeasure());
    }
  }

  @action
  refreshLabelText(element) {
    if (element) {
      this._labelTextElement = element;
      this._observeLabelElement(element);
    }
    this._scheduleLabelMeasure();
  }

  @action
  unregisterLabelText(element) {
    if (this._labelTextElement === element) {
      this._labelTextElement = null;
    }
    this.labelMeasuredWidth = null;
    this.forceSingleLineLabel = false;
    this._singleLineLabelAdjustment = false;
    if (this._measureFrame && typeof window !== "undefined") {
      window.cancelAnimationFrame?.(this._measureFrame);
      this._measureFrame = null;
    }
    if (this._resizeObserver) {
      this._resizeObserver.disconnect();
      this._resizeObserver = null;
    }
  }

  _scheduleLabelMeasure() {
    if (!this._labelTextElement || typeof window === "undefined") {
      return;
    }

    if (this._measureFrame) {
      window.cancelAnimationFrame?.(this._measureFrame);
    }

    this._measureFrame = window.requestAnimationFrame?.(() => {
      this._measureFrame = null;
      this._measureAndStoreWidth();
    });

    if (!this._measureFrame) {
      this._measureAndStoreWidth();
    }
  }

  _measureAndStoreWidth() {
    const element = this._labelTextElement;

    if (!element?.isConnected) {
      if (this.labelMeasuredWidth) {
        this.labelMeasuredWidth = null;
      }
      if (this.forceSingleLineLabel) {
        this.forceSingleLineLabel = false;
      }
      this._singleLineLabelAdjustment = false;
      return;
    }

    let maxLineWidth = 0;
    const computed = window.getComputedStyle?.(element);
    const content = element.textContent?.trim() || "";

    if (!computed || !content) {
      if (this.labelMeasuredWidth) {
        this.labelMeasuredWidth = null;
      }
      if (this.forceSingleLineLabel) {
        this.forceSingleLineLabel = false;
      }
      this._singleLineLabelAdjustment = false;
      return;
    }

    const fullWidth = this._measureTextWidth(content, computed);
    const fitsSingleLine = !!fullWidth && fullWidth <= this.maxLabelWidth + 2;
    if (this.forceSingleLineLabel !== fitsSingleLine) {
      this.forceSingleLineLabel = fitsSingleLine;
    }

    if (fitsSingleLine) {
      if (this.labelMeasuredWidth) {
        this.labelMeasuredWidth = null;
      }
      this._singleLineLabelAdjustment = true;
      return;
    }

    const lineCount = this._estimateLineCount(element, computed);
    this._singleLineLabelAdjustment = !!lineCount && lineCount <= 1;

    if (this._singleLineLabelAdjustment) {
      if (this.labelMeasuredWidth) {
        this.labelMeasuredWidth = null;
      }
      return;
    }

    maxLineWidth = this._calculateWrappedWidth(content, computed, this.maxLabelWidth);

    if (!maxLineWidth) {
      if (this.labelMeasuredWidth) {
        this.labelMeasuredWidth = null;
      }
      this._singleLineLabelAdjustment = false;
      return;
    }

    const nextWidth = Math.min(Math.ceil(maxLineWidth), this.maxLabelWidth);

    if (!nextWidth) {
      if (this.labelMeasuredWidth) {
        this.labelMeasuredWidth = null;
      }
      this._singleLineLabelAdjustment = false;
      return;
    }

    if (this.labelMeasuredWidth !== nextWidth) {
      this.labelMeasuredWidth = nextWidth;
    }
  }

  _observeLabelElement(element) {
    if (typeof ResizeObserver !== "function" || !element) {
      return;
    }

    if (!this._resizeObserver) {
      this._resizeObserver = new ResizeObserver(() => {
        this._scheduleLabelMeasure();
      });
    }

    this._resizeObserver.disconnect();
    this._resizeObserver.observe(element);
  }

  _calculateWrappedWidth(text, computedStyle, maxWidth) {
    const ctx = this._getMeasureContext();
    if (!ctx || !text) {
      return 0;
    }

    const transformed = this._applyTextTransform(text, computedStyle.textTransform);
    const words = transformed.split(/\s+/).filter(Boolean);

    if (!words.length) {
      return 0;
    }

    ctx.font = computedStyle.font || `${computedStyle.fontWeight} ${computedStyle.fontSize} ${computedStyle.fontFamily}`;

    const letterSpacing = this._parseLetterSpacing(computedStyle.letterSpacing);

    const measureString = (value) => {
      if (!value) {
        return 0;
      }
      const metrics = ctx.measureText(value);
      const baseWidth = metrics?.width || 0;
      const spacingWidth = letterSpacing * Math.max(value.length - 1, 0);
      return baseWidth + spacingWidth;
    };

    let currentLine = "";
    let currentWidth = 0;
    let widestLine = 0;

    for (let index = 0; index < words.length; index++) {
      const word = words[index];
      const candidate = currentLine ? `${currentLine} ${word}` : word;
      let candidateWidth = measureString(candidate);

      if (candidateWidth <= maxWidth || !currentLine) {
        currentLine = candidate;
        currentWidth = Math.min(candidateWidth, maxWidth);
      } else {
        widestLine = Math.max(widestLine, currentWidth);
        currentLine = word;
        candidateWidth = measureString(word);
        currentWidth = Math.min(candidateWidth, maxWidth);
      }
    }

    widestLine = Math.max(widestLine, currentWidth);
    return widestLine;
  }

  _measureTextWidth(text, computedStyle) {
    const ctx = this._getMeasureContext();
    if (!ctx || !text) {
      return 0;
    }

    const transformed = this._applyTextTransform(text, computedStyle.textTransform);
    if (!transformed) {
      return 0;
    }

    ctx.font = computedStyle.font || `${computedStyle.fontWeight} ${computedStyle.fontSize} ${computedStyle.fontFamily}`;
    const letterSpacing = this._parseLetterSpacing(computedStyle.letterSpacing);
    const metrics = ctx.measureText(transformed);
    const baseWidth = metrics?.width || 0;
    const spacingWidth = letterSpacing * Math.max(transformed.length - 1, 0);
    return baseWidth + spacingWidth;
  }

  _applyTextTransform(text, transform) {
    if (!text) {
      return "";
    }

    switch ((transform || "").toLowerCase()) {
      case "uppercase":
        return text.toUpperCase();
      case "lowercase":
        return text.toLowerCase();
      case "capitalize":
        return text
          .split(" ")
          .map((segment) => segment.charAt(0).toUpperCase() + segment.slice(1).toLowerCase())
          .join(" ");
      default:
        return text;
    }
  }

  _parseLetterSpacing(value) {
    if (!value || value === "normal") {
      return 0;
    }

    const parsed = parseFloat(value);
    return Number.isFinite(parsed) ? parsed : 0;
  }

  _getMeasureContext() {
    if (typeof document === "undefined") {
      return null;
    }

    if (!this._measureContext) {
      this._measureCanvas = document.createElement("canvas");
      this._measureContext = this._measureCanvas.getContext("2d");
    }

    return this._measureContext;
  }

  _estimateLineCount(element, computedStyle) {
    if (!element || !computedStyle) {
      return null;
    }

    const height = element.offsetHeight || element.scrollHeight || 0;
    if (!height) {
      return null;
    }

    const lineHeight = this._parseLineHeight(
      computedStyle.lineHeight,
      computedStyle.fontSize
    );

    if (!lineHeight) {
      return null;
    }

    const rawCount = height / lineHeight;

    if (!rawCount || !Number.isFinite(rawCount)) {
      return null;
    }

    return Math.max(1, Math.round(rawCount));
  }

  _parseLineHeight(value, fontSizeValue) {
    if (!value) {
      return null;
    }

    if (value === "normal") {
      const fontSize = parseFloat(fontSizeValue);
      return Number.isFinite(fontSize) ? fontSize * 1.2 : null;
    }

    const numeric = parseFloat(value);
    if (!Number.isFinite(numeric) || numeric <= 0) {
      return null;
    }

    if (value.endsWith("px")) {
      return numeric;
    }

    const fontSize = parseFloat(fontSizeValue);
    if (!Number.isFinite(fontSize) || fontSize <= 0) {
      return null;
    }

    return numeric * fontSize;
  }

  #normalizeToggle(value, defaultValue) {
    if (value === undefined || value === null) {
      return defaultValue;
    }

    if (typeof value === "string") {
      const normalized = value.toLowerCase().trim();
      if (normalized === "false" || normalized === "0" || normalized === "no") {
        return false;
      }
      if (normalized === "true" || normalized === "1" || normalized === "yes") {
        return true;
      }
    }

    return !!value;
  }

  #maskStyle(source, variableName) {
    if (!source) {
      return null;
    }

    return trustHTML(`${variableName}: url("${source}");`);
  }

  #isSvgAsset(value) {
    if (!value) {
      return false;
    }

    const raw = `${value}`.trim();
    if (!raw) {
      return false;
    }

    return /\.svg(\?.*)?(#.*)?$/i.test(raw);
  }

  #isPngAsset(value) {
    if (!value) {
      return false;
    }

    const raw = `${value}`.trim();
    if (!raw) {
      return false;
    }

    return /\.png(\?.*)?(#.*)?$/i.test(raw);
  }

  #normalizeExclusionList(value) {
    if (value === undefined) {
      return ["16th_air_assault.svg"];
    }

    if (value === null) {
      return [];
    }

    let list = [];

    if (Array.isArray(value)) {
      list = value;
    } else if (typeof value === "string") {
      list = value.split(/[,\n|]/);
    } else {
      return [];
    }

    return list
      .map((entry) => `${entry}`.trim())
      .filter(Boolean)
      .map((entry) => {
        const [path] = entry.split(/[?#]/, 1);
        const filename = path.split("/").pop();
        return filename ? filename.toLowerCase() : "";
      })
      .filter(Boolean);
  }

  #isTintExcluded(value, exclusions) {
    if (!value) {
      return false;
    }

    const raw = `${value}`.trim();
    if (!raw) {
      return false;
    }

    const [path] = raw.split(/[?#]/, 1);
    const filename = path.split("/").pop()?.toLowerCase();
    if (!filename) {
      return false;
    }

    const list = Array.isArray(exclusions) ? exclusions : [];
    return list.includes(filename);
  }

  #isRecruitUser(user) {
    const explicitValue = user?.isRecruit ?? user?.is_recruit;
    if (explicitValue !== undefined && explicitValue !== null) {
      return !!explicitValue;
    }

    const groups = Array.isArray(user?.groups) ? user.groups : [];
    return groups
      .map((groupName) =>
        `${groupName || ""}`
          .trim()
          .toLowerCase()
          .replace(/[\s-]+/g, "_")
      )
      .includes("recruit");
  }

  #deactivateUniformPreviewKey(key) {
    if (!key) {
      return;
    }

    if (this.hoveredUniformPreviewKey === key) {
      this.hoveredUniformPreviewKey = null;
    }

    this._uniformPreviewElements.delete(key);
    this.#disconnectUniformPreviewResizeObserver(key);
    this.#clearUniformPreviewLayoutForKey(key);
    this.#cancelUniformPreviewLayoutFrame(key);
    this.#teardownUniformPreviewViewportListeners();
  }

  #suppressFocusUniformPreviewForKey(key) {
    if (!key) {
      return;
    }

    this._uniformPreviewSuppressFocusUntilByKey.set(
      key,
      Date.now() + this.constructor.UNIFORM_PREVIEW_FOCUS_SUPPRESS_MS
    );
  }

  #isUniformPreviewFocusSuppressedForKey(key) {
    if (!key) {
      return false;
    }

    const suppressUntil = this._uniformPreviewSuppressFocusUntilByKey.get(key);
    if (!Number.isFinite(suppressUntil)) {
      return false;
    }

    if (Date.now() <= suppressUntil) {
      return true;
    }

    this._uniformPreviewSuppressFocusUntilByKey.delete(key);
    return false;
  }

  #uniformPreviewKeyForUser(user) {
    const identity = `${user?.id ?? user?.username ?? user?.name ?? ""}`.trim();
    if (!identity) {
      return null;
    }

    const cacheKey = this.#uniformCacheKeyForUser(user);
    return cacheKey ? `${identity}:${cacheKey}` : identity;
  }

  #uniformPreviewStateForKey(key) {
    if (!key) {
      return null;
    }

    // Track service changes so tooltip state updates reactively.
    this.orbatUniformPreviewCache.revision;

    return this.orbatUniformPreviewCache.getState(key);
  }

  #uniformPreviewLayoutForKey(key) {
    if (!key) {
      return null;
    }

    return this.uniformPreviewLayoutCache[key] || null;
  }

  #setUniformPreviewState(key, state) {
    this.orbatUniformPreviewCache.setState(key, state);
  }

  #setUniformPreviewLayout(key, layout) {
    const previous = this.uniformPreviewLayoutCache[key];
    if (
      previous?.placeAbove === layout?.placeAbove &&
      previous?.left === layout?.left &&
      previous?.top === layout?.top &&
      previous?.arrowLeft === layout?.arrowLeft
    ) {
      return;
    }

    this.uniformPreviewLayoutCache = {
      ...this.uniformPreviewLayoutCache,
      [key]: layout,
    };
  }

  #clearUniformPreviewLayoutForKey(key) {
    if (!this.uniformPreviewLayoutCache[key]) {
      return;
    }

    const next = { ...this.uniformPreviewLayoutCache };
    delete next[key];
    this.uniformPreviewLayoutCache = next;
  }

  #clearUniformPreviewLayoutCache() {
    this.uniformPreviewLayoutCache = Object.create(null);
  }

  #cancelUniformPreviewLayoutFrame(key) {
    const frameId = this._uniformPreviewLayoutFrames.get(key);
    if (!frameId || typeof window === "undefined") {
      return;
    }

    window.cancelAnimationFrame?.(frameId);
    this._uniformPreviewLayoutFrames.delete(key);
  }

  #cancelAllUniformPreviewLayoutFrames() {
    if (typeof window === "undefined") {
      this._uniformPreviewLayoutFrames.clear();
      return;
    }

    this._uniformPreviewLayoutFrames.forEach((frameId) => {
      window.cancelAnimationFrame?.(frameId);
    });
    this._uniformPreviewLayoutFrames.clear();
  }

  #connectUniformPreviewResizeObserver(key, element) {
    if (typeof window === "undefined" || !window.ResizeObserver || !element) {
      return;
    }

    this.#disconnectUniformPreviewResizeObserver(key);

    const observer = new ResizeObserver(() => {
      this.#scheduleUniformPreviewLayout(key, element);
    });
    observer.observe(element);
    this._uniformPreviewResizeObservers.set(key, observer);
  }

  #disconnectUniformPreviewResizeObserver(key) {
    const observer = this._uniformPreviewResizeObservers.get(key);
    if (!observer) {
      return;
    }

    observer.disconnect();
    this._uniformPreviewResizeObservers.delete(key);
  }

  #disconnectAllUniformPreviewResizeObservers() {
    this._uniformPreviewResizeObservers.forEach((observer) => {
      observer.disconnect();
    });
    this._uniformPreviewResizeObservers.clear();
  }

  #scheduleUniformPreviewPrefetch() {
    if (!this.uniformHoverPreviewEnabled || typeof window === "undefined") {
      return;
    }

    this.#cancelUniformPreviewPrefetch();

    const token = ++this._uniformPreviewPrefetchToken;
    const run = () => {
      this._uniformPreviewPrefetchIdleId = null;
      this._uniformPreviewPrefetchTimeoutId = null;
      void this.#runUniformPreviewPrefetch(token);
    };

    if (typeof window.requestIdleCallback === "function") {
      this._uniformPreviewPrefetchIdleId = window.requestIdleCallback(run, {
        timeout: this.constructor.UNIFORM_PREVIEW_PREFETCH_IDLE_TIMEOUT_MS,
      });
    } else {
      this._uniformPreviewPrefetchTimeoutId = window.setTimeout(run, 120);
    }
  }

  #cancelUniformPreviewPrefetch() {
    if (typeof window === "undefined") {
      return;
    }

    if (
      this._uniformPreviewPrefetchIdleId !== null &&
      typeof window.cancelIdleCallback === "function"
    ) {
      window.cancelIdleCallback(this._uniformPreviewPrefetchIdleId);
    }

    if (this._uniformPreviewPrefetchTimeoutId !== null) {
      window.clearTimeout(this._uniformPreviewPrefetchTimeoutId);
    }

    this._uniformPreviewPrefetchIdleId = null;
    this._uniformPreviewPrefetchTimeoutId = null;
  }

  async #runUniformPreviewPrefetch(token) {
    if (token !== this._uniformPreviewPrefetchToken) {
      return;
    }

    const users = this.#prefetchCandidateUsers();
    if (!users.length) {
      return;
    }

    const queue = users
      .map((user) => {
        const key = this.#uniformPreviewKeyForUser(user);
        return key ? { user, key } : null;
      })
      .filter(Boolean);

    if (!queue.length) {
      return;
    }

    const workerCount = Math.min(
      this.constructor.UNIFORM_PREVIEW_PREFETCH_CONCURRENCY,
      queue.length
    );

    const workers = Array.from({ length: workerCount }, async () => {
      while (queue.length && token === this._uniformPreviewPrefetchToken) {
        const next = queue.shift();
        if (!next?.key) {
          continue;
        }

        await this.#ensureUniformPreviewLoaded(next.user, next.key);
      }
    });

    await Promise.all(workers);
  }

  #prefetchCandidateUsers() {
    const usersByKey = new Map();
    this.users.forEach((user) => {
      const key = this.#uniformPreviewKeyForUser(user);
      if (key && !usersByKey.has(key)) {
        usersByKey.set(key, user);
      }
    });

    if (!usersByKey.size) {
      return [];
    }

    const viewportWidth = window.innerWidth || document.documentElement.clientWidth || 0;
    const viewportHeight = window.innerHeight || document.documentElement.clientHeight || 0;
    const visibleKeys = new Set();
    this._usersContainerElement
      ?.querySelectorAll?.(".orbat-node__user[data-uniform-preview-key]")
      ?.forEach((element) => {
        const key = element.dataset?.uniformPreviewKey;
        if (!key || !usersByKey.has(key)) {
          return;
        }

        const rect = element.getBoundingClientRect?.();
        if (!rect || !rect.width || !rect.height) {
          return;
        }

        const intersectsViewport =
          rect.bottom >= 0 &&
          rect.right >= 0 &&
          rect.top <= viewportHeight &&
          rect.left <= viewportWidth;

        if (intersectsViewport) {
          visibleKeys.add(key);
        }
      });

    const allKeys = Array.from(usersByKey.keys());
    const candidateKeys = visibleKeys.size
      ? [
          ...Array.from(visibleKeys),
          ...allKeys.filter((key) => !visibleKeys.has(key)),
        ]
      : allKeys;

    return candidateKeys
      .map((key) => {
        const cached = this.#uniformPreviewStateForKey(key);
        const checkedAt = cached?.checkedAt || 0;
        const availableFresh =
          cached?.status === "available" &&
          Date.now() - checkedAt < this.constructor.AVAILABLE_PREVIEW_RECHECK_MS;

        if (availableFresh || cached?.status === "loading") {
          return null;
        }

        if (
          cached?.status === "unavailable" &&
          Date.now() - checkedAt < this.constructor.UNAVAILABLE_PREVIEW_RECHECK_MS
        ) {
          return null;
        }

        return usersByKey.get(key) || null;
      })
      .filter(Boolean);
  }

  #ensureUniformPreviewViewportListeners() {
    if (typeof window === "undefined" || this._uniformPreviewViewportListening) {
      return;
    }

    window.addEventListener("resize", this._boundHandleUniformPreviewViewportChange);
    window.addEventListener(
      "scroll",
      this._boundHandleUniformPreviewViewportChange,
      true
    );
    this._uniformPreviewViewportListening = true;
  }

  #teardownUniformPreviewViewportListeners() {
    if (
      typeof window === "undefined" ||
      !this._uniformPreviewViewportListening ||
      this._uniformPreviewElements.size > 0
    ) {
      return;
    }

    window.removeEventListener(
      "resize",
      this._boundHandleUniformPreviewViewportChange
    );
    window.removeEventListener(
      "scroll",
      this._boundHandleUniformPreviewViewportChange,
      true
    );
    this._uniformPreviewViewportListening = false;
  }

  #handleUniformPreviewViewportChange() {
    this._uniformPreviewElements.forEach((element, key) => {
      this.#scheduleUniformPreviewLayout(key, element);
    });
  }

  #scheduleUniformPreviewLayout(key, element) {
    if (typeof window === "undefined") {
      return;
    }

    this.#cancelUniformPreviewLayoutFrame(key);

    const frameId = window.requestAnimationFrame?.(() => {
      this._uniformPreviewLayoutFrames.delete(key);
      this.#repositionUniformPreview(key, element);
    });

    if (frameId) {
      this._uniformPreviewLayoutFrames.set(key, frameId);
    } else {
      this.#repositionUniformPreview(key, element);
    }
  }

  #repositionUniformPreview(key, element) {
    if (!element?.isConnected || this.hoveredUniformPreviewKey !== key) {
      return;
    }

    const layout = this.#calculateUniformPreviewLayout(element);
    if (layout) {
      this.#setUniformPreviewLayout(key, layout);
    }
  }

  #calculateUniformPreviewLayout(element) {
    if (typeof window === "undefined" || !element?.isConnected) {
      return null;
    }

    const anchor = element.parentElement;
    const anchorRect = anchor?.getBoundingClientRect?.();
    const rect = element.getBoundingClientRect?.();
    if (!anchorRect || !rect || !rect.width || !rect.height) {
      return null;
    }

    const margin = this.constructor.UNIFORM_PREVIEW_MARGIN_PX;
    const gap = this.constructor.UNIFORM_PREVIEW_GAP_PX;
    const viewportWidth = window.innerWidth || document.documentElement.clientWidth || 0;
    const viewportHeight = window.innerHeight || document.documentElement.clientHeight || 0;

    const anchorCenterX = anchorRect.left + anchorRect.width / 2;
    const defaultLeft = anchorCenterX - rect.width / 2;

    const belowTopByAnchor = anchorRect.bottom + gap;
    const defaultTopBelow = belowTopByAnchor;

    const aboveTopByAnchor = anchorRect.top - gap - rect.height;
    const defaultTopAbove = aboveTopByAnchor;

    const maxTop = Math.max(margin, viewportHeight - margin - rect.height);
    const overflowBelow = Math.max(
      0,
      defaultTopBelow + rect.height - (viewportHeight - margin)
    );
    const overflowAbove = Math.max(0, margin - defaultTopAbove);

    let placeAbove = false;
    if (overflowBelow === 0) {
      placeAbove = false;
    } else if (overflowAbove === 0) {
      placeAbove = true;
    } else {
      placeAbove = overflowAbove < overflowBelow;
    }

    const defaultTop = placeAbove ? defaultTopAbove : defaultTopBelow;

    const minLeft = margin;
    const maxLeft = Math.max(margin, viewportWidth - margin - rect.width);
    const minTop = margin;

    const targetLeft = Math.min(Math.max(defaultLeft, minLeft), maxLeft);
    const targetTop = Math.min(Math.max(defaultTop, minTop), maxTop);
    const arrowLeft = Math.min(
      Math.max(anchorCenterX - targetLeft, 12),
      Math.max(12, rect.width - 12)
    );

    return {
      placeAbove,
      left: targetLeft,
      top: targetTop,
      arrowLeft,
    };
  }

  #balancedUniformPreviewQualificationRows(user, qualifications) {
    const items = Array.isArray(qualifications) ? qualifications : [];
    const total = items.length;
    if (!total) {
      return [];
    }

    if (total === 1) {
      return [items];
    }

    const itemWidth = this.#uniformPreviewQualificationItemWidthPx(user);
    const columnGap = this.#uniformPreviewQualificationColumnGapPx(user);
    const availableWidth = this.#uniformPreviewQualificationAvailableWidthPx(user);
    const maxColumns = Math.max(
      1,
      Math.floor((availableWidth + columnGap) / (itemWidth + columnGap))
    );
    const rows = Math.max(1, Math.ceil(total / maxColumns));
    if (rows === 1) {
      return [items];
    }

    const baseCount = Math.floor(total / rows);
    const remainder = total % rows;
    const result = [];

    let index = 0;
    for (let row = 0; row < rows; row += 1) {
      const count = baseCount + (row < remainder ? 1 : 0);
      result.push(items.slice(index, index + count));
      index += count;
    }

    return result;
  }

  #uniformPreviewQualificationItemWidthPx(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    const listElement = key
      ? this._uniformPreviewElements
          .get(key)
          ?.querySelector?.(".orbat-node__uniform-preview-quals")
      : null;

    if (typeof window !== "undefined" && listElement) {
      const styles = window.getComputedStyle(listElement);
      const cssValue = Number.parseFloat(
        styles.getPropertyValue("--orbat-uniform-preview-qual-item-width")
      );
      if (Number.isFinite(cssValue) && cssValue > 0) {
        return cssValue;
      }
    }

    return this.constructor.UNIFORM_PREVIEW_QUAL_ITEM_WIDTH_PX;
  }

  #uniformPreviewQualificationColumnGapPx(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    const listElement = key
      ? this._uniformPreviewElements
          .get(key)
          ?.querySelector?.(".orbat-node__uniform-preview-quals")
      : null;

    if (typeof window !== "undefined" && listElement) {
      const styles = window.getComputedStyle(listElement);
      const cssVariable = Number.parseFloat(
        styles.getPropertyValue("--orbat-uniform-preview-qual-gap")
      );
      if (Number.isFinite(cssVariable) && cssVariable >= 0) {
        return cssVariable;
      }

      const firstRow = listElement.querySelector?.(".orbat-node__uniform-preview-quals-row");
      if (firstRow) {
        const rowGap = Number.parseFloat(window.getComputedStyle(firstRow).columnGap);
        if (Number.isFinite(rowGap) && rowGap >= 0) {
          return rowGap;
        }
      }
    }

    return this.constructor.UNIFORM_PREVIEW_QUAL_DEFAULT_GAP_PX;
  }

  #uniformPreviewQualificationAvailableWidthPx(user) {
    const key = this.#uniformPreviewKeyForUser(user);
    const previewElement = key ? this._uniformPreviewElements.get(key) : null;
    const listElement = previewElement?.querySelector?.(".orbat-node__uniform-preview-quals");
    const measuredWidth = listElement?.clientWidth || previewElement?.clientWidth;
    if (Number.isFinite(measuredWidth) && measuredWidth > 0) {
      return measuredWidth;
    }

    if (typeof window !== "undefined") {
      const viewportWidth = window.innerWidth || document.documentElement.clientWidth || 0;
      if (viewportWidth > 0) {
        const estimated =
          Math.min(
            this.constructor.UNIFORM_PREVIEW_DEFAULT_WIDTH_PX,
            viewportWidth * 0.6
          ) - this.constructor.UNIFORM_PREVIEW_DEFAULT_HORIZONTAL_PADDING_PX;

        if (estimated > 0) {
          return estimated;
        }
      }
    }

    return this.constructor.UNIFORM_PREVIEW_QUAL_ITEM_WIDTH_PX;
  }

  #uniformCacheKeyForUser(user) {
    const raw = user?.uniformCacheKey ?? user?.uniform_cache_key;
    const value = `${raw || ""}`.trim();
    return value || null;
  }

  #uniformPngUrlForUser(user, { cacheBust = false } = {}) {
    const normalized = `${user?.username || ""}`.trim().toLowerCase();
    if (!normalized) {
      return null;
    }

    const baseUrl = getURL(`/uniform/${encodeURIComponent(normalized)}.png`);
    const cacheKey = this.#uniformCacheKeyForUser(user);
    if (!cacheKey) {
      return baseUrl;
    }

    const withVersion = `${baseUrl}?v=${encodeURIComponent(cacheKey)}`;
    if (!cacheBust) {
      return withVersion;
    }

    return `${withVersion}&_orbat_refresh=${Date.now()}`;
  }

  #userBadgesUrlForUser(user) {
    const normalized = `${user?.username || ""}`.trim();
    if (!normalized) {
      return null;
    }

    const baseUrl = getURL(`/user-badges/${encodeURIComponent(normalized)}.json`);
    const cacheKey = this.#uniformCacheKeyForUser(user);
    if (!cacheKey) {
      return baseUrl;
    }

    return `${baseUrl}?orbat_uniform_key=${encodeURIComponent(cacheKey)}`;
  }

  async #ensureUniformPreviewLoaded(user, key) {
    const cached = this.#uniformPreviewStateForKey(key);
    const checkedAt = cached?.checkedAt || 0;
    const availableFresh =
      cached?.status === "available" &&
      Date.now() - checkedAt < this.constructor.AVAILABLE_PREVIEW_RECHECK_MS;
    if (availableFresh) {
      return;
    }

    if (
      cached?.status === "unavailable" &&
      Date.now() - checkedAt < this.constructor.UNAVAILABLE_PREVIEW_RECHECK_MS
    ) {
      return;
    }

    const inflight = this.orbatUniformPreviewCache.getInflight(key);
    if (inflight) {
      await inflight;
      return;
    }

    const forceRevalidate = cached?.status === "available";
    const loadPromise = this.#loadUniformPreview(user, key, { forceRevalidate });
    this.orbatUniformPreviewCache.setInflight(key, loadPromise);
    try {
      await loadPromise;
    } finally {
      this.orbatUniformPreviewCache.clearInflight(key, loadPromise);
    }
  }

  async #loadUniformPreview(user, key, { forceRevalidate = false } = {}) {
    const displayName = this.formatDisplayName(user);
    const previous = this.#uniformPreviewStateForKey(key);
    const hadCachedPreview =
      forceRevalidate &&
      previous?.status === "available" &&
      typeof previous?.url === "string" &&
      previous.url.length > 0;

    if (hadCachedPreview) {
      this.#setUniformPreviewState(key, {
        status: "available",
        url: previous.url,
        displayName,
        additionalQualifications: Array.isArray(previous?.additionalQualifications)
          ? previous.additionalQualifications
          : [],
        checkedAt: previous?.checkedAt || Date.now(),
      });
    } else {
      this.#setUniformPreviewState(key, {
        status: "loading",
        url: null,
        displayName,
        additionalQualifications: [],
        checkedAt: Date.now(),
      });
    }

    const username = user?.username?.trim();
    if (!username) {
      this.#setUniformPreviewState(key, {
        status: "unavailable",
        url: null,
        displayName,
        additionalQualifications: [],
        checkedAt: Date.now(),
      });
      return;
    }

    const uniformUrl = this.#uniformPngUrlForUser(user, {
      cacheBust: !!forceRevalidate,
    });
    if (!uniformUrl) {
      this.#setUniformPreviewState(key, {
        status: "unavailable",
        url: null,
        displayName,
        additionalQualifications: [],
        checkedAt: Date.now(),
      });
      return;
    }

    const [uniformPreview, additionalQualifications] = await Promise.all([
      this.#fetchUniformPng(uniformUrl, { preferCache: !forceRevalidate }),
      this.#fetchAdditionalQualifications(user),
    ]);

    if (!uniformPreview?.available || !uniformPreview.url) {
      if (hadCachedPreview && previous?.url) {
        this.#setUniformPreviewState(key, {
          status: "available",
          url: previous.url,
          displayName,
          additionalQualifications: Array.isArray(previous?.additionalQualifications)
            ? previous.additionalQualifications
            : [],
          checkedAt: Date.now(),
        });
        return;
      }

      this.#setUniformPreviewState(key, {
        status: "unavailable",
        url: null,
        displayName,
        additionalQualifications: [],
        checkedAt: Date.now(),
      });
      return;
    }

    await Promise.all([
      this.#preloadImageUrl(uniformPreview.url),
      this.#preloadAdditionalQualificationImages(additionalQualifications),
    ]);

    this.#setUniformPreviewState(key, {
      status: "available",
      url: uniformPreview.url,
      displayName,
      additionalQualifications,
      checkedAt: Date.now(),
    });
  }

  async #fetchUniformPng(url, { preferCache = false } = {}) {
    try {
      let response = await fetch(url, {
        method: "GET",
        credentials: "same-origin",
        cache: preferCache ? "force-cache" : "no-store",
        headers: { Accept: "image/png" },
      });

      const initialDisposition = `${response.headers.get("content-disposition") || ""}`.toLowerCase();
      if (!response.ok || initialDisposition.includes("uniform-missing-")) {
        const retryUrl = `${url}${url.includes("?") ? "&" : "?"}_orbat_retry=${Date.now()}`;
        response = await fetch(retryUrl, {
          method: "GET",
          credentials: "same-origin",
          cache: "no-store",
          headers: {
            Accept: "image/png",
            "Cache-Control": "no-cache",
          },
        });
      }

      if (!response.ok) {
        return { available: false, url: null };
      }

      const contentType = `${response.headers.get("content-type") || ""}`.toLowerCase();
      const disposition = `${response.headers.get("content-disposition") || ""}`.toLowerCase();
      if (disposition.includes("uniform-missing-")) {
        return { available: false, url: null };
      }

      if (!contentType.includes("image/png") && !disposition.includes(".png")) {
        return { available: false, url: null };
      }

      const blob = await response.blob();
      if (!blob || blob.size <= 0) {
        return { available: false, url: null };
      }

      return {
        available: true,
        url: URL.createObjectURL(blob),
      };
    } catch {
      return { available: false, url: null };
    }
  }

  #projectUniformDataModule() {
    if (
      Object.prototype.hasOwnProperty.call(
        this.constructor,
        "_projectUniformDataModule"
      )
    ) {
      return this.constructor._projectUniformDataModule;
    }

    let module = null;
    if (typeof globalThis !== "undefined") {
      const loader = globalThis.requirejs || globalThis.require;
      if (typeof loader === "function") {
        try {
          module = loader(PROJECT_UNIFORM_UNIFORM_DATA_MODULE_ID);
        } catch {
          module = null;
        }
      }
    }

    this.constructor._projectUniformDataModule = module || null;
    return this.constructor._projectUniformDataModule;
  }

  #resolveAdditionalQualificationsFromProjectUniform(user, userBadges, idToBadge) {
    try {
      const uniformData = this.#projectUniformDataModule();
      const qualificationsByNameLC = uniformData?.qualificationsByNameLC;
      const ranks = Array.isArray(uniformData?.ranks) ? uniformData.ranks : [];
      if (!qualificationsByNameLC || !ranks.length) {
        return null;
      }

      const toLC = (value) => `${value || ""}`.toLowerCase();
      const highestIn = (order, have) => {
        for (let index = order.length - 1; index >= 0; index -= 1) {
          const candidate = order[index];
          if (have.has(candidate)) {
            return candidate;
          }
        }

        return null;
      };

      const leadershipAliasMapLC = Object.fromEntries(
        Object.entries(uniformData?.leadershipQualificationAliases || {}).map(
          ([alias, canonical]) => [toLC(alias), toLC(canonical)]
        )
      );
      const canonicalLeadershipName = (value) => leadershipAliasMapLC[value] || value;
      const leadershipOrderLC = Array.from(
        new Set(
          (uniformData?.leadershipQualificationsOrder || [])
            .map((name) => canonicalLeadershipName(toLC(name)))
            .filter(Boolean)
        )
      );
      const marksmanshipOrderLC = (uniformData?.marksmanshipQualificationsOrder || []).map(
        toLC
      );
      const pilotOrderLC = (uniformData?.pilotQualificationsOrder || []).map(toLC);
      const ctmOrderLC = (uniformData?.ctmQualificationsOrder || []).map(toLC);

      const leadershipOrderSetLC = new Set(leadershipOrderLC);
      const marksmanshipOrderSetLC = new Set(marksmanshipOrderLC);
      const pilotOrderSetLC = new Set(pilotOrderLC);
      const ctmOrderSetLC = new Set(ctmOrderLC);

      const groupNameSetLC = new Set(
        (Array.isArray(user?.groups) ? user.groups : [])
          .map((groupName) => toLC(`${groupName || ""}`.trim()))
          .filter(Boolean)
      );
      const is16CSMR = ["16csmr", "16csmr_ic", "16csmr_2ic"].some((name) =>
        groupNameSetLC.has(name)
      );
      const highestRank =
        ranks.find((rank) => groupNameSetLC.has(toLC(rank?.name))) || null;

      const allQualifications = [];
      const seenQualifications = new Set();
      (Array.isArray(userBadges) ? userBadges : []).forEach((entry) => {
        const badge = idToBadge.get(entry?.badge_id);
        if (!badge?.name) {
          return;
        }

        const qualification = qualificationsByNameLC[toLC(badge.name)];
        if (!qualification || seenQualifications.has(qualification.name)) {
          return;
        }

        seenQualifications.add(qualification.name);
        allQualifications.push({ qual: qualification, label: badge.name });
      });

      if (toLC(highestRank?.name) === "recruit") {
        return allQualifications.map((entry) => ({
          name: entry?.label || entry?.qual?.name || "",
          imageUrl: entry?.qual?.tooltipImage || entry?.qual?.imageKey || null,
        }));
      }

      const badgeNames = (Array.isArray(userBadges) ? userBadges : [])
        .map((entry) => idToBadge.get(entry?.badge_id)?.name)
        .filter(Boolean);
      const badgeNameSetLC = new Set(badgeNames.map(toLC));
      const leadershipBadgeNameSetLC = new Set(
        [...badgeNameSetLC].map((name) => canonicalLeadershipName(name))
      );

      const highestLeadershipLC = highestIn(leadershipOrderLC, leadershipBadgeNameSetLC);
      const highestMarksmanshipLC = highestIn(marksmanshipOrderLC, badgeNameSetLC);
      const highestPilotLC = highestIn(pilotOrderLC, badgeNameSetLC);
      const highestCtmLC = highestIn(ctmOrderLC, badgeNameSetLC);
      const highestRankLC = toLC(highestRank?.name);
      const cmtKeyLC = toLC("CMT");
      const hasLegacyCmt = badgeNameSetLC.has(cmtKeyLC);

      const qualsToRender = [];
      (Array.isArray(userBadges) ? userBadges : []).forEach((entry) => {
        const badge = idToBadge.get(entry?.badge_id);
        if (!badge?.name) {
          return;
        }

        const nameLC = toLC(badge.name);
        const canonicalNameLC = canonicalLeadershipName(nameLC);
        if (is16CSMR && marksmanshipOrderSetLC.has(nameLC)) {
          return;
        }

        const qualification = qualificationsByNameLC[nameLC];
        const isLeader = leadershipOrderSetLC.has(canonicalNameLC);
        const isMarks = marksmanshipOrderSetLC.has(nameLC);
        const isPilot = pilotOrderSetLC.has(nameLC);
        const isCtm = ctmOrderSetLC.has(nameLC);

        if (isLeader && highestRank?.service === "RAF") {
          return;
        }
        if (isCtm && hasLegacyCmt) {
          return;
        }

        if (
          (isLeader && canonicalNameLC !== highestLeadershipLC) ||
          (isMarks && nameLC !== highestMarksmanshipLC) ||
          (isPilot && nameLC !== highestPilotLC) ||
          (isCtm && nameLC !== highestCtmLC)
        ) {
          return;
        }

        const restrictedRankSetLC = new Set(
          (qualification?.restrictedRanks || []).map(toLC)
        );
        if (qualification?.imageKey && !restrictedRankSetLC.has(highestRankLC)) {
          if (nameLC === cmtKeyLC && !is16CSMR) {
            return;
          }
          qualsToRender.push(qualification);
        }
      });

      const renderedQualNames = new Set(
        qualsToRender.map((qualification) => qualification?.name).filter(Boolean)
      );
      const marksmanshipNames = allQualifications
        .map((entry) => toLC(entry?.qual?.name))
        .filter((name) => name && marksmanshipOrderSetLC.has(name));
      const highestMarksmanshipAdditionalLC = marksmanshipNames.length
        ? highestIn(marksmanshipOrderLC, new Set(marksmanshipNames))
        : null;

      const filterAdditionalQualificationOverrides = (entries) => {
        if (!entries.length) {
          return [];
        }

        const byName = new Map(entries.map((entry) => [entry?.qual?.name, entry]));
        if (byName.has("Advanced AT")) {
          byName.delete("Basic AT");
        }
        if (byName.has("Advanced Signaller")) {
          byName.delete("Basic Signals");
        }

        const filtered = Array.from(byName.values());
        const commandNames = filtered
          .map((entry) => canonicalLeadershipName(toLC(entry?.qual?.name)))
          .filter((name) => name && leadershipOrderSetLC.has(name));
        const highestCommandLC = commandNames.length
          ? highestIn(leadershipOrderLC, new Set(commandNames))
          : null;

        if (!highestCommandLC) {
          return filtered;
        }

        return filtered.filter((entry) => {
          const nameLC = canonicalLeadershipName(toLC(entry?.qual?.name));
          if (!leadershipOrderSetLC.has(nameLC)) {
            return true;
          }
          return nameLC === highestCommandLC;
        });
      };

      return filterAdditionalQualificationOverrides(
        allQualifications
          .filter((entry) => !renderedQualNames.has(entry?.qual?.name))
          .filter((entry) => {
            const nameLC = toLC(entry?.qual?.name);
            if (!nameLC || !marksmanshipOrderSetLC.has(nameLC)) {
              return true;
            }
            return highestMarksmanshipAdditionalLC
              ? nameLC === highestMarksmanshipAdditionalLC
              : true;
          })
      ).map((entry) => ({
        name: entry?.label || entry?.qual?.name || "",
        imageUrl: entry?.qual?.tooltipImage || entry?.qual?.imageKey || null,
      }));
    } catch {
      return null;
    }
  }

  #fallbackAdditionalQualifications(userBadges, idToBadge) {
    const matched = [];

    (Array.isArray(userBadges) ? userBadges : []).forEach((entry) => {
      const badge = idToBadge.get(entry?.badge_id);
      const name = `${badge?.name || ""}`.trim();
      if (!name) {
        return;
      }

      const order = ADDITIONAL_QUALIFICATIONS_ORDER_MAP.get(name.toLowerCase());
      if (!Number.isFinite(order)) {
        return;
      }

      matched.push({
        name,
        order,
        imageUrl: null,
      });
    });

    return matched;
  }

  #formatAdditionalQualificationEntries(entries) {
    const matched = [];
    const seen = new Set();

    (Array.isArray(entries) ? entries : []).forEach((entry) => {
      const rawName = `${entry?.name || ""}`.trim();
      if (!rawName) {
        return;
      }

      const lowerName = rawName.toLowerCase();
      if (seen.has(lowerName)) {
        return;
      }
      seen.add(lowerName);

      const mapOrder = ADDITIONAL_QUALIFICATIONS_ORDER_MAP.get(lowerName);
      const order =
        Number.isFinite(entry?.order) && entry.order >= 0
          ? entry.order
          : Number.isFinite(mapOrder)
            ? mapOrder
            : Number.MAX_SAFE_INTEGER;
      const name = Number.isFinite(mapOrder)
        ? ADDITIONAL_QUALIFICATIONS_ORDER[mapOrder] || rawName
        : rawName;

      let imageUrl = `${entry?.imageUrl || ""}`.trim();
      if (!imageUrl) {
        const imageFile = ADDITIONAL_QUALIFICATIONS_IMAGE_MAP[lowerName] || null;
        imageUrl = imageFile
          ? getURLWithCDN(
            `/plugins/discourse-project-uniform/images/tooltip_qualificationimages/${imageFile}`
          )
          : "";
      }

      matched.push({
        name,
        order,
        imageUrl: imageUrl || null,
      });
    });

    matched.sort((a, b) => {
      if (a.order !== b.order) {
        return a.order - b.order;
      }
      return a.name.localeCompare(b.name, undefined, { sensitivity: "base" });
    });

    return matched.map((entry) => ({
      name: entry.name,
      imageUrl: entry.imageUrl,
    }));
  }

  async #fetchAdditionalQualifications(user) {
    const requestUrl = this.#userBadgesUrlForUser(user);
    if (!requestUrl) {
      return [];
    }

    try {
      const response = await fetch(requestUrl, {
        method: "GET",
        credentials: "same-origin",
        headers: { Accept: "application/json" },
      });

      if (!response.ok) {
        return [];
      }

      const payload = await response.json();
      const badges = Array.isArray(payload?.badges) ? payload.badges : [];
      const userBadges = Array.isArray(payload?.user_badges) ? payload.user_badges : [];
      if (!badges.length || !userBadges.length) {
        return [];
      }

      const idToBadge = new Map(
        badges
          .filter((badge) => badge?.id && badge?.name)
          .map((badge) => [badge.id, badge])
      );

      const projectUniformEntries =
        this.#resolveAdditionalQualificationsFromProjectUniform(
          user,
          userBadges,
          idToBadge
        );
      if (projectUniformEntries !== null) {
        return this.#formatAdditionalQualificationEntries(projectUniformEntries);
      }

      return this.#formatAdditionalQualificationEntries(
        this.#fallbackAdditionalQualifications(userBadges, idToBadge)
      );
    } catch {
      return [];
    }
  }

  async #preloadAdditionalQualificationImages(qualifications) {
    const urls = (Array.isArray(qualifications) ? qualifications : [])
      .map((qualification) => qualification?.imageUrl)
      .filter(Boolean);

    if (!urls.length) {
      return;
    }

    await Promise.all(urls.map((url) => this.#preloadImageUrl(url)));
  }

  async #preloadImageUrl(url) {
    if (!url || typeof Image === "undefined") {
      return;
    }

    await new Promise((resolve) => {
      const image = new Image();
      let settled = false;

      const finish = () => {
        if (settled) {
          return;
        }

        settled = true;
        image.onload = null;
        image.onerror = null;
        resolve();
      };

      image.onload = finish;
      image.onerror = finish;
      image.src = url;

      // Avoid hanging forever on stalled image requests.
      window.setTimeout(finish, 5000);
    });
  }

  <template>
    <div
      class={{this.wrapperClass}}
      data-orbat-code={{@node.code}}
      data-orbat-level={{@node.level}}
    >
      {{#if this.shouldShowHeader}}
        <header
          class={{concat "orbat-node__header" (if this.hasIcon " orbat-node__header--with-icon" "")}}
        >
          {{#if this.hasBadge}}
            {{#if this.shouldTintBadge}}
              <span
                class="orbat-node__badge-wrap"
                style={{this.badgeMaskStyle}}
                aria-hidden="true"
              >
                <img
                  class={{this.badgeSourceClass}}
                  src={{this.badge}}
                  style={{this.badgeStyle}}
                  alt=""
                  aria-hidden="true"
                />
                <span
                  class="orbat-node__badge--tint"
                  aria-hidden="true"
                ></span>
              </span>
            {{else}}
              <img
                class={{this.badgeClass}}
                src={{this.badge}}
                style={{this.badgeStyle}}
                alt=""
                aria-hidden="true"
              />
            {{/if}}
          {{/if}}
          <div class="orbat-node__title">
            {{#if this.hasIcon}}
              {{#if this.shouldTintIcon}}
                <span class="orbat-node__icon-wrap" style={{this.iconMaskStyle}}>
                  <img
                    class={{this.iconSourceClass}}
                    src={{this.icon}}
                    alt={{@node.label}}
                  />
                  <span class="orbat-node__icon--tint" aria-hidden="true"></span>
                </span>
              {{else}}
                <img
                  class={{this.iconClass}}
                  src={{this.icon}}
                  alt={{@node.label}}
                />
              {{/if}}
            {{/if}}
            <h3
              class="orbat-node__label"
              style={{this.labelContainerStyle}}
            >
              <span
                class="orbat-node__label-text"
                style={{this.labelTextStyle}}
                {{didInsert this.registerLabelText}}
                {{didUpdate this.refreshLabelText @node.label this.hasIcon this.labelFontSize}}
                {{willDestroy this.unregisterLabelText}}
              >
                {{@node.label}}
              </span>
            </h3>
          </div>
        </header>
      {{/if}}

      {{#unless this.isNodeHidden}}
        <div class="orbat-node__card">
          {{#if @node.description}}
            <p class="orbat-node__description">
              {{@node.description}}
            </p>
          {{/if}}

          {{#if this.hasUsers}}
            <div
              class="orbat-node__users"
              {{didInsert this.registerUsersContainer}}
              {{didUpdate this.refreshUsersContainer this.users.length this.uniformHoverPreviewEnabled}}
              {{willDestroy this.unregisterUsersContainer}}
            >
              {{#each this.userColumns as |column|}}
                <ul class="orbat-node__users-column">
                  {{#each column as |user|}}
                    <li
                      class={{concat "orbat-node__user" (if (this.isUniformPreviewActive user) " orbat-node__user--uniform-preview-active" "")}}
                      data-uniform-preview-key={{this.uniformPreviewKey user}}
                      {{on "mouseenter" (fn this.handleUserHoverEnter user)}}
                      {{on "mouseleave" (fn this.handleUserHoverLeave user)}}
                      {{on "focusin" (fn this.handleUserHoverEnter user)}}
                      {{on "focusout" (fn this.handleUserHoverLeave user)}}
                      {{on "pointerdown" (fn this.handleUserPointerDown user)}}
                      {{on "mousedown" (fn this.handleUserMouseDown user)}}
                    >
                      {{#if this.showAvatars}}
                        <DUserAvatar
                          @user={{user}}
                          @size="small"
                          class="orbat-node__avatar"
                        />
                      {{/if}}
                      <a
                        href={{or user.summaryPath user.profilePath user.path}}
                        class="orbat-node__user-link"
                        {{on "click" (fn this.openSummary user)}}
                      >
                        {{this.formatDisplayName user}}
                      </a>

                      {{#if (this.isUniformPreviewVisible user)}}
                        <span
                          class={{this.uniformPreviewClass user}}
                          style={{this.uniformPreviewStyle user}}
                          role="tooltip"
                          {{didInsert this.registerUniformPreviewElement user}}
                          {{didUpdate this.updateUniformPreviewElement user (this.isUniformPreviewLoaded user) (this.uniformPreviewHasAdditionalQualifications user)}}
                          {{willDestroy this.unregisterUniformPreviewElement user}}
                        >
                          {{#if (this.isUniformPreviewLoaded user)}}
                            <img
                              class="orbat-node__uniform-preview-image"
                              src={{this.uniformPreviewUrl user}}
                              alt={{this.uniformPreviewAlt user}}
                              loading="lazy"
                              decoding="async"
                            />
                            <span class="orbat-node__uniform-preview-title">
                              {{this.uniformPreviewDisplayName user}}
                            </span>

                            {{#if (this.uniformPreviewHasAdditionalQualifications user)}}
                              <span class="orbat-node__uniform-preview-quals-title">
                                {{this.uniformPreviewQualificationsTitle user}}
                              </span>
                              <span class="orbat-node__uniform-preview-quals">
                                {{#each (this.uniformPreviewAdditionalQualificationRows user) as |row|}}
                                  <span class="orbat-node__uniform-preview-quals-row">
                                    {{#each row as |qualification|}}
                                      <span class="orbat-node__uniform-preview-qual">
                                        {{#if qualification.imageUrl}}
                                          <img
                                            class="orbat-node__uniform-preview-qual-image"
                                            src={{qualification.imageUrl}}
                                            alt={{qualification.name}}
                                            loading="lazy"
                                            decoding="async"
                                          />
                                        {{/if}}
                                        <span class="orbat-node__uniform-preview-qual-name">
                                          {{qualification.name}}
                                        </span>
                                      </span>
                                    {{/each}}
                                  </span>
                                {{/each}}
                              </span>
                            {{/if}}
                          {{else}}
                            <span class="orbat-node__uniform-preview-loading">
                              <span class="orbat-node__uniform-preview-spinner" aria-hidden="true"></span>
                              <span class="orbat-node__uniform-preview-loading-text">
                                {{i18n "orbat.node.uniform_preview_loading"}}
                              </span>
                            </span>
                          {{/if}}
                        </span>
                      {{/if}}
                    </li>
                  {{/each}}
                </ul>
              {{/each}}
            </div>
          {{else if this.showPlaceholder}}
            <div class="orbat-node__placeholder">
              {{this.placeholderText}}
            </div>
          {{/if}}
        </div>
      {{/unless}}

    </div>
  </template>
}

````

### assets/javascripts/discourse/components/orbat-tree.gjs

````js
import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { concat } from "@ember/helper";
import { action } from "@ember/object";
import didInsert from "@ember/render-modifiers/modifiers/did-insert";
import didUpdate from "@ember/render-modifiers/modifiers/did-update";
import willDestroy from "@ember/render-modifiers/modifiers/will-destroy";
import { scheduleOnce } from "@ember/runloop";
import { trustHTML } from "@ember/template";
import { getURLWithCDN } from "discourse/lib/get-url";
import DConditionalLoadingSpinner from "discourse/ui-kit/d-conditional-loading-spinner";
import { i18n } from "discourse-i18n";
import OrbatBranch from "./orbat-branch";

const GAP_TOKEN_MAP = {
  xs: "12px",
  sm: "20px",
  md: "28px",
  lg: "36px",
  xl: "48px",
};

/**
 * @component orbat-tree
 * @param {Object} tree - Resolved ORBAT tree payload
 */
export default class OrbatTree extends Component {
  @tracked isReady = false;
  @tracked scrollbarContentWidth = null;
  @tracked scrollbarViewportWidth = null;
  _readyScheduled = false;
  _readyCount = 0;
  _expectedNodes = 0;
  _rootElement = null;
  _readyTimeout = null;
  _readyToken = 0;
  _finalizingReady = false;
  _canvasElement = null;
  _scrollbarElement = null;
  _refreshFrame = null;
  _syncingFromCanvas = false;
  _syncingFromScrollbar = false;

  get tree() {
    return this.args.tree || {};
  }

  get nodes() {
    return this.tree.nodes || [];
  }

  get rootNodes() {
    return this._buildHierarchy();
  }

  get sections() {
    return this._buildSections();
  }

  get hasNodes() {
    return this.rootNodes.length > 0;
  }

  get mastheadLogo() {
    return this.resolveImage("16th_air_assault.svg");
  }

  get mastheadLogoIsSvg() {
    return this.#isSvgAsset(this.mastheadLogo);
  }

  get mastheadLogoShouldTint() {
    return !this.#isTintExcluded(this.mastheadLogo, this.tintExclusionList);
  }

  get mastheadMaskStyle() {
    return this.#maskStyle(this.mastheadLogo, "--orbat-masthead-mask");
  }

  get display() {
    return this.tree.display || {};
  }

  get tintExclusionList() {
    return this.#normalizeExclusionList(
      this.display.tintExcludeSvgs ?? this.display.tint_exclude_svgs
    );
  }

  get rootStyle() {
    const styles = [];
    if (this.display.rootColumns) {
      styles.push(`--orbat-root-columns:${this.display.rootColumns};`);
    }

    return styles.length ? trustHTML(styles.join("")) : null;
  }

  get rootLayoutClass() {
    const layout = (this.display.rootLayout || "column").toLowerCase();
    return layout === "row"
      ? "orbat-tree__list--row"
      : "orbat-tree__list--column";
  }

  get errors() {
    return this.tree.errors || [];
  }

  get hasErrors() {
    return this.errors.length > 0;
  }

  get showStickyScrollbar() {
    if (!this.isReady) {
      return false;
    }

    if (!this.scrollbarContentWidth || !this.scrollbarViewportWidth) {
      return false;
    }

    return this.scrollbarContentWidth > this.scrollbarViewportWidth + 1;
  }

  get scrollbarContentStyle() {
    if (!this.scrollbarContentWidth) {
      return null;
    }

    return trustHTML(`width: ${this.scrollbarContentWidth}px;`);
  }

  get uniqueMemberCount() {
    if (!this.nodes.length) {
      return 0;
    }

    const seen = new Set();

    const addUser = (user) => {
      if (!user) {
        return;
      }

      const key = user.id ?? user.username ?? user.name;
      if (key === undefined || key === null || key === "") {
        return;
      }

      seen.add(`${key}`);
    };

    const walk = (node) => {
      (node.users || []).forEach(addUser);
      (node.children || []).forEach(walk);
    };

    this.nodes.forEach(walk);
    return seen.size;
  }

  get showMemberCount() {
    return this.isReady && this.uniqueMemberCount > 0;
  }

  resolveImage(filename) {
    if (!filename) {
      return null;
    }

    const sanitized = filename.replace(/^\/+/g, "");
    let path = sanitized;

    if (!path.includes("/")) {
      path = `images/common/${path}`;
    } else if (!path.startsWith("images/")) {
      path = `images/${path}`;
    }

    return getURLWithCDN(`/plugins/discourse-orbat/${path}`);
  }

  _buildHierarchy() {
    const clones = this.nodes.map((node) => this._cloneNode(node));
    const byCode = new Map();

    const register = (node) => {
      byCode.set(node.code, node);
      (node.children || []).forEach(register);
    };

    clones.forEach(register);

    const roots = [];

    const attachToParent = (node) => {
      const parentCode = node.parentCode || this._deriveParentCode(node.code);
      if (parentCode && byCode.has(parentCode) && byCode.get(parentCode) !== node) {
        const parent = byCode.get(parentCode);
        parent.children = parent.children || [];
        if (!parent.children.some((child) => child.code === node.code)) {
          parent.children.push(node);
        }
        return true;
      }

      return false;
    };

    clones.forEach((node) => {
      if (!attachToParent(node)) {
        roots.push(node);
      }
    });

    return roots;
  }

  _buildSections() {
    const rootNodes = this.rootNodes;
    if (!rootNodes.length) {
      return [];
    }

    const configSections = this._normalizeSectionConfig(this.display.rootSections);
    const claimedCodes = new Set();
    const sections = [];

    const assignNodes = (prefixes) => {
      if (!prefixes.length) {
        return [];
      }

      const matches = [];
      rootNodes.forEach((node) => {
        if (claimedCodes.has(node.code)) {
          return;
        }

        if (this._matchesSection(node, prefixes)) {
          claimedCodes.add(node.code);
          matches.push(node);
        }
      });

      return matches;
    };

    if (configSections.length) {
      configSections.forEach((section) => {
        const nodes = assignNodes(section.prefixes);
        if (!nodes.length && !section.showEmpty) {
          return;
        }

        sections.push(this._decorateSection(section, nodes, sections.length));
      });
    }

    const leftovers = rootNodes.filter((node) => !claimedCodes.has(node.code));

    if (!sections.length) {
      return this._autoSections(rootNodes);
    }

    if (leftovers.length) {
      sections.push(
        this._decorateSection(
          {
            id: "orbat-section-remaining",
            prefixes: [],
            layout: {},
            title: null,
            subtitle: null,
            description: null,
            showEmpty: false,
          },
          leftovers,
          sections.length
        )
      );
    }

    return sections;
  }

  _autoSections(rootNodes) {
    const byPrefix = new Map();
    const ordered = [];

    rootNodes.forEach((node) => {
      const prefix = this._rootPrefix(node.code) || "misc";
      if (!byPrefix.has(prefix)) {
        const id = `auto-${prefix}`;
        const descriptor = {
          id,
          prefixes: prefix === "misc" ? [] : [prefix],
          layout: {},
          title: null,
          subtitle: null,
          description: null,
          showEmpty: false,
        };
        byPrefix.set(prefix, descriptor);
        ordered.push(descriptor);
      }

      const group = byPrefix.get(prefix);
      group.nodes = group.nodes || [];
      group.nodes.push(node);
    });

    return ordered.map((section, index) =>
      this._decorateSection(section, section.nodes || [], index)
    );
  }

  _decorateSection(section, nodes, index) {
    const layout = section.layout || {};
    const layoutType =
      (layout.type || layout.mode || this.display.rootLayout || "column")
        .toString()
        .toLowerCase();
    const layoutClass = this._sectionLayoutClass(layoutType);
    const columns =
      layout.columns ??
      layout.cols ??
      this.display.rootColumns ??
      null;
    const gap = layout.gap;
    const style = this._sectionStyle(columns, gap);

    const id = section.id || `orbat-section-${index + 1}`;

    return {
      id,
      nodes,
      layoutClass,
      listStyle: style,
      title: section.title,
      subtitle: section.subtitle,
      description: section.description,
      hasHeading: Boolean(
        section.title || section.subtitle || section.description
      ),
      showEmpty: section.showEmpty,
      emptyLabel: section.emptyLabel || this.display.emptyLabel,
    };
  }

  _normalizeSectionConfig(rawSections) {
    if (!Array.isArray(rawSections)) {
      return [];
    }

    return rawSections
      .map((section, index) => this._normalizeSectionEntry(section, index))
      .filter(Boolean);
  }

  _normalizeSectionEntry(section, index) {
    if (section === null || section === undefined) {
      return null;
    }

    if (typeof section === "string" || typeof section === "number") {
      return {
        id: `config-section-${index + 1}`,
        prefixes: [section.toString()],
        layout: {},
        title: null,
        subtitle: null,
        description: null,
        showEmpty: false,
      };
    }

    if (typeof section !== "object") {
      return null;
    }

    const prefixes = this._normalizePrefixes(section);

    return {
      id: section.id,
      prefixes,
      layout: section.layout || {},
      title: section.title,
      subtitle: section.subtitle,
      description: section.description,
      showEmpty: section.showEmpty ? true : false,
      emptyLabel: section.emptyLabel || section.placeholder,
    };
  }

  _normalizePrefixes(section) {
    const sources = [];
    if (Array.isArray(section.prefixes)) {
      sources.push(...section.prefixes);
    }
    if (Array.isArray(section.codes)) {
      sources.push(...section.codes);
    }
    if (section.prefix) {
      sources.push(section.prefix);
    }
    if (section.code) {
      sources.push(section.code);
    }
    if (section.match) {
      sources.push(section.match);
    }

    return sources
      .map((value) => (value === null || value === undefined ? "" : value))
      .map((value) => value.toString().trim())
      .filter((value) => value.length > 0);
  }

  _matchesSection(node, prefixes) {
    if (!prefixes.length) {
      return false;
    }

    const code = node?.code?.toString() || "";
    const rootPrefix = this._rootPrefix(code);

    return prefixes.some((prefix) => {
      const normalized = prefix.toString().trim();
      if (!normalized.length) {
        return false;
      }

      if (normalized.includes(".")) {
        return code === normalized || code.startsWith(`${normalized}.`);
      }

      return rootPrefix === normalized;
    });
  }

  _rootPrefix(code) {
    if (!code && code !== 0) {
      return null;
    }

    const parts = code.toString().split(".");
    return parts[0] || null;
  }

  _sectionLayoutClass(type) {
    return type === "row" ? "orbat-tree__list--row" : "orbat-tree__list--column";
  }

  _sectionStyle(columns, gap) {
    const styles = [];
    if (columns !== null && columns !== undefined) {
      const value =
        typeof columns === "number" || /^\d+$/.test(columns)
          ? `${columns}`
          : columns.toString();
      styles.push(`--orbat-root-columns:${value};`);
    }

    const gapValue = this._resolveGap(gap);
    if (gapValue) {
      styles.push(`--orbat-node-gap:${gapValue};`);
    }

    return styles.length ? trustHTML(styles.join("")) : null;
  }

  _resolveGap(rawGap) {
    if (!rawGap && rawGap !== 0) {
      return null;
    }

    if (typeof rawGap === "number") {
      return `${rawGap}px`;
    }

    const value = rawGap.toString().trim();
    if (!value.length) {
      return null;
    }

    if (/^\d+$/.test(value)) {
      return `${value}px`;
    }

    const token = value.toLowerCase();
    return GAP_TOKEN_MAP[token] || value;
  }

  @action
  registerRoot(element) {
    this._rootElement = element;
    this.isReady = false;
    this._finalizingReady = false;
    this._readyToken += 1;
    this.scrollbarContentWidth = null;
    this.scrollbarViewportWidth = null;
    this._readyCount = 0;
    this._expectedNodes = this.#expectedNodeCount();
    this.#scheduleReady();
  }

  @action
  resetReady() {
    this.isReady = false;
    this._finalizingReady = false;
    this._readyToken += 1;
    this.scrollbarContentWidth = null;
    this.scrollbarViewportWidth = null;
    this._readyCount = 0;
    this._expectedNodes = this.#expectedNodeCount();
    this.#scheduleReady();
  }

  #scheduleReady() {
    if (this._readyScheduled || this.isReady) {
      return;
    }

    this._readyScheduled = true;
    scheduleOnce("afterRender", this, this.#waitForDomReady);

    if (this._readyTimeout) {
      clearTimeout(this._readyTimeout);
    }

    this._readyTimeout = setTimeout(() => {
      if (!this.isReady) {
        this.#finalizeReady();
      }
    }, 1200);
  }

  #waitForDomReady() {
    this._readyScheduled = false;
    if (this.isDestroying || this.isDestroyed) {
      return;
    }

    const expected = this.#expectedNodeCount();
    this._expectedNodes = expected;
    if (!expected) {
      this.#finalizeReady();
      return;
    }

    const rootElement = this._rootElement;
    if (!rootElement) {
      this.#finalizeReady();
      return;
    }

    const check = () => {
      if (this.isDestroying || this.isDestroyed) {
        return;
      }

      if (this._readyCount >= expected) {
        this.#finalizeReady();
      } else {
        requestAnimationFrame(check);
      }
    };

    requestAnimationFrame(check);
  }

  #expectedNodeCount() {
    return this.#countNodes(this.rootNodes);
  }

  #countNodes(nodes) {
    if (!nodes || !nodes.length) {
      return 0;
    }

    return nodes.reduce((total, node) => {
      return total + 1 + this.#countNodes(node.children || []);
    }, 0);
  }

  #finalizeReady() {
    if (this.isReady || this._finalizingReady) {
      return;
    }

    if (this._readyTimeout) {
      clearTimeout(this._readyTimeout);
      this._readyTimeout = null;
    }

    const token = this._readyToken;
    this._finalizingReady = true;

    const completeReady = () => {
      if (this.isDestroying || this.isDestroyed) {
        this._finalizingReady = false;
        return;
      }

      if (token !== this._readyToken) {
        this._finalizingReady = false;
        return;
      }

      this.isReady = true;
      this._finalizingReady = false;
      this._scheduleScrollbarRefresh();
    };

    requestAnimationFrame(() => {
      requestAnimationFrame(() => {
        requestAnimationFrame(() => {
          if (this.isDestroying || this.isDestroyed) {
            this._finalizingReady = false;
            return;
          }
          this.#waitForImages().then(completeReady);
        });
      });
    });
  }

  @action
  handleBranchReady() {
    if (this.isDestroying || this.isDestroyed) {
      return;
    }

    const expected = this._expectedNodes || this.#expectedNodeCount();
    if (!expected) {
      this.#finalizeReady();
      return;
    }

    this._readyCount += 1;
    if (this._readyCount >= expected) {
      this.#finalizeReady();
    }
  }

  @action
  registerCanvas(element) {
    this._canvasElement = element;
    this._scheduleScrollbarRefresh();
    if (typeof window !== "undefined") {
      window.addEventListener("resize", this.handleWindowResize);
    }
  }

  @action
  unregisterCanvas(element) {
    if (this._canvasElement === element) {
      this._canvasElement = null;
    }
    if (typeof window !== "undefined") {
      window.removeEventListener("resize", this.handleWindowResize);
    }
  }

  @action
  registerScrollbar(element) {
    this._scrollbarElement = element;
    this._syncScrollbarPosition();
  }

  @action
  unregisterScrollbar(element) {
    if (this._scrollbarElement === element) {
      this._scrollbarElement = null;
    }
  }

  @action
  refreshScrollbar(element) {
    if (element) {
      this._canvasElement = element;
    }
    this._scheduleScrollbarRefresh();
  }

  @action
  handleWindowResize() {
    this._scheduleScrollbarRefresh();
  }

  @action
  handleCanvasScroll(event) {
    if (this._syncingFromScrollbar) {
      return;
    }

    const target = event?.target;
    if (!target || !this._scrollbarElement) {
      return;
    }

    this._syncingFromCanvas = true;
    this._scrollbarElement.scrollLeft = target.scrollLeft;
    requestAnimationFrame(() => {
      this._syncingFromCanvas = false;
    });
  }

  @action
  handleScrollbarScroll(event) {
    if (this._syncingFromCanvas) {
      return;
    }

    const target = event?.target;
    if (!target || !this._canvasElement) {
      return;
    }

    this._syncingFromScrollbar = true;
    this._canvasElement.scrollLeft = target.scrollLeft;
    requestAnimationFrame(() => {
      this._syncingFromScrollbar = false;
    });
  }

  willDestroy() {
    super.willDestroy?.(...arguments);
    if (this._readyTimeout) {
      clearTimeout(this._readyTimeout);
      this._readyTimeout = null;
    }
    if (this._refreshFrame && typeof window !== "undefined") {
      window.cancelAnimationFrame?.(this._refreshFrame);
      this._refreshFrame = null;
    }
    if (typeof window !== "undefined") {
      window.removeEventListener("resize", this.handleWindowResize);
    }
  }

  _cloneNode(node) {
    return {
      ...node,
      children: (node.children || []).map((child) => this._cloneNode(child)),
    };
  }

  _deriveParentCode(code) {
    if (!code) {
      return null;
    }

    const parts = code.toString().split(".");
    if (parts.length < 2) {
      return null;
    }

    parts.pop();
    return parts.join(".");
  }

  #maskStyle(source, variableName) {
    if (!source) {
      return null;
    }

    return trustHTML(`${variableName}: url("${source}");`);
  }

  #isSvgAsset(value) {
    if (!value) {
      return false;
    }

    const raw = `${value}`.trim();
    if (!raw) {
      return false;
    }

    return /\.svg(\?.*)?(#.*)?$/i.test(raw);
  }

  #normalizeExclusionList(value) {
    if (value === undefined) {
      return ["16th_air_assault.svg"];
    }

    if (value === null) {
      return [];
    }

    let list = [];

    if (Array.isArray(value)) {
      list = value;
    } else if (typeof value === "string") {
      list = value.split(/[,\n|]/);
    } else {
      return [];
    }

    return list
      .map((entry) => `${entry}`.trim())
      .filter(Boolean)
      .map((entry) => {
        const [path] = entry.split(/[?#]/, 1);
        const filename = path.split("/").pop();
        return filename ? filename.toLowerCase() : "";
      })
      .filter(Boolean);
  }

  #isTintExcluded(value, exclusions) {
    if (!value) {
      return false;
    }

    const raw = `${value}`.trim();
    if (!raw) {
      return false;
    }

    const [path] = raw.split(/[?#]/, 1);
    const filename = path.split("/").pop()?.toLowerCase();
    if (!filename) {
      return false;
    }

    const list = Array.isArray(exclusions) ? exclusions : [];
    return list.includes(filename);
  }

  #waitForImages() {
    const rootElement = this._rootElement;
    if (!rootElement || typeof document === "undefined") {
      return Promise.resolve();
    }

    const images = Array.from(rootElement.querySelectorAll("img"));
    if (!images.length) {
      return Promise.resolve();
    }

    const pending = images.filter((img) => !img.complete);
    if (!pending.length) {
      return Promise.resolve();
    }

    return new Promise((resolve) => {
      let remaining = pending.length;

      const done = () => {
        remaining -= 1;
        if (remaining <= 0) {
          resolve();
        }
      };

      pending.forEach((img) => {
        img.addEventListener("load", done, { once: true });
        img.addEventListener("error", done, { once: true });
      });
    });
  }

  _scheduleScrollbarRefresh() {
    if (!this._canvasElement || typeof window === "undefined") {
      return;
    }

    if (this._refreshFrame) {
      window.cancelAnimationFrame?.(this._refreshFrame);
    }

    this._refreshFrame = window.requestAnimationFrame?.(() => {
      this._refreshFrame = null;
      this._refreshScrollbar();
    });

    if (!this._refreshFrame) {
      this._refreshScrollbar();
    }
  }

  _refreshScrollbar() {
    const canvas = this._canvasElement;
    if (!canvas) {
      this.scrollbarContentWidth = null;
      this.scrollbarViewportWidth = null;
      return;
    }

    const contentWidth = canvas.scrollWidth || 0;
    const viewportWidth = canvas.clientWidth || 0;

    this.scrollbarContentWidth = contentWidth || null;
    this.scrollbarViewportWidth = viewportWidth || null;

    this._syncScrollbarPosition();
  }

  _syncScrollbarPosition() {
    if (!this._scrollbarElement || !this._canvasElement) {
      return;
    }

    this._scrollbarElement.scrollLeft = this._canvasElement.scrollLeft;
  }

  <template>
    <div class="orbat-page">
      <div
        class="orbat-page__canvas"
        {{didInsert this.registerCanvas}}
        {{didUpdate this.refreshScrollbar this.tree.generatedAt this.isReady}}
        {{willDestroy this.unregisterCanvas}}
        {{on "scroll" this.handleCanvasScroll}}
      >
        <div class="orbat-page__canvas-inner">
          {{#if this.hasErrors}}
            <section class="orbat-alert">
              <h2 class="orbat-alert__title">
                {{i18n "orbat.page.errors_title"}}
              </h2>
              <ul class="orbat-alert__list">
                {{#each this.errors as |error|}}
                  <li>{{error}}</li>
                {{/each}}
              </ul>
            </section>
          {{/if}}

          <div
            class={{concat "orbat-tree__container" (unless this.isReady " orbat-tree__container--loading")}}
            {{didInsert this.registerRoot}}
            {{didUpdate this.resetReady this.tree.generatedAt}}
          >
            {{#unless this.isReady}}
              <div class="orbat-tree__loader">
                <DConditionalLoadingSpinner @condition={{true}} @size="large" />
              </div>
            {{/unless}}

            <nav
              class="orbat-tree"
              style={{unless this.isReady "display:none;"}}
            >
            <div class="orbat-tree__masthead orbat-page__masthead">
              {{#if (and this.mastheadLogoIsSvg this.mastheadLogoShouldTint)}}
                <span
                  class="orbat-page__masthead-logo-wrap"
                  style={{this.mastheadMaskStyle}}
                >
                  <img
                    class="orbat-page__masthead-logo orbat-page__masthead-logo--source"
                    src={{this.mastheadLogo}}
                    alt="16 Air Assault Brigade insignia"
                    width="50"
                    height="60"
                  />
                  <span class="orbat-page__masthead-logo--tint" aria-hidden="true"></span>
                </span>
              {{else}}
                <img
                  class="orbat-page__masthead-logo"
                  src={{this.mastheadLogo}}
                  alt="16 Air Assault Brigade insignia"
                  width="50"
                  height="60"
                />
              {{/if}}
              <div class="orbat-page__masthead-text">
                {{#if this.tree.title}}
                  <h1 class="orbat-page__title">
                    {{this.tree.title}}
                  </h1>
                {{/if}}
                {{#if this.tree.subtitle}}
                  <p class="orbat-page__subtitle">
                    {{this.tree.subtitle}}
                  </p>
                {{/if}}
              </div>
            </div>

            {{#if this.hasNodes}}
              {{#if this.sections.length}}
                <div class="orbat-tree__sections">
                  {{#each this.sections key="id" as |sectionGroup|}}
                    <section
                      class="orbat-tree__section"
                      data-orbat-section-id={{sectionGroup.id}}
                    >
                      {{#if sectionGroup.hasHeading}}
                        <header class="orbat-tree__section-header">
                          {{#if sectionGroup.title}}
                            <h2 class="orbat-tree__section-title">
                              {{sectionGroup.title}}
                            </h2>
                          {{/if}}
                          {{#if sectionGroup.subtitle}}
                            <p class="orbat-tree__section-subtitle">
                              {{sectionGroup.subtitle}}
                            </p>
                          {{/if}}
                          {{#if sectionGroup.description}}
                            <p class="orbat-tree__section-description">
                              {{sectionGroup.description}}
                            </p>
                          {{/if}}
                        </header>
                      {{/if}}

                      {{#if sectionGroup.nodes.length}}
                        <ul
                          class={{concat "orbat-tree__list " sectionGroup.layoutClass}}
                          style={{sectionGroup.listStyle}}
                        >
                          {{#each sectionGroup.nodes key="id" as |node|}}
                            <OrbatBranch
                              @node={{node}}
                              @display={{this.display}}
                              @notifyReady={{this.handleBranchReady}}
                            />
                          {{/each}}
                        </ul>
                      {{else if sectionGroup.showEmpty}}
                        <div class="orbat-empty orbat-tree__section-empty">
                          {{sectionGroup.emptyLabel}}
                        </div>
                      {{/if}}
                    </section>
                  {{/each}}
                </div>
              {{else}}
                <ul class={{concat "orbat-tree__list " this.rootLayoutClass}} style={{this.rootStyle}}>
                  {{#each this.rootNodes key="id" as |node|}}
                    <OrbatBranch
                      @node={{node}}
                      @display={{this.display}}
                      @notifyReady={{this.handleBranchReady}}
                    />
                  {{/each}}
                </ul>
              {{/if}}
            {{else}}
              <div class="orbat-empty">
                {{i18n "orbat.page.no_data"}}
              </div>
            {{/if}}
            </nav>
            {{#if this.showMemberCount}}
              <div class="orbat-page__member-count">
                <span class="orbat-page__member-count-text">
                  {{i18n "orbat.page.member_count" count=this.uniqueMemberCount}}
                </span>
              </div>
            {{/if}}
          </div>
        </div>
      </div>
      {{#if this.showStickyScrollbar}}
        <div
          class="orbat-page__sticky-scrollbar"
          {{didInsert this.registerScrollbar}}
          {{willDestroy this.unregisterScrollbar}}
          {{on "scroll" this.handleScrollbarScroll}}
        >
          <div
            class="orbat-page__sticky-scrollbar-content"
            style={{this.scrollbarContentStyle}}
          ></div>
        </div>
      {{/if}}
    </div>
  </template>
}

````

### assets/javascripts/discourse/connectors/admin-user-below-names/orbat-join-date.gjs

````js
import OrbatJoinDate from "../../components/orbat-join-date";

export default <template>
  <OrbatJoinDate @user={{@outletArgs.user}} />
</template>

````

### assets/javascripts/discourse/controllers/admin-plugins/orbat.js

````js
import { tracked } from "@glimmer/tracking";
import Controller from "@ember/controller";
import { action } from "@ember/object";
import { ajax } from "discourse/lib/ajax";
import { scheduleOnce } from "@ember/runloop";
import { popupAjaxError } from "discourse/lib/ajax-error";
import { i18n } from "discourse-i18n";
import { service } from "@ember/service";

/**
 * @class AdminPluginsOrbatController
 */
export default class AdminPluginsOrbatController extends Controller {
  @service siteSettings;

  @tracked data = { configuration: "" };
  @tracked tree = null;
  @tracked notice = null;
  @tracked previewState = "idle";
  @tracked disallow = false;
  @tracked isLoaded = false;
  @tracked orbatEnabled = false;
  @tracked orbatAdminOnly = false;
  @tracked orbatUniformHoverPreviewEnabled = false;
  @tracked orbatExclusiveGroups = "";
  @tracked orbatExclusiveGroupsPassthrough = "";
  @tracked updatingEnabled = false;
  @tracked updatingAdminOnly = false;
  @tracked updatingUniformHoverPreview = false;
  @tracked updatingExclusiveGroups = false;
  @tracked updatingExclusiveGroupsPassthrough = false;
  @tracked validationWarnings = [];

  formApi = null;
  _pendingFormSync = false;
  _exclusiveGroupsSaved = "";
  _exclusiveGroupsPassthroughSaved = "";

  setup(model) {
    if (model?.disallow) {
      this.disallow = true;
      this.isLoaded = false;
      return;
    }

    this.disallow = false;
    this.isLoaded = false;
    this.orbatEnabled = !!this.siteSettings?.orbat_enabled;
    this.orbatAdminOnly = !!this.siteSettings?.orbat_admin_only;
    this.orbatUniformHoverPreviewEnabled =
      !!this.siteSettings?.orbat_uniform_hover_preview_enabled;
    const exclusiveGroupsSetting = this.#normalizeExclusiveGroupsSetting(
      this.siteSettings?.orbat_exclusive_groups
    );
    const exclusiveGroupsDisplay = this.#formatExclusiveGroupsDisplay(
      exclusiveGroupsSetting
    );
    this.orbatExclusiveGroups = exclusiveGroupsDisplay;
    this._exclusiveGroupsSaved = exclusiveGroupsSetting;
    const exclusiveGroupsPassthroughSetting =
      this.#normalizeExclusiveGroupsSetting(
        this.siteSettings?.orbat_exclusive_groups_passthrough
      );
    const exclusiveGroupsPassthroughDisplay = this.#formatExclusiveGroupsDisplay(
      exclusiveGroupsPassthroughSetting
    );
    this.orbatExclusiveGroupsPassthrough = exclusiveGroupsPassthroughDisplay;
    this._exclusiveGroupsPassthroughSaved = exclusiveGroupsPassthroughSetting;

    let configuration = this.#prepareConfiguration(model?.configuration);

    if (!configuration && this.siteSettings?.orbat_json) {
      configuration = this.#prepareConfiguration(this.siteSettings.orbat_json);
    }

    this.data = {
      configuration,
    };
    this.tree = model?.tree || null;
    this.notice = null;
    this.previewState = "idle";
    this.isLoaded = true;
    this.#updateValidationWarnings(configuration);
    this._queueFormSync();
    this.#loadInitialPreview(configuration, this.tree);
  }

  get previewErrors() {
    return this.tree?.errors || [];
  }

  get allWarnings() {
    const warnings = new Set();
    (this.validationWarnings || []).forEach((warning) => {
      if (warning) {
        warnings.add(warning);
      }
    });
    (this.previewErrors || []).forEach((warning) => {
      if (warning) {
        warnings.add(warning);
      }
    });
    return Array.from(warnings);
  }

  get previewTree() {
    if (!this.tree) {
      return null;
    }

    if (!this.tree.errors || this.tree.errors.length === 0) {
      return this.tree;
    }

    return {
      ...this.tree,
      errors: [],
    };
  }

  get adminOnlyDisabled() {
    return !this.orbatEnabled || this.updatingAdminOnly;
  }

  get uniformHoverPreviewDisabled() {
    return !this.orbatEnabled || this.updatingUniformHoverPreview;
  }

  get exclusiveGroupsSaveDisabled() {
    return (
      this.updatingExclusiveGroups ||
      this.#normalizeExclusiveGroupsSetting(this.orbatExclusiveGroups) ===
        this._exclusiveGroupsSaved
    );
  }

  get exclusiveGroupsPassthroughSaveDisabled() {
    return (
      this.updatingExclusiveGroupsPassthrough ||
      this.#normalizeExclusiveGroupsSetting(
        this.orbatExclusiveGroupsPassthrough
      ) === this._exclusiveGroupsPassthroughSaved
    );
  }

  @action
  registerFormApi(api) {
    this.formApi = api;
    this._queueFormSync();
  }

  @action
  validateDraft(draftData, helpers) {
    helpers.removeError("configuration");

    const raw = draftData?.configuration;
    if (!raw || raw.trim().length === 0) {
      this.validationWarnings = [];
      return;
    }

    try {
      const parsed = JSON.parse(raw);
      this.validationWarnings = this.#buildValidationWarnings(parsed);
    } catch (error) {
      this.validationWarnings = [];
      helpers.addError("configuration", {
        title: i18n("orbat_admin.editor.heading"),
        message: error.message,
      });
    }
  }

  @action
  async save(draftData) {
    const configuration = draftData?.configuration ?? "";

    if (!this.ensureConfigurationValid(configuration)) {
      return;
    }

    try {
      await ajax("/admin/site_settings/orbat_json", {
        type: "PUT",
        data: { orbat_json: configuration },
      });

      const tree = await ajax("/admin/plugins/orbat/preview", {
        type: "POST",
        data: { configuration },
      });

      this.data = { configuration };
      this.tree = tree;
      this.notice = i18n("orbat_admin.notices.saved");
      this.previewState = "idle";
      this._queueFormSync();
    } catch (error) {
      popupAjaxError(error);
    }
  }

  @action
  async updateOrbatEnabled(event) {
    if (this.updatingEnabled) {
      return;
    }

    const checked = event?.target?.checked;
    if (checked === undefined || checked === this.orbatEnabled) {
      return;
    }

    this.updatingEnabled = true;
    const previousValue = this.orbatEnabled;
    this.orbatEnabled = checked;

    try {
      await this.#updateBooleanSetting("orbat_enabled", checked);
      if (this.siteSettings) {
        this.siteSettings.orbat_enabled = checked;
      }
    } catch (error) {
      this.orbatEnabled = previousValue;
      if (this.siteSettings) {
        this.siteSettings.orbat_enabled = previousValue;
      }
      popupAjaxError(error);
    } finally {
      this.updatingEnabled = false;
    }
  }

  @action
  async updateOrbatAdminOnly(event) {
    if (this.updatingAdminOnly) {
      return;
    }

    const checked = event?.target?.checked;
    if (checked === undefined || checked === this.orbatAdminOnly) {
      return;
    }

    this.updatingAdminOnly = true;
    const previousValue = this.orbatAdminOnly;
    this.orbatAdminOnly = checked;

    try {
      await this.#updateBooleanSetting("orbat_admin_only", checked);
      if (this.siteSettings) {
        this.siteSettings.orbat_admin_only = checked;
      }
    } catch (error) {
      this.orbatAdminOnly = previousValue;
      if (this.siteSettings) {
        this.siteSettings.orbat_admin_only = previousValue;
      }
      popupAjaxError(error);
    } finally {
      this.updatingAdminOnly = false;
    }
  }

  @action
  async updateOrbatUniformHoverPreviewEnabled(event) {
    if (this.updatingUniformHoverPreview) {
      return;
    }

    const checked = event?.target?.checked;
    if (
      checked === undefined ||
      checked === this.orbatUniformHoverPreviewEnabled
    ) {
      return;
    }

    this.updatingUniformHoverPreview = true;
    const previousValue = this.orbatUniformHoverPreviewEnabled;
    this.orbatUniformHoverPreviewEnabled = checked;

    try {
      await this.#updateBooleanSetting(
        "orbat_uniform_hover_preview_enabled",
        checked
      );
      if (this.siteSettings) {
        this.siteSettings.orbat_uniform_hover_preview_enabled = checked;
      }
    } catch (error) {
      this.orbatUniformHoverPreviewEnabled = previousValue;
      if (this.siteSettings) {
        this.siteSettings.orbat_uniform_hover_preview_enabled = previousValue;
      }
      popupAjaxError(error);
    } finally {
      this.updatingUniformHoverPreview = false;
    }
  }

  @action
  updateExclusiveGroupsInput(event) {
    this.orbatExclusiveGroups = event?.target?.value ?? "";
  }

  @action
  async saveExclusiveGroups(event) {
    event?.preventDefault();
    if (this.exclusiveGroupsSaveDisabled) {
      return;
    }

    this.updatingExclusiveGroups = true;
    const normalizedSetting = this.#normalizeExclusiveGroupsSetting(
      this.orbatExclusiveGroups
    );
    const normalizedDisplay = this.#formatExclusiveGroupsDisplay(
      this.orbatExclusiveGroups
    );

    try {
      await this.#updateTextSetting(
        "orbat_exclusive_groups",
        normalizedSetting
      );
      this.orbatExclusiveGroups = normalizedDisplay;
      this._exclusiveGroupsSaved = normalizedSetting;
      if (this.siteSettings) {
        this.siteSettings.orbat_exclusive_groups = normalizedSetting;
      }
    } catch (error) {
      popupAjaxError(error);
    } finally {
      this.updatingExclusiveGroups = false;
    }
  }

  @action
  updateExclusiveGroupsPassthroughInput(event) {
    this.orbatExclusiveGroupsPassthrough = event?.target?.value ?? "";
  }

  @action
  async saveExclusiveGroupsPassthrough(event) {
    event?.preventDefault();
    if (this.exclusiveGroupsPassthroughSaveDisabled) {
      return;
    }

    this.updatingExclusiveGroupsPassthrough = true;
    const normalizedSetting = this.#normalizeExclusiveGroupsSetting(
      this.orbatExclusiveGroupsPassthrough
    );
    const normalizedDisplay = this.#formatExclusiveGroupsDisplay(
      this.orbatExclusiveGroupsPassthrough
    );

    try {
      await this.#updateTextSetting(
        "orbat_exclusive_groups_passthrough",
        normalizedSetting
      );
      this.orbatExclusiveGroupsPassthrough = normalizedDisplay;
      this._exclusiveGroupsPassthroughSaved = normalizedSetting;
      if (this.siteSettings) {
        this.siteSettings.orbat_exclusive_groups_passthrough =
          normalizedSetting;
      }
    } catch (error) {
      popupAjaxError(error);
    } finally {
      this.updatingExclusiveGroupsPassthrough = false;
    }
  }

  @action
  async generatePreview(event) {
    event?.preventDefault();

    if (!this.formApi) {
      return;
    }

    const configuration = this.formApi.get("configuration") ?? "";
    if (!this.ensureConfigurationValid(configuration)) {
      return;
    }

    await this.#fetchPreview(configuration, {
      setPreviewState: true,
      notifyOnError: true,
    });
  }

  @action
  async restoreDefault(event) {
    event?.preventDefault();

    try {
      const model = await ajax("/admin/plugins/orbat/restore", {
        type: "POST",
      });

      this.setup(model);
      this.notice = i18n("orbat_admin.notices.restored");
    } catch (error) {
      popupAjaxError(error);
    }
  }

  @action
  ensureConfigurationValid(configuration) {
    if (!this.formApi) {
      return true;
    }

    this.formApi.removeError("configuration");

    const trimmed = configuration?.trim();
    if (!trimmed || trimmed.length === 0) {
      return true;
    }

    try {
      JSON.parse(configuration);
      return true;
    } catch (error) {
      this.formApi.addError("configuration", {
        title: i18n("orbat_admin.editor.heading"),
        message: error.message,
      });
      return false;
    }
  }

  _queueFormSync() {
    if (!this.formApi || !this.data) {
      return;
    }

    if (this._pendingFormSync) {
      return;
    }

    this._pendingFormSync = true;
    scheduleOnce("afterRender", this, this._flushFormSync);
  }

  _flushFormSync() {
    this._pendingFormSync = false;
    if (!this.formApi || !this.data) {
      return;
    }

    const payload = { ...this.data };
    this.formApi.setProperties?.(payload);
  }

  async #updateBooleanSetting(setting, value) {
    await ajax(`/admin/site_settings/${setting}`, {
      type: "PUT",
      data: {
        [setting]: value ? "true" : "false",
      },
    });
  }

  async #updateTextSetting(setting, value) {
    await ajax(`/admin/site_settings/${setting}`, {
      type: "PUT",
      data: {
        [setting]: value,
      },
    });
  }

  async #loadInitialPreview(configuration, existingTree) {
    const trimmed = configuration?.trim();
    if (!trimmed) {
      return;
    }

    if (existingTree?.errors?.length) {
      return;
    }

    await this.#fetchPreview(configuration, {
      setPreviewState: false,
      notifyOnError: false,
    });
  }

  async #fetchPreview(
    configuration,
    { setPreviewState = false, notifyOnError = true } = {}
  ) {
    if (setPreviewState) {
      this.previewState = "loading";
      this.notice = null;
    }

    try {
      this.tree = await ajax("/admin/plugins/orbat/preview", {
        type: "POST",
        data: { configuration },
      });
    } catch (error) {
      if (setPreviewState) {
        this.previewState = "error";
      }
      if (notifyOnError) {
        popupAjaxError(error);
      }
      return;
    } finally {
      if (setPreviewState && this.previewState === "loading") {
        this.previewState = "idle";
      }
    }
  }

  #prepareConfiguration(raw) {
    if (!raw) {
      return "";
    }

    if (typeof raw === "string") {
      const trimmed = raw.trim();
      if (trimmed.length === 0) {
        return "";
      }

      try {
        return JSON.stringify(JSON.parse(raw), null, 2);
      } catch (error) {
        return raw;
      }
    }

    try {
      return JSON.stringify(raw, null, 2);
    } catch (error) {
      return "";
    }
  }

  #normalizeExclusiveGroupList(raw) {
    if (!raw) {
      return [];
    }

    let list = [];

    if (Array.isArray(raw)) {
      list = raw;
    } else if (typeof raw === "string") {
      list = raw.split(/[|\n,]/);
    } else {
      return [];
    }

    return list.map((value) => `${value}`.trim()).filter(Boolean);
  }

  #normalizeExclusiveGroupsSetting(raw) {
    return this.#normalizeExclusiveGroupList(raw).join("|");
  }

  #formatExclusiveGroupsDisplay(raw) {
    return this.#normalizeExclusiveGroupList(raw).join(", ");
  }

  #updateValidationWarnings(raw) {
    if (!raw) {
      this.validationWarnings = [];
      return;
    }

    try {
      const parsed = typeof raw === "string" ? JSON.parse(raw) : raw;
      this.validationWarnings = this.#buildValidationWarnings(parsed);
    } catch (error) {
      this.validationWarnings = [];
    }
  }

  #buildValidationWarnings(config) {
    const warnings = [];
    if (!config || typeof config !== "object") {
      return warnings;
    }

    const nodes = config.nodes;
    const codeSet = new Set();
    const idSet = new Set();

    if (!Array.isArray(nodes)) {
      warnings.push(i18n("orbat_admin.validation.missing_nodes"));
    } else {
      nodes.forEach((node) =>
        this.#scanNode(node, warnings, codeSet, idSet)
      );
    }

    const rankPriority = Array.isArray(config.rankPriority)
      ? config.rankPriority
      : [];
    const rankDuplicates = this.#findDuplicates(rankPriority);
    if (rankDuplicates.length) {
      warnings.push(
        i18n("orbat_admin.validation.rank_priority_duplicates", {
          values: rankDuplicates.join(", "),
        })
      );
    }

    const rootSections = config.display?.rootSections;
    if (Array.isArray(rootSections)) {
      rootSections.forEach((section) => {
        const prefixes = []
          .concat(section?.prefixes || [])
          .concat(section?.prefix || [])
          .concat(section?.codes || [])
          .map((value) => `${value}`.trim())
          .filter(Boolean);

        if (!prefixes.length) {
          warnings.push(i18n("orbat_admin.validation.empty_root_section"));
        }
      });
    }

    return warnings;
  }

  #scanNode(node, warnings, codeSet, idSet) {
    if (!node || typeof node !== "object") {
      return;
    }

    const label = `${node.label || ""}`.trim();
    const code = `${node.code || ""}`.trim();
    const id = `${node.id || ""}`.trim();
    const labelForWarning =
      label || code || id || i18n("orbat_admin.validation.unnamed_node");

    if (!label) {
      warnings.push(
        i18n("orbat_admin.validation.missing_label", {
          code: code || id || labelForWarning,
        })
      );
    }

    if (code) {
      if (codeSet.has(code)) {
        warnings.push(
          i18n("orbat_admin.validation.duplicate_code", { code })
        );
      }
      codeSet.add(code);
    }

    if (id) {
      if (idSet.has(id)) {
        warnings.push(i18n("orbat_admin.validation.duplicate_id", { id }));
      }
      idSet.add(id);
    }

    const select = node.select || {};
    if (select && typeof select === "object") {
      const entries = []
        .concat(select.any || [])
        .concat(select.all || []);
      const hasEmpty = entries.some((value) => !`${value}`.trim());
      if (hasEmpty) {
        warnings.push(
          i18n("orbat_admin.validation.empty_select", {
            label: labelForWarning,
          })
        );
      }

      const sortValue = `${select.sort || ""}`.trim().toLowerCase();
      if (sortValue && !["role", "rank"].includes(sortValue)) {
        warnings.push(
          i18n("orbat_admin.validation.sort_unknown", {
            label: labelForWarning,
            value: sortValue,
          })
        );
      }
    }

    const children = Array.isArray(node.children) ? node.children : [];
    children.forEach((child) =>
      this.#scanNode(child, warnings, codeSet, idSet)
    );
  }

  #findDuplicates(list) {
    const seen = new Set();
    const duplicates = new Set();

    list
      .map((value) => `${value}`.trim())
      .filter(Boolean)
      .forEach((value) => {
        if (seen.has(value)) {
          duplicates.add(value);
        } else {
          seen.add(value);
        }
      });

    return Array.from(duplicates);
  }
}

````

### assets/javascripts/discourse/discourse-orbat-admin-route-map.js

````js
export default {
  resource: "admin.adminPlugins",
  path: "/plugins",
  map() {
    this.route("orbat");
  },
};

````

### assets/javascripts/discourse/discourse-orbat-route-map.js

````js
export default function () {
  this.route("orbat");
}

````

### assets/javascripts/discourse/initializers/orbat-fullwidth.js

````js
import { withPluginApi } from "discourse/lib/plugin-api";
import DiscourseURL from "discourse/lib/url";

const ORBAT_PATH_PREFIX = "/orbat";
let hasClickHandler = false;

export default {
  name: "orbat-fullwidth",

  initialize() {
    withPluginApi("1.8.0", (api) => {
      const currentUser = api.getCurrentUser?.();
      const siteSettings = api.siteSettings;

      const isTruthy = (value) => {
        if (value === true) {
          return true;
        }

        if (typeof value === "string") {
          const normalized = value.toLowerCase();
          return normalized === "true" || normalized === "t" || normalized === "1";
        }

        return false;
      };

      const enabledSetting = siteSettings?.orbat_enabled;
      const adminOnlySetting = siteSettings?.orbat_admin_only;

      const isEnabled =
        enabledSetting === undefined ? true : isTruthy(enabledSetting);
      const adminOnly =
        adminOnlySetting === undefined ? false : isTruthy(adminOnlySetting);

      if (!isEnabled) {
        return;
      }

      if (adminOnly && !currentUser?.admin) {
        return;
      }

      const isOrbatPath = (path = "") =>
        path === ORBAT_PATH_PREFIX || path.startsWith(`${ORBAT_PATH_PREFIX}/`);

      const toggleLayout = () => {
        const path = window.location?.pathname || "";
        const isOrbat = isOrbatPath(path);
        document.body.classList.toggle("orbat-fullwidth", isOrbat);
      };

      api.onPageChange(toggleLayout);
      toggleLayout();

      if (!hasClickHandler) {
        const interceptOrbatLinks = (event) => {
          if (
            event.defaultPrevented ||
            event.button !== 0 ||
            event.metaKey ||
            event.ctrlKey ||
            event.shiftKey ||
            event.altKey
          ) {
            return;
          }

          const link = event.target.closest?.("a");
          if (!link || !link.getAttribute) {
            return;
          }

          const targetAttr = link.getAttribute("target");
          if (targetAttr && targetAttr !== "_self") {
            return;
          }

          const href = link.getAttribute("href");
          if (!href) {
            return;
          }

          let url;
          try {
            url = new URL(href, window.location.origin);
          } catch {
            return;
          }

          if (url.origin !== window.location.origin) {
            return;
          }

          if (!isOrbatPath(url.pathname)) {
            return;
          }

          event.preventDefault();
          const internalPath = `${url.pathname}${url.search}${url.hash}`;
          DiscourseURL.routeTo(internalPath);
        };

        document.addEventListener("click", interceptOrbatLinks);
        hasClickHandler = true;
      }
    });
  },
};

````

### assets/javascripts/discourse/initializers/orbat-theme.js

````js
import { withPluginApi } from "discourse/lib/plugin-api";

const DARK_CLASS = "orbat-color-scheme-dark";

function resolveSchemeClass() {
  if (typeof document === "undefined") {
    return;
  }

  const root = document.documentElement;
  const computed = window.getComputedStyle?.(root);
  const scheme = computed?.getPropertyValue("--scheme-type")?.trim();

  let isDark;
  if (scheme === "dark") {
    isDark = true;
  } else if (scheme === "light") {
    isDark = false;
  } else {
    isDark = window.matchMedia?.("(prefers-color-scheme: dark)")?.matches;
  }

  root.classList.toggle(DARK_CLASS, !!isDark);
}

export default {
  name: "orbat-theme",

  initialize() {
    withPluginApi("1.8.0", (api) => {
      const update = () => {
        if (typeof window === "undefined") {
          resolveSchemeClass();
          return;
        }

        const raf = window.requestAnimationFrame?.bind(window);
        if (raf) {
          raf(resolveSchemeClass);
        } else {
          resolveSchemeClass();
        }
      };

      update();

      api.onAppEvent?.("interface-color:changed", update);

      if (typeof window !== "undefined" && window.matchMedia) {
        const media = window.matchMedia("(prefers-color-scheme: dark)");
        const handler = () => update();

        if (media.addEventListener) {
          media.addEventListener("change", handler);
        } else if (media.addListener) {
          media.addListener(handler);
        }
      }
    });
  },
};

````

### assets/javascripts/discourse/routes/admin-plugins/orbat.js

````js
import { ajax } from "discourse/lib/ajax";
import DiscourseRoute from "discourse/routes/discourse";

/**
 * @class AdminPluginsOrbatRoute
 */
export default class AdminPluginsOrbatRoute extends DiscourseRoute {
  async model() {
    if (!this.currentUser?.staff) {
      return { disallow: true };
    }

    return ajax("/admin/plugins/orbat/config.json");
  }

  setupController(controller, model) {
    controller.setup(model);
  }
}

````

### assets/javascripts/discourse/routes/orbat.js

````js
import Route from "@ember/routing/route";
import { ajax } from "discourse/lib/ajax";

/**
 * @class OrbatRoute
 */
export default class OrbatRoute extends Route {
  async model() {
    try {
      return await ajax("/orbat.json");
    } catch (error) {
      const serverError = error?.jqXHR?.responseJSON?.error;
      return {
        title: null,
        subtitle: null,
        display: {},
        nodes: [],
        errors: [serverError || error.message],
      };
    }
  }

  activate() {
    super.activate(...arguments);
    document.body.classList.add("orbat-view");
  }

  deactivate() {
    super.deactivate(...arguments);
    document.body.classList.remove("orbat-view");
  }
}

````

### assets/javascripts/discourse/services/orbat-uniform-preview-cache.js

````js
import Service from "@ember/service";
import { tracked } from "@glimmer/tracking";

export default class OrbatUniformPreviewCacheService extends Service {
  @tracked revision = 0;

  _stateByKey = new Map();
  _inflightByKey = new Map();

  getState(key) {
    if (!key) {
      return null;
    }

    return this._stateByKey.get(key) || null;
  }

  setState(key, state) {
    if (!key) {
      return;
    }

    const previous = this._stateByKey.get(key);
    this.#revokeObjectUrlIfNeeded(previous?.url, state?.url);

    this._stateByKey.set(key, state);
    this.revision += 1;
  }

  getInflight(key) {
    if (!key) {
      return null;
    }

    return this._inflightByKey.get(key) || null;
  }

  setInflight(key, promise) {
    if (!key || !promise) {
      return;
    }

    this._inflightByKey.set(key, promise);
  }

  clearInflight(key, promise = null) {
    if (!key) {
      return;
    }

    if (!this._inflightByKey.has(key)) {
      return;
    }

    if (promise && this._inflightByKey.get(key) !== promise) {
      return;
    }

    this._inflightByKey.delete(key);
  }

  willDestroy() {
    super.willDestroy(...arguments);

    this._stateByKey.forEach((state) => {
      this.#revokeObjectUrlIfNeeded(state?.url);
    });
    this._stateByKey.clear();
    this._inflightByKey.clear();
  }

  #revokeObjectUrlIfNeeded(currentUrl, nextUrl = null) {
    if (!currentUrl || currentUrl === nextUrl || !currentUrl.startsWith("blob:")) {
      return;
    }

    try {
      URL.revokeObjectURL(currentUrl);
    } catch {
      // noop
    }
  }
}

````

### assets/javascripts/discourse/templates/admin-plugins/orbat.gjs

````js
import Form from "discourse/components/form";
import DButton from "discourse/ui-kit/d-button";
import DConditionalLoadingSpinner from "discourse/ui-kit/d-conditional-loading-spinner";
import { i18n } from "discourse-i18n";
import OrbatTree from "../../components/orbat-tree";

export default <template>
  {{#if @controller.disallow}}
    <div class="orbat-empty">
      {{i18n "admin.site_settings.only_admins"}}
    </div>
  {{else}}
    <div class="orbat-admin">
      <header class="orbat-banner">
        <div class="orbat-banner__text">
          <h1 class="orbat-banner__title">
            {{i18n "orbat_admin.title"}}
          </h1>
          <p class="orbat-banner__subtitle">
            {{i18n "orbat_admin.description"}}
          </p>
        </div>
      </header>

      <div class="orbat-admin__settings">
        <label class="orbat-setting">
          <span class="orbat-setting__label">
            {{i18n "orbat_admin.settings.enabled"}}
          </span>
          <input
            type="checkbox"
            checked={{@controller.orbatEnabled}}
            disabled={{@controller.updatingEnabled}}
            {{on "change" @controller.updateOrbatEnabled}}
          />
        </label>
        <label class="orbat-setting">
          <span class="orbat-setting__label">
            {{i18n "orbat_admin.settings.admin_only"}}
          </span>
          <input
            type="checkbox"
            checked={{@controller.orbatAdminOnly}}
            disabled={{@controller.adminOnlyDisabled}}
            {{on "change" @controller.updateOrbatAdminOnly}}
          />
        </label>
        <label class="orbat-setting">
          <span class="orbat-setting__label">
            {{i18n "orbat_admin.settings.uniform_hover_preview_enabled"}}
          </span>
          <input
            type="checkbox"
            checked={{@controller.orbatUniformHoverPreviewEnabled}}
            disabled={{@controller.uniformHoverPreviewDisabled}}
            {{on "change" @controller.updateOrbatUniformHoverPreviewEnabled}}
          />
        </label>
        <div class="orbat-setting orbat-setting--field">
          <div class="orbat-setting__label">
            {{i18n "orbat_admin.settings.exclusive_groups_label"}}
          </div>
          <div class="orbat-setting__field">
            <input
              type="text"
              value={{@controller.orbatExclusiveGroups}}
              placeholder={{i18n "orbat_admin.settings.exclusive_groups_placeholder"}}
              disabled={{@controller.updatingExclusiveGroups}}
              {{on "input" @controller.updateExclusiveGroupsInput}}
            />
            <DButton
              @label="orbat_admin.settings.exclusive_groups_save"
              @action={{@controller.saveExclusiveGroups}}
              @disabled={{@controller.exclusiveGroupsSaveDisabled}}
              class="btn-default btn-small"
            />
          </div>
          <div class="orbat-setting__help">
            {{i18n "orbat_admin.settings.exclusive_groups_help"}}
          </div>
        </div>
        <div class="orbat-setting orbat-setting--field">
          <div class="orbat-setting__label">
            {{i18n "orbat_admin.settings.exclusive_groups_passthrough_label"}}
          </div>
          <div class="orbat-setting__field">
            <input
              type="text"
              value={{@controller.orbatExclusiveGroupsPassthrough}}
              placeholder={{i18n "orbat_admin.settings.exclusive_groups_passthrough_placeholder"}}
              disabled={{@controller.updatingExclusiveGroupsPassthrough}}
              {{on "input" @controller.updateExclusiveGroupsPassthroughInput}}
            />
            <DButton
              @label="orbat_admin.settings.exclusive_groups_passthrough_save"
              @action={{@controller.saveExclusiveGroupsPassthrough}}
              @disabled={{@controller.exclusiveGroupsPassthroughSaveDisabled}}
              class="btn-default btn-small"
            />
          </div>
          <div class="orbat-setting__help">
            {{i18n "orbat_admin.settings.exclusive_groups_passthrough_help"}}
          </div>
        </div>
      </div>

      <div class="orbat-admin__layout">
        <section class="orbat-admin__editor">
          {{#if @controller.isLoaded}}
            <Form
              @data={{@controller.data}}
              @onSubmit={{@controller.save}}
              @onRegisterApi={{@controller.registerFormApi}}
              @validate={{@controller.validateDraft}}
              as |form|
            >
              <form.Container
                @title={{i18n "orbat_admin.editor.heading"}}
                @subtitle={{i18n "orbat_admin.editor.instructions"}}
              >
                <details class="orbat-admin__guide">
                  <summary>{{i18n "orbat_admin.editor.guide_summary"}}</summary>
                  <div class="orbat-admin__guide-body">
                    <p>
                      Build the ORBAT by combining top-level metadata with a
                      <code>nodes</code> array. Each node can resolve members from
                      Discourse groups and nest children to create the tree. The
                      only required pieces are <code>nodes</code> and a
                      <code>label</code> for each node.
                    </p>

                    <h4>Top-level keys</h4>
                    <ul class="orbat-admin__guide-list">
                      <li>
                        <code>title</code> and <code>subtitle</code> drive the
                        masthead text.
                      </li>
                      <li>
                        <code>display</code> controls global behaviour (spacing,
                        columns, empty placeholders, etc.).
                      </li>
                      <li>
                        <code>rankPriority</code> defines how ranks are ordered
                        within each role bucket.
                      </li>
                      <li>
                        <code>nodes</code> is an array of unit definitions; the
                        order you provide is preserved on the root level unless you
                        group them via <code>display.rootSections</code>.
                      </li>
                      <li>
                        <code>banner</code> is reserved for custom themes and is
                        not rendered by the default ORBAT page.
                      </li>
                    </ul>

                    <h4>Display options</h4>
                    <dl class="orbat-admin__guide-dl">
                      <dt><code>showEmpty</code></dt>
                      <dd>
                        Keep empty units in the tree. When false, empty nodes are
                        pruned unless <code>alwaysShow</code> is true on the node.
                      </dd>
                      <dt><code>emptyLabel</code></dt>
                      <dd>
                        Fallback placeholder text when a node has no members.
                      </dd>
                      <dt><code>showAvatars</code></dt>
                      <dd>
                        Show user avatars next to names.
                      </dd>
                      <dt><code>maxPerColumn</code></dt>
                      <dd>
                        Maximum users per column before wrapping.
                      </dd>
                      <dt><code>rootLayout</code></dt>
                      <dd>
                        <code>"row"</code> (default) or <code>"column"</code>; sets
                        how top-level nodes are laid out.
                      </dd>
                      <dt><code>rootSections</code></dt>
                      <dd>
                        Optional array to add headings and custom layouts for code
                        prefixes. Each entry supports:
                        <code>prefixes</code> (or <code>prefix</code>/<code>codes</code>),
                        <code>title</code>, <code>subtitle</code>,
                        <code>description</code>, <code>layout</code> (with
                        <code>type</code>, <code>columns</code>, <code>gap</code>),
                        <code>showEmpty</code>, and <code>emptyLabel</code>.
                      </dd>
                      <dt><code>tintExcludeSvgs</code></dt>
                      <dd>
                        Array of SVG filenames to skip tinting. Defaults to
                        <code>["16th_air_assault.svg"]</code>. Set to
                        <code>[]</code> to allow tinting every SVG.
                      </dd>
                    </dl>
                    <p>
                      Note: <code>display.gap</code>, <code>display.rootColumns</code>,
                      and <code>display.hideGroupLinks</code> are not used by the
                      default ORBAT UI, but are kept for custom themes.
                    </p>

                    <h4>Node structure</h4>
                    <p>
                      Each node should have a unique <code>code</code>;
                      <code>id</code> is recommended. If omitted, they are derived
                      from <code>label</code>. Dots inside the code (for example
                      <code>"1.2.3"</code>) help establish parent/child
                      relationships. Common properties include:
                    </p>
                    <ul class="orbat-admin__guide-list">
                      <li><code>label</code>: visible title for the unit (required).</li>
                      <li><code>description</code>: optional body text.</li>
                      <li>
                        <code>theme</code>: optional styling token (e.g.
                        <code>"company"</code>, <code>"platoon"</code>).
                      </li>
                      <li>
                        <code>badge</code> and <code>icon</code>: image paths or
                        URLs. Relative paths resolve to this plugin's
                        <code>public/images</code> directory.
                      </li>
                      <li>
                        <code>badgeTint</code>/<code>iconTint</code> (true/false)
                        apply the theme palette to SVG assets; set to
                        <code>false</code> to keep original SVG colors.
                        <code>badgeFilter</code>/<code>iconFilter</code> control
                        whether PNG filters/opacity are applied.
                      </li>
                      <li>
                        <code>badgeWidth</code>, <code>labelFontSize</code>,
                        <code>marginLeft</code>, and <code>marginRight</code>:
                        numeric pixel values (negative values reduce spacing).
                      </li>
                      <li>
                        <code>select</code>: resolves users. Use
                        <code>any</code>, <code>all</code>, <code>not</code>,
                        <code>limit</code>, <code>includeHidden</code>,
                        <code>placeholder</code>, and optional
                        <code>sort</code> (<code>role</code> or
                        <code>rank</code>). Group names must match Discourse group
                        names.
                      </li>
                      <li>
                        <code>children</code>: array of nested nodes using the same
                        structure.
                      </li>
                      <li>
                        <code>alwaysShow</code> or <code>hideNode</code> to force
                        visibility or suppress the card while leaving connectors.
                      </li>
                    </ul>
                    <p>
                      By default, members are listed by role first
                      (<code>Coy_IC</code>, then <code>Coy_2IC</code>, then other
                      <code>*_IC</code>, then other <code>*_2IC</code>, then
                      regular members), then by <code>rankPriority</code>, then by
                      join date (manual 16AA Join Date if set, otherwise forum join
                      date), then alphabetically by username. Set
                      <code>select.sort</code> to <code>rank</code> on a node to
                      skip role/position ordering for that node.
                    </p>
                    <p>
                      <code>layout</code> on nodes is accepted and preserved in the
                      JSON output, but the default ORBAT UI does not currently use
                      it.
                    </p>

                    <h4>Example template</h4>
                    <pre class="orbat-admin__guide-code"><code class="lang-json">{
  "title": "ORBAT",
  "subtitle": "Example Unit",
  "banner": {
    "logo": "images/common/16th_air_assault.svg",
    "title": "Banner Title",
    "subtitle": "Banner Subtitle",
    "background": "#0b1220",
    "accent": "#f59e0b"
  },
  "display": {
    "showEmpty": true,
    "emptyLabel": "-",
    "showAvatars": false,
    "maxPerColumn": 8,
    "rootLayout": "row",
    "rootColumns": 3,
    "gap": "md",
    "hideGroupLinks": true,
    "rootSections": [
      {
        "prefixes": ["1"],
        "title": "Line Units",
        "subtitle": "Main force",
        "description": "Primary combat elements.",
        "layout": {
          "type": "row",
          "columns": 2,
          "gap": "sm"
        },
        "showEmpty": true,
        "emptyLabel": "TBD"
      },
      {
        "codes": ["2"],
        "title": "Support",
        "subtitle": "Enablers",
        "description": "Specialist detachments.",
        "layout": {
          "type": "column",
          "columns": 1,
          "gap": "lg"
        },
        "showEmpty": false,
        "emptyLabel": "-"
      }
    ]
  },
  "rankPriority": [
    "Major",
    "Captain",
    "Lieutenant",
    "Sergeant",
    "Corporal",
    "Private"
  ],
  "nodes": [
    {
      "id": "coy-hq",
      "code": "1",
      "label": "Company HQ",
      "description": "Command element.",
      "theme": "company",
      "badge": "ab_inf_coy.svg",
      "badgeWidth": 46,
      "icon": "hq.png",
      "labelFontSize": 9,
      "marginLeft": 6,
      "marginRight": 6,
      "select": {
        "any": ["Coy_IC", "Coy_2IC", "Coy"],
        "not": ["LeaveOfAbsence"],
        "limit": 5,
        "includeHidden": false,
        "placeholder": "Vacant"
      },
      "layout": {
        "type": "row",
        "columns": 2,
        "gap": "sm",
        "align": "center"
      },
      "alwaysShow": true,
      "children": [
        {
          "id": "platoon-1",
          "code": "1.1",
          "label": "1 Platoon HQ",
          "theme": "platoon",
          "badge": "ab_inf_pl.svg",
          "icon": "red_hq.png",
          "select": {
            "all": ["1_Platoon"]
          },
          "layout": {
            "type": "column",
            "align": "center"
          },
          "children": [
            {
              "id": "section-a",
              "code": "1.1.1",
              "label": "1/1 Section",
              "theme": "section",
              "badge": "ab_inf_sec.svg",
              "icon": "red_1.png",
              "select": {
                "any": ["1-1_Section_IC", "1-1_Section_2IC", "1-1_Section"],
                "includeHidden": true
              },
              "layout": {
                "type": "column",
                "align": "center"
              },
              "alwaysShow": true
            }
          ]
        }
      ]
    },
    {
      "id": "attachments",
      "code": "2",
      "label": "Attachments",
      "theme": "support",
      "badge": "atts_coy.svg",
      "hideNode": true,
      "select": {
        "any": ["Attachments"]
      },
      "layout": {
        "type": "column",
        "align": "center"
      },
      "children": [
        {
          "id": "joint-helicopter-command",
          "code": "2.1",
          "label": "Joint Helicopter Command",
          "theme": "section",
          "badge": "rot_wing_coy.svg",
          "icon": "JHC.png",
          "select": {
            "any": ["JHC_IC", "JHC_2IC", "JHC"]
          },
          "layout": {
            "type": "column",
            "align": "center"
          },
          "alwaysShow": true
        }
      ]
    }
  ]
}</code></pre>

                    <p>
                      Use the preview action after edits to validate JSON syntax
                      and ensure every referenced group exists or is visible to the
                      resolver.
                    </p>
                  </div>
                </details>

                <form.Field
                  @name="configuration"
                  @type="code"
                  @title={{i18n "orbat_admin.editor.heading"}}
                  @description={{i18n "orbat_admin.editor.help"}}
                  @format="full"
                  as |field|
                >
                  <field.Control @lang="javascript" @height={{420}} />
                </form.Field>

                {{#if @controller.allWarnings.length}}
                  <div class="alert alert-warning orbat-admin__validation">
                    <div class="orbat-admin__validation-title">
                      {{i18n "orbat_admin.validation.heading"}}
                    </div>
                    <div class="orbat-admin__validation-help">
                      {{i18n "orbat_admin.validation.help"}}
                    </div>
                    <ul class="orbat-admin__validation-list">
                      {{#each @controller.allWarnings as |warning|}}
                        <li>{{warning}}</li>
                      {{/each}}
                    </ul>
                  </div>
                {{/if}}
              </form.Container>

              <form.Actions>
                <form.Submit @label="orbat_admin.actions.save" />
                <form.Button
                  @label="orbat_admin.actions.preview_orbat"
                  @type="button"
                  class="btn-secondary"
                  @action={{@controller.generatePreview}}
                />
                <form.Button
                  @label="orbat_admin.actions.restore_default"
                  @type="button"
                  class="btn-danger"
                  @action={{@controller.restoreDefault}}
                />
              </form.Actions>
            </Form>

            {{#if @controller.notice}}
              <div class="alert alert-info">
                {{@controller.notice}}
              </div>
            {{/if}}
          {{else}}
            <DConditionalLoadingSpinner @condition={{true}} @size="medium" />
          {{/if}}
        </section>

        <section class="orbat-admin__preview">
          <h2 class="orbat-admin__preview-heading">
            {{i18n "orbat_admin.preview.heading"}}
          </h2>
          {{#if @controller.isLoaded}}
            {{#if (eq @controller.previewState "loading")}}
              <DConditionalLoadingSpinner @condition={{true}} @size="medium" />
            {{else if @controller.previewTree}}
              <OrbatTree @tree={{@controller.previewTree}} />
            {{else}}
              <p class="orbat-admin__indicator">
                {{i18n "orbat_admin.preview.unavailable"}}
              </p>
            {{/if}}
          {{else}}
            <DConditionalLoadingSpinner @condition={{true}} @size="medium" />
          {{/if}}
        </section>
      </div>
    </div>
  {{/if}}
</template>

````

### assets/javascripts/discourse/templates/orbat.gjs

````js
import OrbatTree from "../components/orbat-tree";

export default <template>
  <OrbatTree @tree={{@controller.model}} />
</template>

````

### assets/stylesheets/common/orbat.scss

````scss
/* Light theme palette */
$orbat-text-light: rgb(58, 58, 58) !default;
$orbat-muted-light: rgb(58, 58, 58) !default;
$orbat-accent-light: rgb(58, 58, 58) !default;
$orbat-connector-light: rgb(148, 148, 148) !default;
$orbat-card-bg-light: rgb(255, 255, 255) !default;
$orbat-card-border-light: rgb(58, 58, 58) !default;
$orbat-card-border-accent-light: rgb(58, 58, 58) !default;
$orbat-member-count-bg-light: rgba(255, 255, 255, 0.55) !default;
$orbat-member-count-border-light: rgb(58, 58, 58) !default;
$orbat-member-count-text-light: rgb(51, 51, 51) !default;
$orbat-loading-bg-light: rgba(255, 255, 255, 0.88) !default;
$orbat-user-hover-bg-light: rgba(0, 0, 0, 0.08) !default;
$orbat-badge-filter-light: grayscale(100) !default;
$orbat-icon-filter-light: brightness(100%) saturate(1%) invert(100%) sepia(100%) saturate(12%) hue-rotate(175deg) brightness(2%) contrast(8%) !default;
$orbat-badge-opacity-light: 0.1 !default;
$orbat-icon-opacity-light: 0.1 !default;
$orbat-badge-color-light: rgb(37, 37, 37) !default;
$orbat-icon-color-light: rgb(37, 37, 37) !default;
$orbat-masthead-color-light: rgb(37, 37, 37) !default;
$orbat-setting-bg-light: rgb(248, 250, 252) !default;
$orbat-setting-text-light: rgb(51, 65, 85) !default;
$orbat-setting-help-light: rgb(71, 85, 105) !default;
$orbat-guide-bg-light: rgb(248, 250, 252) !default;
$orbat-guide-border-light: rgb(226, 232, 240) !default;
$orbat-guide-text-light: rgb(51, 65, 85) !default;
$orbat-guide-heading-light: rgb(71, 85, 105) !default;
$orbat-guide-code-bg-light: rgb(241, 245, 249) !default;

/* Dark theme palette */
$orbat-text-dark: rgb(166, 166, 166) !default;
$orbat-muted-dark: rgb(166, 166, 166) !default;
$orbat-accent-dark: rgb(166, 166, 166) !default;
$orbat-connector-dark: rgb(122, 122, 122) !default;
$orbat-card-bg-dark: rgb(17, 17, 17) !default;
$orbat-card-border-dark: rgb(122, 122, 122) !default;
$orbat-card-border-accent-dark: rgb(126, 126, 132) !default;
$orbat-member-count-bg-dark: rgb(14, 14, 14) !default;
$orbat-member-count-border-dark: rgb(14, 14, 14) !default;
$orbat-member-count-text-dark: rgb(166, 166, 166) !default;
$orbat-loading-bg-dark: rgba(10, 16, 27, 0.92) !default;
$orbat-user-hover-bg-dark: rgba(255, 255, 255, 0.12) !default;
$orbat-badge-filter-dark: none !default;
$orbat-icon-filter-dark: none !default;
$orbat-badge-opacity-dark: 1 !default;
$orbat-icon-opacity-dark: 1 !default;
$orbat-badge-color-dark: rgb(255, 255, 255) !default;
$orbat-icon-color-dark: rgb(255, 255, 255) !default;
$orbat-masthead-color-dark: rgb(255, 255, 255) !default;
$orbat-setting-bg-dark: rgb(24, 24, 24) !default;
$orbat-setting-text-dark: rgb(226, 232, 240) !default;
$orbat-setting-help-dark: rgb(182, 182, 182) !default;
$orbat-guide-bg-dark: rgb(36, 36, 36) !default;
$orbat-guide-border-dark: rgb(80, 80, 80) !default;
$orbat-guide-text-dark: rgb(241, 241, 241) !default;
$orbat-guide-heading-dark: rgb(185, 185, 185) !default;
$orbat-guide-code-bg-dark: rgb(59, 59, 59) !default;

:root {
  --orbat-color-text: #{$orbat-text-light};
  --orbat-color-muted: #{$orbat-muted-light};
  --orbat-color-accent: #{$orbat-accent-light};
  --orbat-connector-color: #{$orbat-connector-light};
  --orbat-card-bg: #{$orbat-card-bg-light};
  --orbat-card-border: #{$orbat-card-border-light};
  --orbat-card-border-accent: #{$orbat-card-border-accent-light};
  --orbat-member-count-bg: #{$orbat-member-count-bg-light};
  --orbat-member-count-border: #{$orbat-member-count-border-light};
  --orbat-member-count-text: #{$orbat-member-count-text-light};
  --orbat-loading-bg: #{$orbat-loading-bg-light};
  --orbat-user-hover-bg: #{$orbat-user-hover-bg-light};
  --orbat-badge-filter: #{$orbat-badge-filter-light};
  --orbat-icon-filter: #{$orbat-icon-filter-light};
  --orbat-badge-opacity: #{$orbat-badge-opacity-light};
  --orbat-icon-opacity: #{$orbat-icon-opacity-light};
  --orbat-badge-color: #{$orbat-badge-color-light};
  --orbat-icon-color: #{$orbat-icon-color-light};
  --orbat-masthead-color: #{$orbat-masthead-color-light};
  --orbat-setting-bg: #{$orbat-setting-bg-light};
  --orbat-setting-text: #{$orbat-setting-text-light};
  --orbat-setting-help: #{$orbat-setting-help-light};
  --orbat-guide-bg: #{$orbat-guide-bg-light};
  --orbat-guide-border: #{$orbat-guide-border-light};
  --orbat-guide-text: #{$orbat-guide-text-light};
  --orbat-guide-heading: #{$orbat-guide-heading-light};
  --orbat-guide-code-bg: #{$orbat-guide-code-bg-light};
}

:root.orbat-color-scheme-dark {
  --orbat-color-text: #{$orbat-text-dark};
  --orbat-color-muted: #{$orbat-muted-dark};
  --orbat-color-accent: #{$orbat-accent-dark};
  --orbat-connector-color: #{$orbat-connector-dark};
  --orbat-card-bg: #{$orbat-card-bg-dark};
  --orbat-card-border: #{$orbat-card-border-dark};
  --orbat-card-border-accent: #{$orbat-card-border-accent-dark};
  --orbat-member-count-bg: #{$orbat-member-count-bg-dark};
  --orbat-member-count-border: #{$orbat-member-count-border-dark};
  --orbat-member-count-text: #{$orbat-member-count-text-dark};
  --orbat-loading-bg: #{$orbat-loading-bg-dark};
  --orbat-user-hover-bg: #{$orbat-user-hover-bg-dark};
  --orbat-badge-filter: #{$orbat-badge-filter-dark};
  --orbat-icon-filter: #{$orbat-icon-filter-dark};
  --orbat-badge-opacity: #{$orbat-badge-opacity-dark};
  --orbat-icon-opacity: #{$orbat-icon-opacity-dark};
  --orbat-badge-color: #{$orbat-badge-color-dark};
  --orbat-icon-color: #{$orbat-icon-color-dark};
  --orbat-masthead-color: #{$orbat-masthead-color-dark};
  --orbat-setting-bg: #{$orbat-setting-bg-dark};
  --orbat-setting-text: #{$orbat-setting-text-dark};
  --orbat-setting-help: #{$orbat-setting-help-dark};
  --orbat-guide-bg: #{$orbat-guide-bg-dark};
  --orbat-guide-border: #{$orbat-guide-border-dark};
  --orbat-guide-text: #{$orbat-guide-text-dark};
  --orbat-guide-heading: #{$orbat-guide-heading-dark};
  --orbat-guide-code-bg: #{$orbat-guide-code-bg-dark};
}

.orbat-page {
  --orbat-page-footer-space: 0px;
  --orbat-page-footer-space: max(
    0px,
    env(safe-area-inset-bottom, 0px)
  );
  --orbat-connector-width: 2px;
  --orbat-node-min-width: 112px;
  --orbat-node-gap: 20px;
  --orbat-connector-gap-default: 20px;
  min-height: calc(
    100vh - var(--header-offset, 0px) - var(--orbat-page-footer-space)
  );
  width: 100%;
  /* padding: 32px 32px 0; KEEP THIS DISABLED DO NOT TOUCH! */
  color: var(--orbat-color-text);
  font-family: "Roboto", var(--font-family), sans-serif;
  display: flex;
  flex-direction: column;
  gap: 28px;
  box-sizing: border-box;
  align-items: center;
  padding-bottom: var(--orbat-page-footer-space);
}

.orbat-page__toolbar {
  display: flex;
  align-items: center;
  justify-content: flex-start;
  align-self: flex-start;
  width: 100%;
}

.orbat-page__canvas {
  flex: 1 1 auto;
  width: 100%;
  min-height: 0;
  overflow-x: auto;
  align-self: stretch;
  position: relative;
  scrollbar-width: none;
  -ms-overflow-style: none;
}

.orbat-page__canvas::-webkit-scrollbar {
  height: 0;
}

.orbat-page__canvas-inner {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 28px;
  width: max-content;
  margin: 0 auto;
}

.orbat-page__member-count {
  position: absolute;
  right: 0;
  bottom: var(--orbat-tree-bottom-padding, 0);
  padding: 0 6px 6px;
  pointer-events: none;
  z-index: 1;
}

.orbat-page__member-count-text {
  padding: 4px 8px;
  border-radius: 999px;
  background: var(--orbat-member-count-bg);
  border: 1px solid var(--orbat-member-count-border);
  color: var(--orbat-member-count-text);
  font-size: 11px;
  font-weight: 600;
  letter-spacing: 0.2px;
  pointer-events: auto;
}

.orbat-page__sticky-scrollbar {
  position: sticky;
  bottom: 0;
  width: 100%;
  height: 14px;
  overflow-x: auto;
  overflow-y: hidden;
  z-index: 2;
}

.orbat-page__sticky-scrollbar-content {
  height: 1px;
}

.orbat-page__masthead {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  text-align: left;
}

.orbat-page__masthead-logo {
  width: 50px;
  height: 60px;
}

.orbat-page__masthead-logo-wrap {
  position: relative;
  display: inline-block;
  line-height: 0;
}

.orbat-page__masthead-logo--source {
  opacity: 0;
  display: block;
}

.orbat-page__masthead-logo--tint {
  position: absolute;
  inset: 0;
  background-color: var(--orbat-masthead-color);
  mask-image: var(--orbat-masthead-mask);
  -webkit-mask-image: var(--orbat-masthead-mask);
  mask-repeat: no-repeat;
  mask-position: center;
  mask-size: contain;
  -webkit-mask-repeat: no-repeat;
  -webkit-mask-position: center;
  -webkit-mask-size: contain;
  pointer-events: none;
}

.orbat-page__masthead-text {
  display: flex;
  flex-direction: column;
}

.orbat-page__title {
  margin: 0;
  font-size: 40px;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  text-align: center;
  line-height: 1.05;
}

.orbat-page__subtitle {
  margin: 0;
  font-size: 19px;
  color: var(--orbat-color-muted);
  text-align: center;
}

.orbat-alert {
  padding: 20px 24px;
  border-radius: 12px;
  background: var(--orbat-card-bg);
  border: 1px solid var(--orbat-card-border);
  color: var(--orbat-color-text);
}

.orbat-alert__title {
  margin: 0 0 12px 0;
  font-size: 17px;
  font-weight: 600;
}

.orbat-alert__list {
  margin: 0;
  padding-left: 20px;
}

.orbat-tree {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  width: max-content;
  margin: 16px auto 0 auto;
}

.orbat-tree__container {
  position: relative;
  min-height: 200px;
  --orbat-tree-bottom-padding: 32px;
  padding-bottom: var(--orbat-tree-bottom-padding);
}

.orbat-tree__container--loading {
  display: flex;
  align-items: center;
  justify-content: center;
}

.orbat-tree__container--loading .orbat-tree {
  visibility: hidden;
}

.orbat-tree__loader {
  position: absolute;
  inset: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--orbat-loading-bg);
  pointer-events: none;
}

.orbat-tree__sections {
  display: flex;
  flex-direction: column;
  gap: 20px;
  width: max-content;
  margin: 0 auto;
}

.orbat-tree__section {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
  width: 100%;
}

.orbat-tree__section-header {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 6px;
  text-align: center;
}

.orbat-tree__section-title {
  margin: 0;
  font-size: 24px;
  font-weight: 700;
  letter-spacing: 1px;
  text-transform: uppercase;
  color: var(--orbat-color-accent);
}

.orbat-tree__section-subtitle,
.orbat-tree__section-description {
  margin: 0;
  font-size: 16px;
  color: var(--orbat-color-muted);
}

.orbat-tree__section-empty {
  text-align: center;
}

.orbat-tree__list,
.orbat-branch__children {
  list-style: none;
  margin: 0;
  padding: 0;
}

.orbat-tree__list {
  display: flex;
  justify-content: center;
  gap: var(--orbat-node-gap);
  width: max-content;
  margin: 0 auto;
}

.orbat-tree__list > .orbat-branch__item {
  padding-top: 0;
}

.orbat-tree__list > .orbat-branch__item::before,
.orbat-tree__list > .orbat-branch__item::after {
  display: none;
}

.orbat-tree__list--row {
  flex-wrap: wrap;
}

.orbat-tree__list--column {
  flex-direction: column;
  align-items: center;
}

.orbat-branch__item {
  position: relative;
  padding: 20px 4px 0 4px;
  display: inline-flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
  z-index: 0;
  --orbat-connector-offset: calc(50% - var(--orbat-connector-width) / 2);
  --orbat-connector-left-span: calc(
    50% - var(--orbat-connector-width) / 2
  );
  --orbat-connector-right-span: calc(
    50% - var(--orbat-connector-width) / 2
  );
  --orbat-connector-vertical-left: calc(
    50% - var(--orbat-connector-width) / 2
  );
  --orbat-connector-left-gap: 0px;
  --orbat-connector-right-gap: 0px;
  --orbat-connector-gap: var(--orbat-connector-gap-default, 20px);
}

.orbat-branch__item:has(.orbat-node--uniform-preview-active),
.orbat-branch__node:has(.orbat-node--uniform-preview-active) {
  z-index: 45;
}

.orbat-branch__item::before,
.orbat-branch__item::after {
  content: "";
  position: absolute;
  top: 0;
  height: 20px;
  border-top: var(--orbat-connector-width) solid var(--orbat-connector-color);
  z-index: -1;
}

.orbat-branch__item::before {
  left: calc(-1 * var(--orbat-connector-left-gap, 0px));
  width: calc(
    var(--orbat-connector-left-span) + var(--orbat-connector-left-gap, 0px)
  );
}

.orbat-branch__item::after {
  left: var(
    --orbat-connector-offset,
    calc(50% - var(--orbat-connector-width) / 2)
  );
  width: calc(
    var(--orbat-connector-right-span) + var(--orbat-connector-right-gap, 0px)
  );
  border-left: var(--orbat-connector-width) solid var(--orbat-connector-color);
}

.orbat-branch__item:first-child::before,
.orbat-branch__item:last-child::after {
  border: 0 none;
}

.orbat-branch__item:last-child::before {
  border-right: var(--orbat-connector-width) solid var(--orbat-connector-color);
}

.orbat-branch__item:only-child::before,
.orbat-branch__item:only-child::after {
  /* width: 0; IMPORTANT - KEEP THIS DISABLED! */
  border-top: 0;
}
.orbat-branch__item:only-child::after {
  left: var(
    --orbat-connector-vertical-left,
    calc(50% - var(--orbat-connector-width) / 2)
  );
}

.orbat-branch__item--single-child {
  --orbat-connector-gap: 0px;
}


.orbat-branch__node {
  display: inline-flex;
  justify-content: center;
  position: relative;
  z-index: 0;
}

.orbat-branch__node::after {
  content: "";
  position: absolute;
  top: 100%;
  left: var(
    --orbat-connector-vertical-left,
    calc(50% - var(--orbat-connector-width) / 2)
  );
  width: var(--orbat-connector-width);
  height: var(--orbat-connector-gap);
  background: var(--orbat-connector-color);
  z-index: -1;
}

.orbat-tree__list > .orbat-branch__item .orbat-branch__node::after {
  display: none;
}

.orbat-branch__children {
  display: flex;
  justify-content: center;
  position: relative;
  padding-top: var(--orbat-connector-gap);
  z-index: 0;
}

.orbat-branch__children::before {
  content: "";
  position: absolute;
  top: 0;
  /* left: var(
    --orbat-connector-vertical-left,
    calc(50% - var(--orbat-connector-width) / 2)
  ); IMPORTANT - KEEP THIS DISABLED! */
  width: var(--orbat-connector-width);
  height: var(--orbat-connector-gap);
  background: var(--orbat-connector-color);
  z-index: -1;
}

.orbat-node {
  display: flex;
  flex-direction: column;
  align-items: center;
  /* gap: 10px; */
  width: 96px; // DO NOT ALTER THIS LINE!
  position: relative;
  z-index: 1;
  font-size: 9px;
}

.orbat-node--uniform-preview-active {
  z-index: 55;
}

.orbat-node__card {
  background: var(--orbat-card-bg);
  border: 1px solid var(--orbat-card-border);
  border-radius: 8px;
  box-shadow: 0 10px 24px rgb(15 23 42 / 5%);
  padding: 6px 4px;
  width: 100%;
  display: flex;
  flex-direction: column;
  gap: 10px;
  align-items: center;
  box-sizing: border-box;
  text-align: center;
  overflow: visible;
}

.orbat-node--theme-company .orbat-node__card,
.orbat-node--theme-platoon .orbat-node__card,
.orbat-node--theme-section .orbat-node__card,
.orbat-node--theme-support .orbat-node__card,
.orbat-node--theme-community .orbat-node__card {
  border-color: var(--orbat-card-border-accent);
}

.orbat-node__header {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 4px;
  margin: 5px auto 4px auto;
  width: max-content;
  max-width: 100%;
  text-align: center;
}

.orbat-node__title {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 4px;
  width: max-content;
  max-width: 100%;
  margin: 1px 0 1px 0;
}

.orbat-node__badge-wrap,
.orbat-node__icon-wrap {
  position: relative;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  line-height: 0;
}

.orbat-node__badge-wrap .orbat-node__badge--source,
.orbat-node__icon-wrap .orbat-node__icon--source {
  opacity: 0;
}

.orbat-node__badge--tint,
.orbat-node__icon--tint {
  position: absolute;
  inset: 0;
  mask-repeat: no-repeat;
  mask-position: center;
  mask-size: contain;
  -webkit-mask-repeat: no-repeat;
  -webkit-mask-position: center;
  -webkit-mask-size: contain;
  pointer-events: none;
}

.orbat-node__badge--tint {
  background-color: var(--orbat-badge-color);
  mask-image: var(--orbat-badge-mask);
  -webkit-mask-image: var(--orbat-badge-mask);
}

.orbat-node__icon--tint {
  background-color: var(--orbat-icon-color);
  mask-image: var(--orbat-icon-mask);
  -webkit-mask-image: var(--orbat-icon-mask);
}

.orbat-node__badge {
  margin-top: 2px;
  width: var(--orbat-node-badge-width, 40px);
  height: auto;
  display: block;
}

.orbat-node__icon {
  width: 12px;
  height: auto;
  object-fit: contain;
}

.orbat-node__badge--filtered {
  filter: var(--orbat-badge-filter);
  opacity: var(--orbat-badge-opacity);
}

.orbat-node__icon--filtered {
  filter: var(--orbat-icon-filter);
  opacity: var(--orbat-icon-opacity);
}

.orbat-node__label {
  margin: 0;
  font-size: 8px;
  font-weight: 600;
  letter-spacing: 0.15px;
  text-transform: uppercase;
  color: var(--orbat-color-text);
  text-align: center;
  line-height: 1.2;
  display: inline-flex;
  justify-content: center;
  align-items: center;
  min-width: 0;
  margin-top: 1px;
}

.orbat-node__label-text {
  display: inline-flex;
  align-items: center;
  text-align: left;
  line-height: 1.2;
  max-width: 96px;
}

.orbat-node__header--with-icon .orbat-node__label-text {
  max-width: 80px;
}

.orbat-node__description {
  margin: 0;
  color: var(--orbat-color-muted);
  font-size: 8px;
}

.orbat-node__users {
  display: flex;
  flex-wrap: wrap;
  gap: 9px;
  justify-content: center;
  margin-top: 1px;
}

.orbat-node__users-column {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
  flex-direction: column;
  gap: 1px;
  align-items: center;
}

.orbat-node__user {
  position: relative;
  display: flex;
  align-items: center;
  gap: 7px;
  font-size: 9px;
}

.orbat-node__user--uniform-preview-active {
  z-index: 65;
}

.orbat-node__avatar {
  flex-shrink: 0;
}

.orbat-node__user-link {
  position: relative;
  display: inline-flex;
  align-items: center;
  padding: 1px 4px;
  font-weight: 600;
  color: inherit;
  text-decoration: none;
  border-radius: 999px;
  transition: background-color 140ms ease, box-shadow 140ms ease;
}

.orbat-node__user-link:visited,
.orbat-node__user-link:hover,
.orbat-node__user-link:focus,
.orbat-node__user-link:focus-visible,
.orbat-node__user-link:active {
  color: inherit;
}

.orbat-node__user-link:hover,
.orbat-node__user-link:focus,
.orbat-node__user-link:focus-visible {
  background-color: var(--orbat-user-hover-bg);
  box-shadow: 0 0 0 1px var(--orbat-user-hover-bg);
}

.orbat-node__uniform-preview {
  --orbat-uniform-preview-border-color: rgba(255, 255, 255, 0.3);
  --orbat-uniform-preview-arrow-size: 6px;
  --orbat-uniform-preview-arrow-border-width: 1px;
  position: fixed;
  left: var(--orbat-uniform-preview-left, 0px);
  top: var(--orbat-uniform-preview-top, 0px);
  transform: none;
  width: min(260px, 60vw);
  padding: 8px;
  border-radius: 8px;
  border: 1px solid var(--orbat-uniform-preview-border-color);
  background: #000;
  box-shadow: 0 14px 26px rgba(0, 0, 0, 0.35);
  pointer-events: none;
  z-index: 80;
  display: flex;
  flex-direction: column;
  gap: 6px;
  text-align: left;
  color: #fff;
  opacity: 0;
  transition: opacity 140ms ease-out;
}

.orbat-node__uniform-preview--above {
  top: var(--orbat-uniform-preview-top, 0px);
}

.orbat-node__uniform-preview::before,
.orbat-node__uniform-preview::after {
  content: "";
  position: absolute;
  left: var(--orbat-uniform-preview-arrow-left, 50%);
  transform: translateX(-50%);
  width: 0;
  height: 0;
  border-style: solid;
  border-width: 0;
  border-color: transparent;
}

.orbat-node__uniform-preview::before {
  bottom: 100%;
  border-left-width: calc(
    var(--orbat-uniform-preview-arrow-size) + var(--orbat-uniform-preview-arrow-border-width)
  );
  border-right-width: calc(
    var(--orbat-uniform-preview-arrow-size) + var(--orbat-uniform-preview-arrow-border-width)
  );
  border-bottom-width: calc(
    var(--orbat-uniform-preview-arrow-size) + var(--orbat-uniform-preview-arrow-border-width)
  );
  border-bottom-color: var(--orbat-uniform-preview-border-color);
}

.orbat-node__uniform-preview::after {
  bottom: calc(100% - var(--orbat-uniform-preview-arrow-border-width));
  border-left-width: var(--orbat-uniform-preview-arrow-size);
  border-right-width: var(--orbat-uniform-preview-arrow-size);
  border-bottom-width: var(--orbat-uniform-preview-arrow-size);
  border-bottom-color: #000;
}

.orbat-node__uniform-preview--above::before,
.orbat-node__uniform-preview--above::after {
  top: 100%;
  bottom: auto;
}

.orbat-node__uniform-preview--above::before {
  border-left-width: calc(
    var(--orbat-uniform-preview-arrow-size) + var(--orbat-uniform-preview-arrow-border-width)
  );
  border-right-width: calc(
    var(--orbat-uniform-preview-arrow-size) + var(--orbat-uniform-preview-arrow-border-width)
  );
  border-top-width: calc(
    var(--orbat-uniform-preview-arrow-size) + var(--orbat-uniform-preview-arrow-border-width)
  );
  border-top-color: var(--orbat-uniform-preview-border-color);
  border-bottom: 0;
}

.orbat-node__uniform-preview--above::after {
  top: calc(100% - var(--orbat-uniform-preview-arrow-border-width));
  border-left-width: var(--orbat-uniform-preview-arrow-size);
  border-right-width: var(--orbat-uniform-preview-arrow-size);
  border-top-width: var(--orbat-uniform-preview-arrow-size);
  border-top-color: #000;
  border-bottom: 0;
}

.orbat-node__uniform-preview-title {
  font-size: 17px;
  font-weight: 700;
  line-height: 1.2;
  color: #fff;
  text-align: center;
}

.orbat-node__uniform-preview-loading {
  min-height: 220px;
  display: flex;
  flex-direction: column;
  align-self: stretch;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 4px;
}

.orbat-node__uniform-preview-spinner {
  width: 24px;
  height: 24px;
  border: 2px solid rgba(255, 255, 255, 0.35);
  border-top-color: #fff;
  border-radius: 50%;
  animation: orbat-uniform-preview-spin 700ms linear infinite;
}

.orbat-node__uniform-preview-loading-text {
  font-size: 9px;
  color: rgba(255, 255, 255, 0.78);
  text-align: center;
}

.orbat-node__uniform-preview-image {
  display: block;
  width: 100%;
  height: auto;
  border-radius: 4px;
  margin-top: 2px;
}

.orbat-node__uniform-preview-quals-title {
  font-size: 9px;
  font-weight: 700;
  line-height: 1.2;
  color: rgba(255, 255, 255, 0.86);
  text-transform: uppercase;
  letter-spacing: 0.06em;
  margin-top: 4px;
  text-align: center;
}

.orbat-node__uniform-preview-quals {
  --orbat-uniform-preview-qual-gap: 12px;
  --orbat-uniform-preview-qual-item-width: 44px;
  display: flex;
  flex-direction: column;
  align-items: center;
  row-gap: var(--orbat-uniform-preview-qual-gap);
}

.orbat-node__uniform-preview-quals-row {
  width: 100%;
  display: flex;
  justify-content: center;
  column-gap: var(--orbat-uniform-preview-qual-gap);
}

.orbat-node__uniform-preview-qual {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: flex-start;
  text-align: center;
  width: var(--orbat-uniform-preview-qual-item-width);
  min-height: 66px;
  gap: 2px;
  line-height: 1.15;
  color: #fff;
  border: 0;
  border-radius: 0;
  padding: 1px 0;
  box-sizing: border-box;
}

.orbat-node__uniform-preview-qual-image {
  width: var(--orbat-uniform-preview-qual-item-width);
  height: var(--orbat-uniform-preview-qual-item-width);
  object-fit: contain;
  display: block;
}

.orbat-node__uniform-preview-qual-name {
  width: var(--orbat-uniform-preview-qual-item-width);
  max-width: var(--orbat-uniform-preview-qual-item-width);
  display: block;
  font-size: 7px;
  line-height: 1.2;
  color: rgba(255, 255, 255, 0.9);
  white-space: normal;
  overflow-wrap: anywhere;
  word-break: break-word;
}

@keyframes orbat-uniform-preview-spin {
  to {
    transform: rotate(360deg);
  }
}

.orbat-node__placeholder {
  padding: 3px;
  color: var(--orbat-color-muted);
  font-size: 7px;
  text-align: center;
}

/* Hide Discourse sidebar chrome when viewing the public /orbat route */
body.has-sidebar-page.orbat-fullwidth #main-outlet-wrapper {
  grid-template-columns: 0 minmax(0, 1fr);
  gap: 0;
}

body.orbat-fullwidth aside.sidebar,
body.orbat-fullwidth .sidebar-wrapper,
body.orbat-fullwidth .topic-navigation {
  display: none !important;
}

body.orbat-fullwidth #main-outlet-wrapper,
body.orbat-fullwidth #main-outlet,
body.orbat-fullwidth #main-outlet .wrap,
body.orbat-fullwidth #main-outlet .container.posts,
body.orbat-fullwidth #main-outlet .topic-body {
  max-width: unset !important;
  width: 100% !important;
  padding: 0 !important;
}

body.orbat-view .powered-by-discourse {
  display: none !important;
}

.orbat-join-date__controls {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  align-items: center;
}

.orbat-join-date__help {
  margin-top: 4px;
  font-size: 0.875em;
  color: var(--orbat-setting-help);
}

.orbat-admin__settings {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  margin: 0 0 16px;
}

.orbat-setting {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 6px 10px;
  border-radius: 4px;
  background: var(--orbat-setting-bg);
  color: var(--orbat-setting-text);
  font-weight: 600;
}

.orbat-setting__label {
  line-height: 1.4;
}

.orbat-setting--field {
  align-items: stretch;
  flex-direction: column;
  gap: 6px;
  min-width: 260px;
  flex: 1 1 360px;
}

.orbat-setting__field {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  align-items: center;

  input {
    min-width: 220px;
    flex: 1 1 240px;
  }

  select {
    min-width: 220px;
    flex: 1 1 240px;
  }
}

.orbat-setting__help {
  font-size: 0.85em;
  color: var(--orbat-setting-help);
  font-weight: 500;
}

.orbat-admin__layout {
  display: flex;
  flex-direction: column;
  gap: 24px;
  width: 100%;
}

.orbat-admin__editor,
.orbat-admin__preview {
  min-width: 0;
}

.orbat-admin__editor .form-kit,
.orbat-admin__editor .form-kit__container,
.orbat-admin__editor .form-kit__container-content {
  width: 100%;
}

.orbat-admin__editor .form-kit__container-content {
  flex-direction: column;
  gap: 16px;
}

.orbat-admin__guide {
  width: 100%;
  margin: 0 0 16px;
  padding: 0;
  border: 1px solid var(--orbat-guide-border);
  border-radius: 8px;
  background: var(--orbat-guide-bg);
  color: var(--orbat-guide-text);

  summary {
    cursor: pointer;
    padding: 12px 16px;
    font-weight: 600;
    list-style: none;
    display: flex;
    align-items: center;
    gap: 8px;

    &::after {
      content: "▸";
      font-size: 14px;
      margin-left: auto;
      transition: transform 0.2s ease-in-out;
    }
  }

  summary::-webkit-details-marker {
    display: none;
  }

  &[open] summary {
    border-bottom: 1px solid var(--orbat-guide-border);

    &::after {
      content: "▾";
      transform: translateY(1px);
    }
  }
}

.orbat-admin__guide-body {
  padding: 16px;
  display: flex;
  flex-direction: column;
  gap: 16px;

  h4 {
    margin: 0;
    font-size: 16px;
    font-weight: 700;
    color: var(--orbat-guide-heading);
  }

  p {
    margin: 0;
    line-height: 1.6;
  }
}

.orbat-admin__guide-list {
  margin: 0;
  padding-left: 20px;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.orbat-admin__guide-dl {
  margin: 0;
  display: grid;
  grid-template-columns: minmax(140px, 1fr) minmax(0, 3fr);
  column-gap: 12px;
  row-gap: 8px;

  dt {
    font-weight: 600;
  }

  dd {
    margin: 0;
  }
}

.orbat-admin__guide-code {
  margin: 0;
  padding: 12px 16px;
  background: var(--orbat-guide-code-bg);
  border-radius: 6px;
  overflow-x: auto;
  font-family: var(--d-font-family--monospace);
  font-size: 12px;
  line-height: 1.5;
}

.orbat-admin__validation {
  margin: 0;
}

.orbat-admin__validation-title {
  font-weight: 600;
  margin-bottom: 4px;
}

.orbat-admin__validation-help {
  margin-bottom: 8px;
  color: var(--orbat-color-muted);
}

.orbat-admin__validation-list {
  margin: 0;
  padding-left: 20px;
  display: flex;
  flex-direction: column;
  gap: 6px;
}

````

### config/locales/client.en.yml

````yml
en:
  js:
    orbat:
      page:
        heading: "%{title}"
        subheading: "%{subtitle}"
        errors_title: "Configuration warnings"
        no_data: "The ORBAT configuration does not yet contain any visible units."
        back: "Go back"
        member_count: "Total Members: %{count}"
      node:
        placeholder: "-"
        empty: "-"
        uniform_preview_alt: "Uniform preview for %{username}"
        uniform_preview_loading: "Loading uniform preview..."
        additional_qualifications: "Additional Qualifications"
        qualifications: "Qualifications"
      banner:
        view_settings: "Adjust structure in the ORBAT plugin settings."
    orbat_admin:
      nav_title: "ORBAT"
      title: "Operational ORBAT"
      description: "Design the organisational structure presented on the public ORBAT page. Use the JSON editor to control hierarchy, styling, and membership rules."
      editor:
        heading: "Configuration"
        instructions: "Update the JSON structure to change units, hierarchy, and selection rules."
        help: "Use the preview to verify the layout before saving. Members are resolved based on group membership."
        guide_summary: "JSON reference & tips"
      preview:
        heading: "Live Preview"
        unavailable: "Preview will appear below after you generate it."
        loading: "Generating preview…"
      validation:
        heading: "Validation helpers"
        help: "These checks run in the editor and do not verify group existence."
        missing_nodes: "Top-level \"nodes\" array is missing or not a list."
        duplicate_code: "Duplicate node code: %{code}."
        duplicate_id: "Duplicate node id: %{id}."
        missing_label: "Node is missing a label (code: %{code})."
        empty_select: "Node \"%{label}\" has empty values in select.any/select.all."
        sort_unknown: "Node \"%{label}\" sets select.sort to \"%{value}\". Supported values are \"role\" and \"rank\"."
        empty_root_section: "rootSections entry is missing prefixes/codes."
        rank_priority_duplicates: "rankPriority contains duplicates: %{values}."
        unnamed_node: "Unnamed node"
      notices:
        saved: "ORBAT configuration saved."
        restored: "Default ORBAT configuration restored."
        preview_failed: "Unable to generate preview. Please check the configuration."
      actions:
        preview_orbat: "Preview ORBAT"
        save: "Save configuration"
        restore_default: "Restore default"
      settings:
        enabled: "Enable the ORBAT plugin"
        admin_only: "Restrict ORBAT visibility to admins"
        uniform_hover_preview_enabled: "Enable uniform PNG tooltip on member hover"
        exclusive_groups_label: "Exclusive groups"
        exclusive_groups_help: "Members of these groups are only shown in nodes that reference them. Separate group names with commas."
        exclusive_groups_placeholder: "Reserves, Force_Protection"
        exclusive_groups_save: "Save exclusive groups"
        exclusive_groups_passthrough_label: "Exclusive group passthrough"
        exclusive_groups_passthrough_help: "Exclusive-group members are still allowed in nodes targeting these groups. Separate group names with commas."
        exclusive_groups_passthrough_placeholder: "REME, RRO, Media, RLC, 3LSR, ITC"
        exclusive_groups_passthrough_save: "Save passthrough groups"
      user_join_date:
        label: "16AA Join Date"
        help: "Leave blank/remove if the user is not a member."
        save: "Save Date"
        remove: "Remove Date"
    static:
      orbat:
        title: "ORBAT"

````

### config/locales/server.en.yml

````yml
en:
  orbat:
    empty_placeholder: "Vacant"
    errors:
      invalid_json: "Configuration JSON is invalid: %{message}"
      missing_group: "Group \"%{group}\" is not recognised."
      hidden_group: "Group \"%{group}\" is hidden from the ORBAT output."
  orbat_admin:
    errors:
      missing_default: "Default ORBAT configuration is unavailable."
      invalid_join_date: "Join date must be a valid date (YYYY-MM-DD)."
  site_settings:
    orbat_enabled: "Enable the ORBAT plugin"
    orbat_admin_only: "Restrict the ORBAT page to admins"
    orbat_uniform_hover_preview_enabled: "Enable ORBAT uniform PNG preview on member hover (requires discourse-project-uniform public PNGs)"
    orbat_cache_ttl: "ORBAT cache TTL (seconds)"
    orbat_hide_hidden_groups: "Hide staff-only groups from ORBAT"
    orbat_exclusive_groups: "ORBAT exclusive groups"
    orbat_exclusive_groups_passthrough: "ORBAT exclusive-group passthrough groups"

````

### config/settings.yml

````yml
plugins:
  orbat_enabled:
    client: true
    default: true
  orbat_admin_only:
    client: true
    default: false
  orbat_uniform_hover_preview_enabled:
    client: true
    type: bool
    default: false
  orbat_cache_ttl:
    default: 60
    type: integer
  orbat_hide_hidden_groups:
    default: true
    type: bool
  orbat_exclusive_groups:
    client: true
    type: list
    default: "Reserves|Force_Protection"
  orbat_exclusive_groups_passthrough:
    client: true
    type: list
    default: "REME|RRO|Media|RLC|3LSR|ITC"
  orbat_json:
    type: text
    default: |
      {
        "title": "ORBAT",
        "subtitle": "16 Air Assault Brigade",
        "banner": null,
        "display": {
          "showEmpty": true,
          "hideGroupLinks": true,
          "showAvatars": false,
          "maxPerColumn": 12,
          "rootLayout": "row",
          "gap": "sm",
          "emptyLabel": "-",
          "rootSections": [
            {
              "prefixes": ["1"],
              "title": ""
            },
            {
              "prefixes": ["2"],
              "title": "Community Support Arms"
            }
          ]
        },
        "rankPriority": [
          "Major",
          "Squadron_Leader",
          "Captain",
          "Flight_Lieutenant",
          "Lieutenant",
          "Flying_Officer",
          "Second_Lieutenant",
          "Pilot_Officer",
          "Acting_Second_Lieutenant",
          "Warrant_Officer_Class_1",
          "Warrant_Officer_Class_2",
          "Colour_Sergeant",
          "Staff_Sergeant",
          "Flight_Sergeant_Aircrew",
          "Sergeant",
          "Sergeant_Aircrew",
          "Acting_Sergeant",
          "Corporal",
          "Bombardier",
          "Acting_Corporal",
          "Acting_Bombardier",
          "Lance_Corporal",
          "Lance_Bombardier",
          "Acting_Lance_Corporal",
          "Acting_Lance_Bombardier",
          "Private",
          "Gunner",
          "Recruit"
        ],
        "nodes": [
          {
            "id": "coy-hq",
            "code": "1",
            "label": "A Company HQ",
            "theme": "company",
            "badge": "ab_inf_coy.svg",
            "badgeWidth": "46",
            "icon": "hq.png",
            "labelFontSize": "9",
            "select": {
              "any": ["Coy_IC", "Coy_2IC", "CSM"]
            },
            "layout": {
              "type": "row",
              "align": "center"
            },
            "alwaysShow": true,
            "children": [
              {
                "id": "platoon-1-hq",
                "code": "1.1",
                "label": "1 Platoon HQ",
                "theme": "platoon",
                "badge": "ab_inf_pl.svg",
                "icon": "red_hq.png",
                "select": {
                  "any": ["1_Platoon_IC", "1_Platoon_2IC"]
                },
                "layout": {
                  "type": "column",
                  "align": "center"
                },
                "alwaysShow": true,
                "children": [
                  {
                    "id": "1-1-section",
                    "code": "1.1.1",
                    "label": "1/1 Section",
                    "theme": "section",
                    "badge": "ab_inf_sec.svg",
                    "icon": "red_1.png",
                    "select": {
                      "any": ["1-1_Section_IC", "1-1_Section_2IC", "1-1_Section"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  },
                  {
                    "id": "1-2-section",
                    "code": "1.1.2",
                    "label": "1/2 Section",
                    "theme": "section",
                    "badge": "ab_inf_sec.svg",
                    "icon": "red_2.png",
                    "select": {
                      "any": ["1-2_Section_IC", "1-2_Section_2IC", "1-2_Section"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  },
                  {
                    "id": "1-3-section",
                    "code": "1.1.3",
                    "label": "1/3 Section",
                    "theme": "section",
                    "badge": "ab_inf_sec.svg",
                    "icon": "red_3.png",
                    "select": {
                      "any": ["1-3_Section_IC", "1-3_Section_2IC", "1-3_Section"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  }
                ]
              },
              {
                "id": "platoon-4-hq",
                "code": "1.4",
                "label": "4 Platoon HQ",
                "theme": "platoon",
                "badge": "ab_inf_css_pl.svg",
                "icon": "black_hq.png",
                "select": {
                  "any": ["4_Platoon_IC", "4_Platoon_2IC"]
                },
                "layout": {
                  "type": "column",
                  "align": "center"
                },
                "alwaysShow": true,
                "children": [
                  {
                    "id": "fire-support-group",
                    "code": "1.4.1",
                    "label": "Fire Support Group",
                    "theme": "section",
                    "badge": "ab_inf_ms_sec.svg",
                    "icon": "black_1.png",
                    "select": {
                      "any": ["Fire_Support_Group_IC", "Fire_Support_Group_2IC", "Fire_Support_Group"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  },
                  {
                    "id": "force-protection",
                    "code": "1.4.2",
                    "label": "Force Protection",
                    "theme": "section",
                    "badge": "ab_inf_sec.svg",
                    "icon": "black_2.png",
                    "select": {
                      "any": ["Force_Protection_IC", "Force_Protection_2IC", "Force_Protection"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  },
                  {
                    "id": "13-air-assault-support-regiment",
                    "code": "1.4.3",
                    "label": "13 Air Assault Support Regiment",
                    "theme": "section",
                    "badge": "ab_inf_logi_eod_sec.svg",
                    "icon": "black_3.png",
                    "select": {
                      "any": ["13AASR_IC", "13AASR_2IC", "13AASR"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  },
                  {
                    "id": "16-close-support-medical-regiment",
                    "code": "1.4.4",
                    "label": "16 Close Support Medical Regiment",
                    "theme": "section",
                    "badge": "ab_inf_mdcl_sec.svg",
                    "icon": "black_4.png",
                    "select": {
                      "any": ["16CSMR_IC", "16CSMR_2IC", "16CSMR"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  },
                  {
                    "id": "reserves",
                    "code": "1.4.5",
                    "label": "Reserves",
                    "theme": "section",
                    "badge": "ab_inf_sup_sec.svg",
                    "icon": "",
                    "select": {
                      "any": ["Reserves"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  }
                ]
              },
              {
                "id": "attachments",
                "code": "1.5",
                "label": "Attachments",
                "theme": "platoon",
                "badge": "atts_coy.svg",
                "icon": "",
                "select": {
                  "any": ["Attachments_IC", "Attachments_2IC"]
                },
                "layout": {
                  "type": "column",
                  "align": "center"
                },
                "alwaysShow": true,
                "children": [
                  {
                    "id": "joint-helicopter-command",
                    "code": "1.5.1",
                    "label": "Joint Helicopter Command",
                    "theme": "section",
                    "badge": "rot_wing_coy.svg",
                    "icon": "JHC.png",
                    "select": {
                      "any": ["JHC_IC", "JHC_2IC", "JHC"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  },
                  {
                    "id": "7-royal-horse-artillery",
                    "code": "1.5.2",
                    "label": "7 Royal Horse Artillery",
                    "theme": "section",
                    "icon": "7RHA.png",
                    "hideNode": true,
                    "select": {
                      "any": [""]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true,
                    "children": [
                      {
                        "id": "battery",
                        "code": "1.5.2.1",
                        "label": "Battery",
                        "theme": "section",
                        "badge": "ab_art_batt.svg",
                        "icon": "",
                        "select": {
                          "any": ["7RHA_IC", "7RHA_2IC", "7RHA"]
                        },
                        "layout": {
                          "type": "column",
                          "align": "center"
                        },
                        "alwaysShow": true
                      },
                      {
                        "id": "fst",
                        "code": "1.5.2.2",
                        "label": "Fire Support Team",
                        "theme": "section",
                        "badge": "ab_fst.svg",
                        "icon": "",
                        "select": {
                          "any": ["FST_IC", "FST_2IC", "FST"]
                        },
                        "layout": {
                          "type": "column",
                          "align": "center"
                        },
                        "alwaysShow": true
                      }
                    ]
                  },
                  {
                    "id": "military-intelligence",
                    "code": "1.5.3",
                    "label": "Military Intelligence",
                    "theme": "section",
                    "badge": "mi_ft.svg",
                    "icon": "MI.png",
                    "select": {
                      "any": ["MI_IC", "MI_2IC", "MI"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  }
                ]
              }
            ]
          },
          {
            "id": "hq",
            "code": "2",
            "label": "HQ",
            "theme": "company",
            "labelFontSize": "9",
            "badge": "adm_pl.svg",
            "icon": "",
            "select": {
              "sort": "rank",
              "any": [
                "Coy_IC",
                "Coy_2IC",
                "CSM",
                "REME_IC",
                "RRO_IC",
                "RLC_IC",
                "3LSR_IC",
                "ITC_IC",
                "1_Platoon_IC",
                "4_Platoon_IC",
                "Attachments_IC"
              ]
            },
            "layout": {
              "type": "column",
              "align": "center"
            },
            "alwaysShow": true,
            "children": [
              {
                "id": "reme",
                "code": "2.1",
                "label": "REME",
                "theme": "section",
                "badge": "reme_sec.svg",
                "icon": "REME.png",
                "select": {
                  "any": ["REME_IC", "REME_2IC", "REME"]
                },
                "layout": {
                  "type": "column",
                  "align": "center"
                },
                "alwaysShow": true
              },
              {
                "id": "rro",
                "code": "2.2",
                "label": "RRO",
                "theme": "section",
                "badge": "rro_sec.svg",
                "select": {
                  "any": ["RRO_IC", "RRO_2IC", "RRO"]
                },
                "layout": {
                  "type": "column",
                  "align": "center"
                },
                "alwaysShow": true,
                "children": [
                  {
                    "id": "media",
                    "code": "2.2.1",
                    "label": "Media",
                    "theme": "section",
                    "badge": "media_sec.svg",
                    "select": {
                      "any": ["Media_IC", "Media_2IC", "Media"]
                    },
                    "layout": {
                      "type": "column",
                      "align": "center"
                    },
                    "alwaysShow": true
                  }
                ]
              },
              {
                "id": "rlc",
                "code": "2.3",
                "label": "RLC",
                "theme": "section",
                "badge": "rlc_sec.svg",
                "icon": "RLC.png",
                "select": {
                  "any": ["RLC_IC", "RLC_2IC", "RLC"]
                },
                "layout": {
                  "type": "column",
                  "align": "center"
                },
                "alwaysShow": true
              },
              {
                "id": "3lsr",
                "code": "2.4",
                "label": "3LSR",
                "theme": "section",
                "badge": "3lsr_sec.svg",
                "icon": "RLC.png",
                "select": {
                  "any": ["3LSR_IC", "3LSR_2IC", "3LSR"]
                },
                "layout": {
                  "type": "column",
                  "align": "center"
                },
                "alwaysShow": true
              },
              {
                "id": "itc",
                "code": "2.5",
                "label": "ITC",
                "theme": "section",
                "badge": "itc_sec.svg",
                "icon": "ITC.png",
                "select": {
                  "any": ["ITC_IC", "ITC_2IC", "ITC"]
                },
                "layout": {
                  "type": "column",
                  "align": "center"
                },
                "alwaysShow": true
              }
            ]
          }
        ]
      }

````

### lib/orbat/service.rb

````rb
# frozen_string_literal: true

require "set" # rubocop:disable Lint/RedundantRequireStatement
require "date" # rubocop:disable Lint/RedundantRequireStatement
require "digest" # rubocop:disable Lint/RedundantRequireStatement

class ::Orbat::Service
  CACHE_KEY = "orbat:tree"
  JOIN_DATE_FIELD = "orbat_join_date"
  ROLE_PRIORITY_COY_IC = 0
  ROLE_PRIORITY_COY_TWO_IC = 1
  ROLE_PRIORITY_IC = 2
  ROLE_PRIORITY_TWO_IC = 3
  ROLE_PRIORITY_REGULAR = 4
  SORT_MODE_ROLE = "role"
  SORT_MODE_RANK = "rank"

  DEFAULT_CONFIGURATION = <<~JSON.freeze
    {
      "title": "ORBAT",
      "subtitle": "16 Air Assault Brigade",
      "banner": null,
      "display": {
        "showEmpty": true,
        "hideGroupLinks": true,
        "showAvatars": false,
        "maxPerColumn": 12,
        "rootLayout": "row",
        "gap": "sm",
        "emptyLabel": "-",
        "rootSections": [
          {
            "prefixes": ["1"],
            "title": ""
          },
          {
            "prefixes": ["2"],
            "title": "Community Support Arms"
          }
        ]
      },
      "rankPriority": [
        "Major",
        "Squadron_Leader",
        "Captain",
        "Flight_Lieutenant",
        "Lieutenant",
        "Flying_Officer",
        "Second_Lieutenant",
        "Pilot_Officer",
        "Acting_Second_Lieutenant",
        "Warrant_Officer_Class_1",
        "Warrant_Officer_Class_2",
        "Colour_Sergeant",
        "Staff_Sergeant",
        "Flight_Sergeant_Aircrew",
        "Sergeant",
        "Sergeant_Aircrew",
        "Acting_Sergeant",
        "Corporal",
        "Bombardier",
        "Acting_Corporal",
        "Acting_Bombardier",
        "Lance_Corporal",
        "Lance_Bombardier",
        "Acting_Lance_Corporal",
        "Acting_Lance_Bombardier",
        "Private",
        "Gunner",
        "Recruit"
      ],
      "nodes": [
        {
          "id": "coy-hq",
          "code": "1",
          "label": "A Company HQ",
          "theme": "company",
          "badge": "ab_inf_coy.svg",
          "badgeWidth": "46",
          "icon": "hq.png",
          "labelFontSize": "9",
          "select": {
            "any": ["Coy_IC", "Coy_2IC", "CSM"]
          },
          "layout": {
            "type": "row",
            "align": "center"
          },
          "alwaysShow": true,
          "children": [
            {
              "id": "platoon-1-hq",
              "code": "1.1",
              "label": "1 Platoon HQ",
              "theme": "platoon",
              "badge": "ab_inf_pl.svg",
              "icon": "red_hq.png",
              "select": {
                "any": ["1_Platoon_IC", "1_Platoon_2IC"]
              },
              "layout": {
                "type": "column",
                "align": "center"
              },
              "alwaysShow": true,
              "children": [
                {
                  "id": "1-1-section",
                  "code": "1.1.1",
                  "label": "1/1 Section",
                  "theme": "section",
                  "badge": "ab_inf_sec.svg",
                  "icon": "red_1.png",
                  "select": {
                    "any": ["1-1_Section_IC", "1-1_Section_2IC", "1-1_Section"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                },
                {
                  "id": "1-2-section",
                  "code": "1.1.2",
                  "label": "1/2 Section",
                  "theme": "section",
                  "badge": "ab_inf_sec.svg",
                  "icon": "red_2.png",
                  "select": {
                    "any": ["1-2_Section_IC", "1-2_Section_2IC", "1-2_Section"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                },
                {
                  "id": "1-3-section",
                  "code": "1.1.3",
                  "label": "1/3 Section",
                  "theme": "section",
                  "badge": "ab_inf_sec.svg",
                  "icon": "red_3.png",
                  "select": {
                    "any": ["1-3_Section_IC", "1-3_Section_2IC", "1-3_Section"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                }
              ]
            },
            {
              "id": "platoon-4-hq",
              "code": "1.4",
              "label": "4 Platoon HQ",
              "theme": "platoon",
              "badge": "ab_inf_css_pl.svg",
              "icon": "black_hq.png",
              "select": {
                "any": ["4_Platoon_IC", "4_Platoon_2IC"]
              },
              "layout": {
                "type": "column",
                "align": "center"
              },
              "alwaysShow": true,
              "children": [
                {
                  "id": "fire-support-group",
                  "code": "1.4.1",
                  "label": "Fire Support Group",
                  "theme": "section",
                  "badge": "ab_inf_ms_sec.svg",
                  "icon": "black_1.png",
                  "select": {
                    "any": ["Fire_Support_Group_IC", "Fire_Support_Group_2IC", "Fire_Support_Group"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                },
                {
                  "id": "force-protection",
                  "code": "1.4.2",
                  "label": "Force Protection",
                  "theme": "section",
                  "badge": "ab_inf_sec.svg",
                  "icon": "black_2.png",
                  "select": {
                    "any": ["Force_Protection_IC", "Force_Protection_2IC", "Force_Protection"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                },
                {
                  "id": "13-air-assault-support-regiment",
                  "code": "1.4.3",
                  "label": "13 Air Assault Support Regiment",
                  "theme": "section",
                  "badge": "ab_inf_logi_eod_sec.svg",
                  "icon": "black_3.png",
                  "select": {
                    "any": ["13AASR_IC", "13AASR_2IC", "13AASR"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                },
                {
                  "id": "16-close-support-medical-regiment",
                  "code": "1.4.4",
                  "label": "16 Close Support Medical Regiment",
                  "theme": "section",
                  "badge": "ab_inf_mdcl_sec.svg",
                  "icon": "black_4.png",
                  "select": {
                    "any": ["16CSMR_IC", "16CSMR_2IC", "16CSMR"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                },
                {
                  "id": "reserves",
                  "code": "1.4.5",
                  "label": "Reserves",
                  "theme": "section",
                  "badge": "ab_inf_sup_sec.svg",
                  "icon": "",
                  "select": {
                    "any": ["Reserves"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                }
              ]
            },
            {
              "id": "attachments",
              "code": "1.5",
              "label": "Attachments",
              "theme": "platoon",
              "badge": "atts_coy.svg",
              "icon": "",
              "select": {
                "any": ["Attachments_IC", "Attachments_2IC"]
              },
              "layout": {
                "type": "column",
                "align": "center"
              },
              "alwaysShow": true,
              "children": [
                {
                  "id": "joint-helicopter-command",
                  "code": "1.5.1",
                  "label": "Joint Helicopter Command",
                  "theme": "section",
                  "badge": "rot_wing_coy.svg",
                  "icon": "JHC.png",
                  "select": {
                    "any": ["JHC_IC", "JHC_2IC", "JHC"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                },
                {
                  "id": "7-royal-horse-artillery",
                  "code": "1.5.2",
                  "label": "7 Royal Horse Artillery",
                  "theme": "section",
                  "icon": "7RHA.png",
                  "hideNode": true,
                  "select": {
                    "any": [""]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true,
                  "children": [
                    {
                      "id": "battery",
                      "code": "1.5.2.1",
                      "label": "Battery",
                      "theme": "section",
                      "badge": "ab_art_batt.svg",
                      "icon": "",
                      "select": {
                        "any": ["7RHA_IC", "7RHA_2IC", "7RHA"]
                      },
                      "layout": {
                        "type": "column",
                        "align": "center"
                      },
                      "alwaysShow": true
                    },
                    {
                      "id": "fst",
                      "code": "1.5.2.2",
                      "label": "Fire Support Team",
                      "theme": "section",
                      "badge": "ab_fst.svg",
                      "icon": "",
                      "select": {
                        "any": ["FST_IC", "FST_2IC", "FST"]
                      },
                      "layout": {
                        "type": "column",
                        "align": "center"
                      },
                      "alwaysShow": true
                    }
                  ]
                },
                {
                  "id": "military-intelligence",
                  "code": "1.5.3",
                  "label": "Military Intelligence",
                  "theme": "section",
                  "badge": "mi_ft.svg",
                  "icon": "MI.png",
                  "select": {
                    "any": ["MI_IC", "MI_2IC", "MI"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                }
              ]
            }
          ]
        },
        {
          "id": "hq",
          "code": "2",
          "label": "HQ",
          "theme": "company",
          "labelFontSize": "9",
          "badge": "adm_pl.svg",
          "icon": "",
          "select": {
            "sort": "rank",
            "any": [
              "Coy_IC",
              "Coy_2IC",
              "CSM",
              "REME_IC",
              "RRO_IC",
              "RLC_IC",
              "3LSR_IC",
              "ITC_IC",
              "1_Platoon_IC",
              "4_Platoon_IC",
              "Attachments_IC"
            ]
          },
          "layout": {
            "type": "column",
            "align": "center"
          },
          "alwaysShow": true,
          "children": [
            {
              "id": "reme",
              "code": "2.1",
              "label": "REME",
              "theme": "section",
              "badge": "reme_sec.svg",
              "icon": "REME.png",
              "select": {
                "any": ["REME_IC", "REME_2IC", "REME"]
              },
              "layout": {
                "type": "column",
                "align": "center"
              },
              "alwaysShow": true
            },
            {
              "id": "rro",
              "code": "2.2",
              "label": "RRO",
              "theme": "section",
              "badge": "rro_sec.svg",
              "select": {
                "any": ["RRO_IC", "RRO_2IC", "RRO"]
              },
              "layout": {
                "type": "column",
                "align": "center"
              },
              "alwaysShow": true,
              "children": [
                {
                  "id": "media",
                  "code": "2.2.1",
                  "label": "Media",
                  "theme": "section",
                  "badge": "media_sec.svg",
                  "select": {
                    "any": ["Media_IC", "Media_2IC", "Media"]
                  },
                  "layout": {
                    "type": "column",
                    "align": "center"
                  },
                  "alwaysShow": true
                }
              ]
            },
            {
              "id": "rlc",
              "code": "2.3",
              "label": "RLC",
              "theme": "section",
              "badge": "rlc_sec.svg",
              "icon": "RLC.png",
              "select": {
                "any": ["RLC_IC", "RLC_2IC", "RLC"]
              },
              "layout": {
                "type": "column",
                "align": "center"
              },
              "alwaysShow": true
            },
            {
              "id": "3lsr",
              "code": "2.4",
              "label": "3LSR",
              "theme": "section",
              "badge": "3lsr_sec.svg",
              "icon": "RLC.png",
              "select": {
                "any": ["3LSR_IC", "3LSR_2IC", "3LSR"]
              },
              "layout": {
                "type": "column",
                "align": "center"
              },
              "alwaysShow": true
            },
            {
              "id": "itc",
              "code": "2.5",
              "label": "ITC",
              "theme": "section",
              "badge": "itc_sec.svg",
              "icon": "ITC.png",
              "select": {
                "any": ["ITC_IC", "ITC_2IC", "ITC"]
              },
              "layout": {
                "type": "column",
                "align": "center"
              },
              "alwaysShow": true
            }
          ]
        }
      ]
    }
  JSON

  DEFAULT_RANK_PRIORITY = %w[
    Major
    Squadron_Leader
    Captain
    Flight_Lieutenant
    Lieutenant
    Flying_Officer
    Second_Lieutenant
    Pilot_Officer
    Acting_Second_Lieutenant
    Warrant_Officer_Class_1
    Warrant_Officer_Class_2
    Colour_Sergeant
    Staff_Sergeant
    Flight_Sergeant_Aircrew
    Sergeant
    Sergeant_Aircrew
    Acting_Sergeant
    Corporal
    Bombardier
    Acting_Corporal
    Acting_Bombardier
    Lance_Corporal
    Lance_Bombardier
    Acting_Lance_Corporal
    Acting_Lance_Bombardier
    Private
    Gunner
    Recruit
  ].map(&:freeze).freeze

  SETTING_DEFAULTS = {
    orbat_cache_ttl: 60,
    orbat_json: DEFAULT_CONFIGURATION,
    orbat_hide_hidden_groups: true,
    orbat_exclusive_groups: "Reserves|Force_Protection",
    orbat_exclusive_groups_passthrough: "REME|RRO|Media|RLC|3LSR|ITC"
  }.freeze

  DEFAULT_DISPLAY = {
    "showEmpty" => false,
    "hideGroupLinks" => false,
    "maxPerColumn" => 8,
    "rootLayout" => "row",
    "rootColumns" => nil,
    "gap" => "lg",
    "showAvatars" => false,
    "emptyLabel" => "-",
    "tintExcludeSvgs" => ["16th_air_assault.svg"]
  }.freeze

  class << self
    def cached_tree
      ttl = positive_ttl(setting(:orbat_cache_ttl))
      Discourse.cache.fetch(CACHE_KEY, expires_in: ttl.seconds) { build_from_setting }
    end

    def preview(raw_json)
      build(raw_json: raw_json, skip_cache: true)
    end

    def clear_cache
      Discourse.cache.delete(CACHE_KEY)
    end

    def build(raw_json: nil, skip_cache: false)
      config = parse_config(raw_json || setting(:orbat_json))
      context = build_context(config)

      nodes = build_nodes(config.fetch("nodes", []), context, parent_code: nil)
      nodes = prune_empty(nodes, context) unless context[:display]["showEmpty"]

      {
        "title" => config["title"],
        "subtitle" => config["subtitle"],
        "banner" => normalize_banner(config["banner"]),
        "display" => context[:display],
        "nodes" => nodes,
        "generatedAt" => Time.zone.now.to_i,
        "errors" => context[:errors].uniq
      }
    rescue JSON::ParserError => e
      error_payload(I18n.t("orbat.errors.invalid_json", message: e.message))
    rescue => e
      Rails.logger.error("[orbat] #{e.class}: #{e.message}\n#{e.backtrace.join("\n")}")
      error_payload(e.message)
    end

    private

    def build_from_setting
      build(skip_cache: false)
    end

    def error_payload(message)
      {
        "title" => nil,
        "subtitle" => nil,
        "banner" => nil,
        "display" => DEFAULT_DISPLAY.merge("emptyLabel" => default_empty_label),
        "nodes" => [],
        "generatedAt" => Time.zone.now.to_i,
        "errors" => Array(message)
      }
    end

    def parse_config(raw_json)
      json = raw_json.presence || "{}"
      JSON.parse(json)
    end

    def build_context(config)
      rank_priority_groups =
        if config.key?("rankPriority")
          Array(config["rankPriority"]).map(&:to_s)
        else
          Array(config["rankGroups"]).map(&:to_s)
        end

      rank_priority_groups = DEFAULT_RANK_PRIORITY if rank_priority_groups.blank?

      exclusive_groups = normalize_group_list(setting(:orbat_exclusive_groups))
      exclusive_group_set = exclusive_groups.to_set
      exclusive_group_passthrough = normalize_group_list(setting(:orbat_exclusive_groups_passthrough))

      group_names = collect_group_names(config.fetch("nodes", []))
      group_names.concat(rank_priority_groups)
      group_names.concat(exclusive_groups)
      group_names = group_names.compact.uniq

      groups =
        if group_names.empty?
          {}
        else
          Group.where(name: group_names).index_by(&:name)
        end

      member_records =
        if groups.present?
          GroupUser.where(group_id: groups.values.map(&:id)).includes(:user, :group)
        else
          []
        end
      uniform_cache_data = build_uniform_cache_data(member_records)

      members = Hash.new { |hash, key| hash[key] = [] }
      user_groups = Hash.new { |hash, key| hash[key] = [] }

      member_records.each do |record|
        name = record.group.name
        members[name] << record
        user_groups[record.user_id] << name
      end

      exclusive_user_ids = Set.new
      if exclusive_group_set.present?
        member_records.each do |record|
          if exclusive_group_set.include?(record.group.name)
            exclusive_user_ids << record.user_id
          end
        end
      end

      hidden_group_names = Set.new
      if setting(:orbat_hide_hidden_groups)
        groups.each_value do |group|
          hidden_group_names << group.name if group_hidden?(group)
        end
      end

      display =
        DEFAULT_DISPLAY.merge(config.fetch("display", {})).merge(
          "emptyLabel" => config.dig("display", "emptyLabel").presence || default_empty_label,
        )

      {
        uniform_cache_base_key: uniform_cache_data[:base_key],
        uniform_state_digests: uniform_cache_data[:state_digests],
        groups: groups,
        members: members,
        user_groups: user_groups,
        rank_priority: rank_priority_groups,
        rank_only_index: build_rank_only_index(rank_priority_groups),
        join_dates: build_join_date_index(member_records),
        display: display,
        hide_hidden_groups: setting(:orbat_hide_hidden_groups) ? true : false,
        exclusive_groups: exclusive_groups,
        exclusive_group_set: exclusive_group_set,
        exclusive_group_passthrough: exclusive_group_passthrough,
        exclusive_user_ids: exclusive_user_ids,
        hidden_group_names: hidden_group_names,
        errors: [],
        missing_groups: Set.new
      }
    end

    def build_uniform_cache_data(member_records)
      empty = { base_key: nil, state_digests: {} }
      return empty if member_records.blank?

      unless defined?(::DiscourseProjectUniform) &&
               defined?(::DiscourseProjectUniform::CacheKey) &&
               ::DiscourseProjectUniform.respond_to?(:public_uniforms_enabled?) &&
               ::DiscourseProjectUniform.public_uniforms_enabled?
        return empty
      end

      base_key = ::DiscourseProjectUniform::CacheKey.current.to_s
      return empty if base_key.blank?

      user_ids = member_records.map(&:user_id).compact.uniq
      return empty if user_ids.blank?

      group_pairs = GroupUser.where(user_id: user_ids).order(:user_id, :group_id).pluck(:user_id, :group_id)
      badge_pairs = UserBadge.where(user_id: user_ids).order(:user_id, :badge_id).distinct.pluck(:user_id, :badge_id)

      groups_by_user = Hash.new { |hash, key| hash[key] = [] }
      badges_by_user = Hash.new { |hash, key| hash[key] = [] }

      group_pairs.each do |user_id, group_id|
        groups_by_user[user_id] << group_id
      end

      badge_pairs.each do |user_id, badge_id|
        badges_by_user[user_id] << badge_id
      end

      state_digests = {}
      user_ids.each do |user_id|
        state_digests[user_id] =
          Digest::SHA1.hexdigest("#{groups_by_user[user_id].join(",")}|#{badges_by_user[user_id].join(",")}")
      end

      { base_key: base_key, state_digests: state_digests }
    rescue => e
      Rails.logger.warn("[orbat] uniform cache key build failed: #{e.class}: #{e.message}")
      empty
    end

    def build_rank_only_index(rank_priority_groups)
      index_map = {}

      rank_priority_groups.each_with_index do |name, index|
        index_map[name] = index
      end

      index_map
    end

    def build_join_date_index(member_records)
      users = member_records.map(&:user).compact.uniq
      return {} if users.empty?

      ids = users.map(&:id)
      raw_dates =
        UserCustomField
          .where(user_id: ids, name: JOIN_DATE_FIELD)
          .pluck(:user_id, :value)
          .to_h

      users.each_with_object({}) do |user, index|
        join_date = parse_join_date(raw_dates[user.id]) || user.created_at.to_date
        index[user.id] = join_date
      end
    end

    def collect_group_names(nodes)
      names = []
      nodes.each do |node|
        select = node["select"] || {}
        names.concat(normalize_group_list(select["any"]))
        names.concat(normalize_group_list(select["all"]))
        names.concat(normalize_group_list(select["not"]))
        names.concat(collect_group_names(node["children"] || []))
      end
      names
    end

    def build_nodes(definitions, context, parent_code:)
      definitions.filter_map do |definition|
        node = build_node(definition, context, parent_code: parent_code)
        node if node
      end
    end

    def build_node(definition, context, parent_code:)
      label = definition["label"].to_s
      node_id = definition["id"].presence || label.parameterize(separator: "-")
      code = definition["code"].presence || node_id
      level = code.to_s.split(".").size

      select = definition["select"]
      users = select ? resolve(select, context) : []
      users = sort_and_limit(users, select, context) if select

      placeholder =
        (select && select["placeholder"].presence) ||
        context[:display]["emptyLabel"]

      children = build_nodes(definition.fetch("children", []), context, parent_code: code)

      meta_groups = select ? extract_group_meta(select) : {}

      {
        "id" => node_id,
        "label" => label,
        "description" => definition["description"],
        "theme" => definition["theme"] || "neutral",
        "badge" => definition["badge"],
        "badgeWidth" => definition["badgeWidth"] || definition["badge_width"],
        "badgeTint" => definition.fetch("badgeTint", definition["badge_tint"]),
        "badgeFilter" => definition.fetch("badgeFilter", definition["badge_filter"]),
        "icon" => definition["icon"],
        "iconTint" => definition.fetch("iconTint", definition["icon_tint"]),
        "iconFilter" => definition.fetch("iconFilter", definition["icon_filter"]),
        "labelFontSize" => definition["labelFontSize"] || definition["label_font_size"],
        "marginLeft" => definition["marginLeft"] || definition["margin_left"],
        "marginRight" => definition["marginRight"] || definition["margin_right"],
        "layout" => normalize_layout(definition["layout"]),
        "users" => users,
        "placeholder" => placeholder,
        "children" => children,
        "code" => code,
        "level" => level,
        "parentCode" => parent_code,
        "meta" => {
          "sourceGroups" => meta_groups,
          "alwaysShow" => !!definition["alwaysShow"],
          "hideNode" => !!definition["hideNode"]
        }
      }
    end

    def extract_group_meta(select)
      {
        "any" => Array(select["any"]),
        "all" => Array(select["all"]),
        "not" => Array(select["not"])
      }
    end

    def normalize_layout(layout)
      layout = layout.is_a?(Hash) ? layout : {}

      type = layout["type"].presence || layout["mode"].presence || "column"

      {
        "type" => type,
        "columns" => layout["columns"] || layout["cols"],
        "gap" => layout["gap"] || layout["spacing"],
        "align" => layout["align"],
        "justify" => layout["justify"],
        "wrap" => layout.key?("wrap") ? layout["wrap"] : type == "row"
      }.compact
    end

    def prune_empty(nodes, context)
      nodes.each_with_object([]) do |node, pruned|
        children = prune_empty(node["children"] || [], context)
        keep =
          node.fetch("users", []).present? || children.present? || node["placeholder"].present? ||
            node.dig("meta", "alwaysShow")

        next unless keep

        pruned << node.merge("children" => children)
      end
    end

    def resolve(select, context)
      include_hidden = select["includeHidden"] ? true : false

      any_groups = normalize_group_list(select["any"])
      all_groups = normalize_group_list(select["all"])
      not_groups = normalize_group_list(select["not"])

      any =
        any_groups
          .flat_map do |group_name|
            members_for(group_name, context, include_hidden: include_hidden)
          end
          .map(&:user)

      all =
        all_groups
          .map do |group_name|
            members_for(group_name, context, include_hidden: include_hidden).map(&:user)
          end
          .reduce(nil) do |accumulator, collection|
            accumulator ? accumulator & collection : collection
          end || []

      base = all_groups.any? ? all : any

      exclusions =
        not_groups.flat_map do |group_name|
          members_for(group_name, context, include_hidden: true).map(&:user_id)
        end

      resolved = base.uniq { |user| user.id }.reject { |user| exclusions.include?(user.id) }

      exclusive_user_ids = context[:exclusive_user_ids]
      return resolved if exclusive_user_ids.blank?

      select_groups = (any_groups + all_groups).uniq
      exclusive_group_set = context[:exclusive_group_set] || Set.new
      includes_exclusive = select_groups.any? { |name| exclusive_group_set.include?(name) }
      includes_passthrough = exclusive_passthrough_target?(select_groups, context)

      return resolved if includes_exclusive || includes_passthrough

      resolved.reject { |user| exclusive_user_ids.include?(user.id) }
    end

    def members_for(group_name, context, include_hidden:)
      return [] if group_name.blank?

      group = context[:groups][group_name]
      unless group
        register_missing_group(group_name, context)
        return []
      end

      if context[:hide_hidden_groups] && !include_hidden && group_hidden?(group)
        register_hidden_group(group_name, context)
        return []
      end

      context[:members][group_name] || []
    end

    def group_hidden?(group)
      group.visibility_level >= Group.visibility_levels[:staff]
    end

    def register_missing_group(group_name, context)
      return if context[:missing_groups].include?(group_name)

      context[:missing_groups] << group_name
      context[:errors] << I18n.t("orbat.errors.missing_group", group: group_name)
    end

    def register_hidden_group(group_name, context)
      key = "hidden:#{group_name}"
      return if context[:missing_groups].include?(key)

      context[:missing_groups] << key
      context[:errors] << I18n.t("orbat.errors.hidden_group", group: group_name)
    end

    def exclusive_passthrough_target?(select_groups, context)
      passthrough =
        Array(context[:exclusive_group_passthrough]).map { |name| name.to_s.downcase }.reject do |name|
          name.blank?
        end
      return false if passthrough.blank?

      select_groups.any? do |group_name|
        candidate = group_name.to_s.downcase
        passthrough.any? { |base| candidate == base || candidate.start_with?("#{base}_") }
      end
    end

    def sort_and_limit(users, select, context)
      raw_limit = select.is_a?(Hash) ? select["limit"] : nil
      limit = Integer(raw_limit, exception: false)
      limit = nil if limit && limit.negative?
      sort_mode = normalize_sort_mode(select.is_a?(Hash) ? select["sort"] : nil)
      select_index = sort_mode == SORT_MODE_ROLE ? build_select_index(select) : {}

      sorted =
        users.sort_by do |user|
          if sort_mode == SORT_MODE_RANK
            [
              best_rank_only_index(user, context),
              best_join_date(user, context),
              user.username_lower
            ]
          else
            [
              best_role_priority(user, context, select_index),
              best_rank_only_index(user, context),
              best_join_date(user, context),
              user.username_lower
            ]
          end
        end

      sorted = sorted.first(limit) unless limit.nil?

      sorted.map { |user| serialize_user(user, context) }
    end

    def normalize_sort_mode(value)
      normalized = value.to_s.strip.downcase
      return SORT_MODE_RANK if normalized == SORT_MODE_RANK

      SORT_MODE_ROLE
    end

    def best_rank_only_index(user, context)
      Array(context[:user_groups][user.id])
        .map { |name| context[:rank_only_index][name] }
        .compact
        .min || Float::INFINITY
    end

    def best_role_priority(user, context, select_index)
      return ROLE_PRIORITY_REGULAR if select_index.empty?

      candidates =
        Array(context[:user_groups][user.id]).select do |name|
          select_index.key?(name)
        end

      return ROLE_PRIORITY_REGULAR if candidates.empty?

      candidates
        .map { |name| role_priority_for_group(name) }
        .min || ROLE_PRIORITY_REGULAR
    end

    def role_priority_for_group(group_name)
      normalized = group_name.to_s.strip.downcase

      return ROLE_PRIORITY_COY_IC if normalized.match?(/\Acoy[_-]ic\z/)
      return ROLE_PRIORITY_COY_TWO_IC if normalized.match?(/\Acoy[_-]2ic\z/)
      return ROLE_PRIORITY_TWO_IC if normalized.match?(/(?:^|[_-])2ic\z/)
      return ROLE_PRIORITY_IC if normalized.match?(/(?:^|[_-])ic\z/)

      ROLE_PRIORITY_REGULAR
    end

    def best_join_date(user, context)
      context[:join_dates][user.id] || user.created_at.to_date
    end

    def build_select_index(select)
      return {} unless select.is_a?(Hash)

      groups =
        if select["all"].present?
          normalize_group_list(select["all"])
        else
          normalize_group_list(select["any"])
        end

      index = {}
      groups.each_with_index do |name, idx|
        index[name] ||= idx
      end

      index
    end

    def parse_join_date(value)
      return nil if value.blank?

      Date.iso8601(value.to_s)
    rescue ArgumentError
      nil
    end

    def serialize_user(user, context)
      summary_path = "#{Discourse.base_path}/u/#{user.encoded_username}/summary"
      profile_path = "#{Discourse.base_path}/u/#{user.encoded_username}"
      uniform_cache_key = uniform_cache_key_for_user(user, context)
      is_recruit = recruit_user?(user, context)

      rank_prefix =
        if defined?(::DiscourseRankOnNames) && ::DiscourseRankOnNames.respond_to?(:prefix_for_user)
          ::DiscourseRankOnNames.prefix_for_user(user)
        end

      groups = context[:user_groups][user.id] || []
      if context[:hidden_group_names].present?
        groups = groups.reject { |name| context[:hidden_group_names].include?(name) }
      end

      {
        "id" => user.id,
        "username" => user.username,
        "name" => user.name,
        "displayName" => user.display_name,
        "title" => user.title,
        "avatar" => user.avatar_template,
        "path" => summary_path,
        "summaryPath" => summary_path,
        "profilePath" => profile_path,
        "rankPrefix" => rank_prefix,
        "uniformCacheKey" => uniform_cache_key,
        "uniform_cache_key" => uniform_cache_key,
        "isRecruit" => is_recruit,
        "is_recruit" => is_recruit,
        "groups" => groups
      }
    end

    def recruit_user?(user, context)
      Array(context[:user_groups][user.id]).any? do |name|
        name.to_s.strip.casecmp("Recruit").zero?
      end
    end

    def uniform_cache_key_for_user(user, context)
      base_key = context[:uniform_cache_base_key].to_s
      return nil if base_key.blank?

      digest = context.dig(:uniform_state_digests, user.id).to_s
      return base_key if digest.blank?

      "#{base_key}:#{digest}"
    end

    def normalize_group_list(value)
      return [] if value.blank?

      list =
        if value.is_a?(Array)
          value
        else
          value.to_s.split(/[|\n,]/)
        end

      list.map { |name| name.to_s.strip }.reject(&:blank?)
    end

    def normalize_banner(banner)
      return nil unless banner.is_a?(Hash)

      {
        "logo" => banner["logo"],
        "title" => banner["title"],
        "subtitle" => banner["subtitle"],
        "background" => banner["background"],
        "accent" => banner["accent"]
      }.compact
    end

    def setting(name)
      SiteSetting.public_send(name)
    rescue NoMethodError, Discourse::InvalidParameters
      SETTING_DEFAULTS.fetch(name) { nil }
    end

    def positive_ttl(value)
      ttl = value.to_i
      ttl.positive? ? ttl : SETTING_DEFAULTS[:orbat_cache_ttl]
    end

    def default_empty_label
      "-"
    end
  end
end

````

### plugin.rb

````rb
# name: discourse-orbat
# version: 0.9.3
# about: 16AA ORBAT plugin for Discourse
# authors: OpenAI & Darojax

# frozen_string_literal: true

# define namespace before requiring service
module ::Orbat
  PLUGIN_NAME = "discourse-orbat"
end
require_relative "lib/orbat/service"

register_asset "stylesheets/common/orbat.scss"
register_svg_icon "save"
register_svg_icon "history"
enabled_site_setting :orbat_enabled
add_admin_route "orbat_admin.nav_title", "orbat"

after_initialize do
  register_user_custom_field_type(::Orbat::Service::JOIN_DATE_FIELD, :string, max_length: 10)
  add_to_serializer(:admin_detailed_user, :orbat_join_date) do
    object.custom_fields[::Orbat::Service::JOIN_DATE_FIELD]
  end

  on(:group_user_created)  { ::Orbat::Service.clear_cache }
  on(:group_user_destroyed){ ::Orbat::Service.clear_cache }
  on(:user_added_to_group) { ::Orbat::Service.clear_cache }
  on(:user_removed_from_group) { ::Orbat::Service.clear_cache }
  on(:user_badge_granted) { ::Orbat::Service.clear_cache }
  on(:user_badge_revoked) { ::Orbat::Service.clear_cache }
  on(:user_created) { ::Orbat::Service.clear_cache }
  on(:user_updated) { ::Orbat::Service.clear_cache }
  on(:user_destroyed) { ::Orbat::Service.clear_cache }
  on(:group_created) { ::Orbat::Service.clear_cache }
  on(:group_updated) { ::Orbat::Service.clear_cache }
  on(:group_destroyed) { ::Orbat::Service.clear_cache }

  on(:site_setting_changed) do |name, _old_value, _new_value|
    if %i[
      orbat_json
      orbat_cache_ttl
      orbat_hide_hidden_groups
      orbat_exclusive_groups
      orbat_exclusive_groups_passthrough
      orbat_enabled
      orbat_admin_only
    ].include?(name.to_sym)
      ::Orbat::Service.clear_cache
    end
  end

  module ::Orbat
    class PublicController < ::ApplicationController
      requires_login false
      before_action :ensure_orbat_visible

      def index
        render html: "", layout: "application"
      end

      def data
        payload = ::Orbat::Service.cached_tree
        render_json_dump(payload.merge("errors" => []))
      end

      private

      def ensure_orbat_visible
        raise Discourse::NotFound unless SiteSetting.orbat_enabled

        return unless SiteSetting.orbat_admin_only
        return if current_user&.admin?

        raise Discourse::NotFound
      end
    end

    class AdminController < ::Admin::AdminController
      requires_plugin ::Orbat::PLUGIN_NAME

      def show
        configuration = SiteSetting.orbat_json
        render_json_dump(
          configuration: configuration,
          tree: ::Orbat::Service.preview(configuration),
        )
      end

      def preview
        configuration = params.require(:configuration)
        render_json_dump(::Orbat::Service.preview(configuration))
      rescue ActionController::ParameterMissing => e
        render_json_error(e.message)
      rescue => e
        Rails.logger.error(
          "[orbat] preview failed: #{e.class}: #{e.message}\n#{e.backtrace&.join("\n")}",
        )
        render_json_error(e.message)
      end

      def restore
        default_configuration = SiteSetting.defaults[:orbat_json].presence ||
          ::Orbat::Service::SETTING_DEFAULTS[:orbat_json]

        if default_configuration.blank?
          render_json_error(I18n.t("orbat_admin.errors.missing_default"), status: 422)
          return
        end

        SiteSetting.orbat_json = default_configuration
        ::Orbat::Service.clear_cache

        render_json_dump(
          configuration: default_configuration,
          tree: ::Orbat::Service.cached_tree,
        )
      rescue => e
        Rails.logger.error(
          "[orbat] restore default failed: #{e.class}: #{e.message}\n#{e.backtrace&.join("\n")}",
        )
        render_json_error(e.message)
      end
    end

    class AdminUsersController < ::Admin::AdminController
      requires_plugin ::Orbat::PLUGIN_NAME

      def update_join_date
        user = User.find(params[:id])
        guardian.ensure_can_edit!(user)

        join_date = params[:join_date].presence
        if join_date
          parsed = Date.iso8601(join_date) rescue nil
          unless parsed
            render_json_error(I18n.t("orbat_admin.errors.invalid_join_date"), status: 422)
            return
          end
          user.custom_fields[::Orbat::Service::JOIN_DATE_FIELD] = parsed.iso8601
        else
          user.custom_fields.delete(::Orbat::Service::JOIN_DATE_FIELD)
        end

        user.save_custom_fields
        ::Orbat::Service.clear_cache
        render_json_dump(join_date: user.custom_fields[::Orbat::Service::JOIN_DATE_FIELD])
      rescue ActiveRecord::RecordNotFound
        raise Discourse::NotFound
      end
    end
  end


  Discourse::Application.routes.append do
    get "/orbat" => "orbat/public#index", constraints: { format: :html }
    get "/orbat.json" => "orbat/public#data"
    get "/admin/plugins/orbat" => "admin/plugins#index"
    get "/admin/plugins/orbat/config.json" => "orbat/admin#show"
    post "/admin/plugins/orbat/preview" => "orbat/admin#preview"
    post "/admin/plugins/orbat/restore" => "orbat/admin#restore"
    put "/admin/users/:id/orbat-join-date" => "orbat/admin_users#update_join_date"
  end
end

````

### spec/lib/orbat/service_spec.rb

````rb
# frozen_string_literal: true

describe "Orbat::Service" do
  fab!(:public_group_user) { Fabricate(:user) }
  fab!(:members_only_user) { Fabricate(:user) }
  fab!(:public_group) do
    Fabricate(
      :group,
      name: "orbat_public_group",
      visibility_level: Group.visibility_levels[:public],
      members_visibility_level: Group.visibility_levels[:public],
    )
  end
  fab!(:members_only_group) do
    Fabricate(
      :group,
      name: "orbat_members_only_group",
      visibility_level: Group.visibility_levels[:public],
      members_visibility_level: Group.visibility_levels[:members],
    )
  end

  fab!(:limited_group_user_one) { Fabricate(:user) }
  fab!(:limited_group_user_two) { Fabricate(:user) }
  fab!(:limited_group) do
    Fabricate(
      :group,
      name: "orbat_limit_group",
      visibility_level: Group.visibility_levels[:public],
      members_visibility_level: Group.visibility_levels[:public],
    )
  end

  def service
    ::Orbat::Service
  end

  before do
    enable_current_plugin

    public_group.add(public_group_user)
    members_only_group.add(members_only_user)
    limited_group.add(limited_group_user_one)
    limited_group.add(limited_group_user_two)

    SiteSetting.orbat_hide_hidden_groups = false
    SiteSetting.orbat_exclusive_groups = ""
    SiteSetting.orbat_exclusive_groups_passthrough = ""

    service.clear_cache
  end

  after { service.clear_cache }

  def preview_tree(config)
    service.preview(config.to_json)
  end

  describe "group membership in tree output" do
    let(:visibility_config) do
      {
        "title" => "ORBAT",
        "display" => {
          "showEmpty" => true,
        },
        "nodes" => [
          {
            "id" => "public-node",
            "label" => "Public",
            "select" => {
              "any" => [public_group.name],
            },
          },
          {
            "id" => "restricted-node",
            "label" => "Restricted",
            "select" => {
              "any" => [members_only_group.name],
            },
          },
        ],
      }
    end

    it "includes selected memberships in public payloads regardless of group visibility" do
      payload = preview_tree(visibility_config)

      public_node = payload["nodes"].find { |node| node["id"] == "public-node" }
      restricted_node = payload["nodes"].find { |node| node["id"] == "restricted-node" }
      public_user = public_node["users"].find { |entry| entry["id"] == public_group_user.id }
      restricted_user = restricted_node["users"].find { |entry| entry["id"] == members_only_user.id }

      expect(public_node["users"].map { |user| user["id"] }).to include(public_group_user.id)
      expect(restricted_node["users"].map { |user| user["id"] }).to include(members_only_user.id)
      expect(public_user).to have_key("uniformCacheKey")
      expect(public_user).to have_key("uniform_cache_key")
      expect(public_user).to have_key("isRecruit")
      expect(public_user).to have_key("is_recruit")
      expect(restricted_user).to have_key("uniformCacheKey")
      expect(restricted_user).to have_key("uniform_cache_key")
      expect(restricted_user).to have_key("isRecruit")
      expect(restricted_user).to have_key("is_recruit")
    end
  end

  describe "limit parsing" do
    let(:node_config) do
      {
        "display" => {
          "showEmpty" => true,
        },
        "nodes" => [
          {
            "id" => "limit-node",
            "label" => "Limit",
            "select" => {
              "any" => [limited_group.name],
            },
          },
        ],
      }
    end

    it "accepts string limit values" do
      config = node_config.deep_dup
      config["nodes"][0]["select"]["limit"] = "1"

      payload = preview_tree(config)
      users = payload["nodes"][0]["users"]

      expect(payload["errors"]).to eq([])
      expect(users.length).to eq(1)
    end

    it "ignores invalid limit values without failing" do
      config = node_config.deep_dup
      config["nodes"][0]["select"]["limit"] = "not-a-number"

      payload = preview_tree(config)
      users = payload["nodes"][0]["users"]

      expect(payload["errors"]).to eq([])
      expect(users.length).to eq(2)
    end
  end

  describe "client settings" do
    it "does not expose orbat_json to the client payload" do
      settings = JSON.parse(SiteSetting.client_settings_json_uncached)

      expect(settings).to include("orbat_enabled")
      expect(settings).not_to include("orbat_json")
    end
  end
end

````

### spec/plugin_events_spec.rb

````rb
# frozen_string_literal: true

describe "ORBAT cache invalidation events" do
  fab!(:user) { Fabricate(:user) }
  fab!(:badge) { Fabricate(:badge) }
  fab!(:user_badge) { Fabricate(:user_badge, user: user, badge: badge) }

  before do
    enable_current_plugin
  end

  it "clears ORBAT cache when a badge is granted" do
    expect(::Orbat::Service).to receive(:clear_cache).at_least(:once)
    DiscourseEvent.trigger(:user_badge_granted, badge.id, user.id)
  end

  it "clears ORBAT cache when a badge is revoked" do
    expect(::Orbat::Service).to receive(:clear_cache).at_least(:once)
    DiscourseEvent.trigger(:user_badge_revoked, user_badge: user_badge)
  end
end

````
