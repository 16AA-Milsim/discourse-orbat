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
