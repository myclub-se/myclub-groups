=== MyClub Groups ===
Contributors: myclubse
Donate link: https://www.myclub.se
Tags: groups, members, administration
Requires at least: 6.4
Tested up to: 7.2
Stable tag: 2.10.0
Requires PHP: 7.4
License: GPLv2 or later
License URI: http://www.gnu.org/licenses/gpl-2.0.html

Retrieves group information from the MyClub member administration platform. Generates pages for groups defined in the MyClub platform.

== Description ==

This plugin is intended for associations and organizations that use the MyClub membership system and need to fetch data to display on their website. Examples of such data include calendars, news, and groups.

Please ensure that your server is running on PHP 7.4 or higher and your WordPress version is at least 6.4 to utilize this plugin fully.

=== Components ===
The components fetch objects from MyClub and store them in WordPress. These objects are retrieved continuously and automatically, but not in real time. You can choose to display the various components in different places on your website. The available components are:
* News
* Calendar
* Upcoming Activities
* Groups
* Group Members
* Group Menu

See the blocks below for more information.

Within MyClub, you configure which groups and in what order they should be displayed for the plugin. The plugin can then create a menu so visitors can navigate between the association's groups.

=== News ===
News from MyClub is imported as ordinary WordPress posts, so it can be shown by your theme and by other plugins just like posts you write yourself.

* Every news item gets the category "News" ("Nyheter" on Swedish sites). Club news also gets the category "Club news" ("Föreningsnyheter"). If "Add news categories for group news" is enabled in the settings, news for a group also gets a category with the name of the group.
* The image of the news item is added as the featured image of the post. The image text from MyClub is stored as the caption of the image in the media library and is shown below the image in the news blocks.
* The author from MyClub is stored with the post. It is shown in the news blocks and is used as the author name by your theme, since the imported posts are not written by a WordPress user.
* New news items are first created as drafts. They are published when their categories and featured image have been added, so that plugins that act when a post is published see the complete post. A news item with a publish date in the future is scheduled instead.

=== Appearance ===
All components are minimally designed to make them easier to customize and fit your website’s design. All headers, tables, images, and similar items have their own CSS classes, allowing you to style them according to your preferences.

== Dependencies ==

The plugin has no external plugin dependencies. All requirements are bundled in the plugin itself. However we are using the following opensource library (which is included in the plugin):
* FullCalendar (v6.1.20), which can be seen [here](https://fullcalendar.io/). All source to the plugin is available [here](https://github.com/fullcalendar/fullcalendar). No data is being sent to the FullCalendar plugin website.

== Privacy ==

This plugin communicates with https://member.myclub.se/ to provide data for the plugin.

The following information is transmitted:
- Site URL

No personal user data is collected or stored. This is only sent when the data is being updated, which will happen once per hour.

== Installation ==

To fetch data from MyClub, you must first install this plugin:
1. Login to your WordPress Dashboard
2. Go to Plugins -> Add New
3. Search for MyClub groups plugin
4. Install the MyClub groups plugin
5. Activate it.
6. Add your API key to the plugin settings.

You can generate an API key within MyClub under Productions and prices in MyClub. Please note that once the key is generated, you need to save it immediately and paste it into the newly installed plugin.

Once the plugin is installed with the API key, you can begin using it. The plugin consists of various components that can be added to any page via either Gutenberg blocks, Shortcodes, or group-specific pages that are designed using a template and then applied to all groups. For example, you can place a calendar at the top and news below it. This setup will look the same across all group pages, but the plugin dynamically determines which calendar to display based on the group currently being viewed.

== Frequently Asked Questions ==

=== Can news be shared to social media automatically? ===
Yes. Plugins such as Blog2Social, which share a post when it is published, can be used with the imported news. A new news item is published only after its categories and featured image have been added, so you can let the sharing plugin decide what to share based on the category, e.g. "Club news" or the category of a group.

=== Caching ===
The plugin will try to clear cache on the following cache plugins for MyClub groups:
* Breeze
* Cache Enabler
* Hummingbird performance
* Hyper Cache
* LiteSpeed Cache
* SiteGround Optimizer
* Swift Performance
* WP Fastest Cache
* WP Rocket
* WP Super Cache
* W3 Total Cache
* NitroPack
* Redis or Memcache cache

For unsupported cache systems, please contact us to request integration.

== Changelog ==
= 2.10.0 =
* Updated dependencies.
* Checked plugin for WordPress 7.2 compatibility.

= 2.9.1 =
* Fixed a critical error on all pages, including the admin, after updating to 2.9.0. The new news author service couldn't be found when the plugin was loaded.

= 2.9.0 =
* News items now show the author from MyClub. The author is shown in the news blocks and replaces the author name in the theme for news imported from MyClub.
* New news items are created as drafts and published when their categories and featured image have been added, so that plugins that act when a post is published (e.g. Blog2Social) see the complete post. Club news get the "Club news" category before they are published.
* Fixed the first news item for a new team getting the "Uncategorized" category instead of the team category.
* Fixed news with a future publish date being created again on every synchronization.
* Fixed news images without an image text not being imported. The image text is stored as the caption of the image in the media library.
* Fixed the club news block not using its default styling for the news items, images, image captions and the "No news found" message.
* Updated myclub/common-lib to 1.0.7.

= 2.8.2 =
* Fixed a JavaScript error that could stop the calendar and club calendar from being displayed when an activity, member or leader contained a quotation mark.
* Activity, member and leader information is now stored as plain text and escaped when it is displayed.
* Fixed backslashes being shown in activity descriptions in the block editor.
* Group pages are no longer treated as updated on every synchronization, which cleared the page caches unnecessarily.
* Updated myclub/common-lib to 1.0.6.

= 2.8.1 =
* Upcoming activities block now shows games played today for the rest of the day.
* Upcoming activities block uses the site timezone instead of UTC when determining which games are upcoming.
* Fixed a PHP error that could occur when an activity was removed from a group page.

= 2.8.0 =
* Checked plugin for WordPress 7.0 compatibility.
* Add height setting to calendar blocks.

= 2.7.0 =
* Added subscribe button with platform-specific subscription modal to the group calendar and club calendar blocks and shortcodes.

= 2.6.9 =
* Changed layout of modal for leaders and members.

= 2.6.8 =
* Fixed bug for show more / show less buttons in member and leader blocks.

= 2.6.7 =
* Add anchor handling for calendar block.

= 2.6.6 =
* Fix bug in news deletion. Updated myclub-php-lib.

= 2.6.5 =
* Fix bug in task handling - tasks should now run even with errors.

= 2.6.4 =
* Updated layout of news blocks.

= 2.6.3 =
* Fix bug in calendar block.

= 2.6.2 =
* Update so image is included in clickable item in news blocks.

= 2.6.1 =
* Add help texts to settings page.
* Update description on calendar modals so that HTML is allowed.

= 2.6.0 =
* Add support for limiting the amount of words in the news excerpt.
* Updated how modal dialogs are closed.

= 2.5.1 =
* Fixed handling of news excerpts.
* Updated php-lib version.

= 2.5.0 =
* Updated picture handling in member block, leader block, and news blocks.

= 2.4.7 =
* Updated the calendar blocks fullcalendar version.
* Fixed news handling for synchronization with the sections plugin.

= 2.4.6 =
* Updated CSS for club news and group news.

= 2.4.5 =
* Updated CSS for club news and group news.

= 2.4.4 =
* Updated how club news are handled.

= 2.4.3 =
* Updated how show more / show less buttons are handled.

= 2.4.2 =
* Updated how club news are handled.

= 2.4.1 =
* Fix bug in title block.

= 2.4.0 =
* Add support for image sizes.

= 2.3.2 =
* Fix import bug.

= 2.3.1 =
* Fix import bug.

= 2.3.0 =
* Add more settings to calendar blocks

= 2.2.4 =
* Force activity table rebuild.

= 2.2.3 =
* Add handling for changes in activities and members tables.

= 2.2.2 =
* Fixed typo

= 2.2.1 =
* Fixed bug in handling of calendar blocks.

= 2.2.0 =
* Add support for MyClub Sections plugin.
* Updated backend handling to use common code.

= 2.1.1 =
* Fixed bug in handling of news blocks.

= 2.1.0 =
* Add support for image taxonomy so that images don't show in the regular media library.
* Add support for NitroPack cache.

= 2.0.1 =
* Fixed bug in migration handling

= 2.0.0 =
This version contains some breaking changes, the plugin will however handle this and reload all activities and members.
The best way to upgrade is just to update the version and allow the plugin to reload news, groups, and club calendar.
* Rewrote handling of activities and members to accommodate larger clubs.
* Add new database tables for handling members and activities.

= 1.3.5 =
* Rewrote handling of post datetime

= 1.3.4 =
* Add more descriptions to settings pages

= 1.3.3 =
* Add caption to news images (if present)
* Add ability to remove news posts from WordPress if deleted in MyClub
* Fixed bug in news block handling

= 1.3.2 =
* Add handling for HTML on calendar events
* Fix bug in last sync dates

= 1.3.1 =
* Add setting for creating news categories for group news

= 1.3.0 =
* Add club calendar.
* Update media handling.
* Minor bugfixes.

= 1.2.6 =
* Fixed bug in calendar block.

= 1.2.5 =
* Minor CSS changes

= 1.2.4 =
* Rewrote coming games block to fix all bugs.

= 1.2.3 =
* Fixed bug in coming games block.

= 1.2.2 =
* Updated readme

= 1.2.1 =
* Updated readme

= 1.2.0 =
* Add code to clear cache on pages.
* Show role on member blocks

= 1.1.0 =
* Add dynamic fields to member and leader popups

= 1.0.6 =
* Updated how group pages that aren't in the menu are handled

= 1.0.5 =
* Check and update compatibility with WordPress 6.7
* Update so that all news items are removed when uninstalling the plugin

= 1.0.4 =
* Fixed how synchronization progress is shown.
* Add more declarative readme file.
* Updated calendar handling for mobile.
* Fixed bug in group menu on mobile.

= 1.0.3 =
* Bugfixes

= 1.0.2 =
* Add Gutenberg block source

= 1.0.1 =
* Fixed Gutenberg block inclusion

= 1.0.0 =
* Initial release.

== Upgrade Notice ==
= 1.2.0 =
Ensure caching plugins are configured properly for updates to dynamic page clearing.

= 1.1.0 =
Dynamic fields added for certain pop-ups; no critical changes required.
