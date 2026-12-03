<?php

declare(strict_types=1);

namespace App\Database\Migrations;

use CodeIgniter\Database\Migration;
use RuntimeException;

/**
 * Baseline schema generated from the checked-in cakra SQL snapshot.
 *
 * This migration is for a NEW, EMPTY database only. Existing installations must
 * be adopted by recording the baseline after schema verification; never run it
 * against a populated database.
 */
class CakraBaselineSchema extends Migration
{
    protected $DBGroup = 'default';
    private const TABLES = [
        'auth_access_tokens',
        'auth_groups',
        'auth_groups_permissions',
        'auth_groups_users',
        'auth_identities',
        'auth_logins',
        'auth_permissions',
        'auth_permissions_users',
        'auth_rbac_audit_logs',
        'auth_remember_tokens',
        'auth_token_logins',
        'core_organizations',
        'core_organization_memberships',
        'core_organization_membership_units',
        'core_organization_units',
        'developer_recovery_audits',
        'developer_recovery_sessions',
        'developer_recovery_totp',
        'menus',
        'menus_backup_20261118',
        'menu_groups',
        'route_registry',
        'route_registry_menus',
        'route_registry_permissions',
        'route_registry_verbs',
        'sessions',
        'settings',
        'storage_files',
        'storage_file_relations',
        'tbl_email_templates',
        'tbl_settings',
        'users',
        'user_organizations',
        'user_positions',
        'user_profiles',
        'user_profile_photos'
    ];

    private const CREATE_TABLES = [
        <<<'SQL'
CREATE TABLE `auth_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `family_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `token_hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `access_token_hash` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `consumed_at` datetime DEFAULT NULL,
  `expires_at` datetime NOT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `replaced_by_hash` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `auth_groups` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `auth_groups_permissions` (
  `group_id` int UNSIGNED NOT NULL,
  `permission_id` int UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `auth_groups_users` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `group` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `auth_identities` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `secret2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `expires` datetime DEFAULT NULL,
  `extra` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `force_reset` tinyint(1) NOT NULL DEFAULT '0',
  `last_used_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `auth_logins` (
  `id` int UNSIGNED NOT NULL,
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `identifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `auth_permissions` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `auth_permissions_users` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `auth_rbac_audit_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `actor_user_id` int UNSIGNED DEFAULT NULL,
  `target_user_id` int UNSIGNED DEFAULT NULL,
  `action` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `ip_address` varbinary(16) DEFAULT NULL,
  `user_agent` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `auth_remember_tokens` (
  `id` int UNSIGNED NOT NULL,
  `selector` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `hashedValidator` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `expires` datetime NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `auth_token_logins` (
  `id` int UNSIGNED NOT NULL,
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `identifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `core_organizations` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `legal_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `organization_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `timezone` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Asia/Jakarta',
  `currency` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'IDR',
  `settings` json DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `core_organization_memberships` (
  `id` bigint UNSIGNED NOT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `unit_id` bigint UNSIGNED DEFAULT NULL,
  `membership_role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'member',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `default_user_id` int UNSIGNED GENERATED ALWAYS AS (if((`is_default` = 1),`user_id`,NULL)) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `core_organization_membership_units` (
  `id` bigint UNSIGNED NOT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `membership_id` bigint UNSIGNED NOT NULL,
  `organization_unit_id` bigint UNSIGNED NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `default_membership_id` bigint UNSIGNED GENERATED ALWAYS AS (if((`is_default` = 1),`membership_id`,NULL)) VIRTUAL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `core_organization_units` (
  `id` bigint UNSIGNED NOT NULL,
  `organization_id` bigint UNSIGNED NOT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'department',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `metadata` json DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `developer_recovery_audits` (
  `id` bigint UNSIGNED NOT NULL,
  `recovery_session_id` bigint UNSIGNED DEFAULT NULL,
  `actor_user_id` int UNSIGNED DEFAULT NULL,
  `event` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `outcome` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `user_agent_hash` char(64) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `metadata_json` text COLLATE utf8mb4_general_ci,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `developer_recovery_sessions` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `status` varchar(16) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active',
  `verification_method` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `session_fingerprint` char(64) COLLATE utf8mb4_general_ci NOT NULL,
  `totp_counter` bigint UNSIGNED NOT NULL,
  `activated_at` datetime NOT NULL,
  `expires_at` datetime NOT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `developer_recovery_totp` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `secret_encrypted` text COLLATE utf8mb4_unicode_ci,
  `pending_secret_encrypted` text COLLATE utf8mb4_unicode_ci,
  `confirmed_at` datetime DEFAULT NULL,
  `last_counter` bigint UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `menus` (
  `id` int UNSIGNED NOT NULL,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `slug` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '#',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent_id` int UNSIGNED DEFAULT '0',
  `position` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'sidebar',
  `section` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'backend',
  `sequence` int DEFAULT '0',
  `description` varchar(256) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_divider` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `menus_backup_20261118` (
  `id` int UNSIGNED NOT NULL DEFAULT '0',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `slug` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '#',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `parent_id` int UNSIGNED DEFAULT '0',
  `position` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'sidebar',
  `section` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'backend',
  `sequence` int DEFAULT '0',
  `description` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_divider` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci
SQL,
        <<<'SQL'
CREATE TABLE `menu_groups` (
  `menu_id` int UNSIGNED NOT NULL,
  `group_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `route_registry` (
  `id` bigint UNSIGNED NOT NULL,
  `module` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `controller` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `endpoint` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url_route` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `namespace` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_discovered` tinyint(1) NOT NULL DEFAULT '1',
  `is_routable` tinyint(1) NOT NULL DEFAULT '0',
  `is_allowed` tinyint(1) NOT NULL DEFAULT '0',
  `scan_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'new',
  `last_scanned_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `route_registry_menus` (
  `id` bigint UNSIGNED NOT NULL,
  `route_id` bigint UNSIGNED NOT NULL,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `route_registry_permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `route_id` bigint UNSIGNED NOT NULL,
  `permission` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `route_registry_verbs` (
  `id` bigint UNSIGNED NOT NULL,
  `route_id` bigint UNSIGNED NOT NULL,
  `http_verb` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `sessions` (
  `id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `timestamp` int UNSIGNED NOT NULL DEFAULT '0',
  `data` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `settings` (
  `id` int NOT NULL,
  `class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `type` varchar(31) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'string',
  `context` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `storage_files` (
  `id` bigint UNSIGNED NOT NULL,
  `disk` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `storage_key` varchar(512) COLLATE utf8mb4_general_ci NOT NULL,
  `original_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `mime_type` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `extension` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `size` bigint UNSIGNED NOT NULL,
  `checksum` char(64) COLLATE utf8mb4_general_ci NOT NULL,
  `organization_id` bigint UNSIGNED DEFAULT NULL,
  `uploaded_by` int UNSIGNED DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `storage_file_relations` (
  `id` bigint UNSIGNED NOT NULL,
  `file_id` bigint UNSIGNED NOT NULL,
  `module` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `entity_type` varchar(80) COLLATE utf8mb4_general_ci NOT NULL,
  `entity_id` varchar(191) COLLATE utf8mb4_general_ci NOT NULL,
  `purpose` varchar(50) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'attachment',
  `created_by` int UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `is_active` tinyint GENERATED ALWAYS AS (if((`deleted_at` is null),1,NULL)) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `tbl_email_templates` (
  `id` bigint UNSIGNED NOT NULL,
  `code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'system',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'email',
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `body_html` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `body_text` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `variables` json DEFAULT NULL,
  `from_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `from_email` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reply_to` varchar(254) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version` int UNSIGNED NOT NULL DEFAULT '1',
  `is_system` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `tbl_settings` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(128) NOT NULL,
  `organization_id` int DEFAULT NULL,
  `unit_id` int DEFAULT NULL,
  `input_type` enum('input','textarea','radio','checkbox','dropdown','timezones','file') CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `options` text COMMENT 'Use for radio and dropdown: key|value on each line',
  `is_type` varchar(31) DEFAULT NULL,
  `show_editor` enum('0','1') NOT NULL DEFAULT '0',
  `label` varchar(128) NOT NULL,
  `value` text COMMENT 'If translate is 1, just start with your default language',
  `class` varchar(255) NOT NULL,
  `help_text` text,
  `validation` varchar(128) NOT NULL,
  `sort_order` tinyint UNSIGNED NOT NULL,
  `created_at` varchar(31) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int UNSIGNED DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'general',
  `deleted` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3
SQL,
        <<<'SQL'
CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `username` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `last_active` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL,
        <<<'SQL'
CREATE TABLE `user_organizations` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `organization_unit_id` int UNSIGNED NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '1',
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `status` enum('aktif','selesai') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `catatan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `user_positions` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `position_id` int UNSIGNED NOT NULL,
  `organization_unit_id` int UNSIGNED DEFAULT NULL,
  `atasan_user_id` int UNSIGNED DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '1',
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `status` enum('aktif','selesai') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `catatan` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `user_profiles` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `nama_lengkap` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_panggilan` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nomor_pegawai` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nomor_telepon_alternatif` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `foto_profil` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
SQL,
        <<<'SQL'
CREATE TABLE `user_profile_photos` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `file_id` bigint UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
SQL
    ];

    private const ALTER_TABLES = [
        <<<'SQL'
ALTER TABLE `auth_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_refresh_token_hash` (`token_hash`),
  ADD KEY `idx_refresh_family` (`family_id`),
  ADD KEY `idx_refresh_user` (`user_id`),
  ADD KEY `idx_refresh_expiry` (`expires_at`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_auth_groups_name` (`name`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_groups_permissions`
  ADD PRIMARY KEY (`group_id`,`permission_id`),
  ADD KEY `idx_agp_permission_id` (`permission_id`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_groups_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_agu_user_group` (`user_id`,`group`),
  ADD KEY `idx_agu_group_user` (`group`,`user_id`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_identities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `type_secret` (`type`,`secret`),
  ADD KEY `user_id` (`user_id`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_type_identifier` (`id_type`,`identifier`),
  ADD KEY `user_id` (`user_id`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_auth_permissions_name` (`name`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_permissions_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_apu_user_permission` (`user_id`,`permission`),
  ADD KEY `idx_apu_permission_user` (`permission`,`user_id`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_rbac_audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rbac_audit_actor_time` (`actor_user_id`,`created_at`),
  ADD KEY `idx_rbac_audit_target_time` (`target_user_id`,`created_at`),
  ADD KEY `idx_rbac_audit_entity` (`entity_type`,`entity_id`),
  ADD KEY `idx_rbac_audit_action_time` (`action`,`created_at`),
  ADD KEY `idx_rbac_audit_request` (`request_id`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_remember_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `selector` (`selector`),
  ADD KEY `auth_remember_tokens_user_id_foreign` (`user_id`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_token_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_type_identifier` (`id_type`,`identifier`),
  ADD KEY `user_id` (`user_id`)
SQL,
        <<<'SQL'
ALTER TABLE `core_organizations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_core_org_code` (`code`),
  ADD UNIQUE KEY `uq_core_org_slug` (`slug`),
  ADD KEY `idx_core_org_status` (`status`),
  ADD KEY `idx_core_org_deleted` (`deleted_at`)
SQL,
        <<<'SQL'
ALTER TABLE `core_organization_memberships`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_core_org_user` (`organization_id`,`user_id`),
  ADD UNIQUE KEY `uq_core_membership_org_id` (`organization_id`,`id`),
  ADD UNIQUE KEY `uq_core_membership_single_default` (`default_user_id`),
  ADD KEY `idx_core_membership_user_status` (`user_id`,`status`),
  ADD KEY `idx_core_membership_unit` (`unit_id`),
  ADD KEY `idx_core_membership_org_unit` (`organization_id`,`unit_id`)
SQL,
        <<<'SQL'
ALTER TABLE `core_organization_membership_units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_membership_unit` (`membership_id`,`organization_unit_id`),
  ADD UNIQUE KEY `uq_membership_single_default` (`default_membership_id`),
  ADD KEY `idx_membership_units_unit` (`organization_unit_id`),
  ADD KEY `idx_membership_units_default` (`membership_id`,`is_default`),
  ADD KEY `idx_membership_units_org_membership` (`organization_id`,`membership_id`),
  ADD KEY `idx_membership_units_org_unit` (`organization_id`,`organization_unit_id`)
SQL,
        <<<'SQL'
ALTER TABLE `core_organization_units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_core_unit_org_code` (`organization_id`,`code`),
  ADD UNIQUE KEY `uq_core_unit_org_id` (`organization_id`,`id`),
  ADD KEY `idx_core_unit_parent` (`parent_id`),
  ADD KEY `idx_core_unit_org_status` (`organization_id`,`status`),
  ADD KEY `idx_core_unit_org_parent` (`organization_id`,`parent_id`)
SQL,
        <<<'SQL'
ALTER TABLE `developer_recovery_audits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_recovery_audit_actor_time` (`actor_user_id`,`created_at`),
  ADD KEY `idx_recovery_audit_event_time` (`event`,`created_at`)
SQL,
        <<<'SQL'
ALTER TABLE `developer_recovery_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_recovery_user_status_expiry` (`user_id`,`status`,`expires_at`),
  ADD KEY `idx_recovery_totp_counter` (`totp_counter`)
SQL,
        <<<'SQL'
ALTER TABLE `developer_recovery_totp`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_developer_recovery_totp_user` (`user_id`)
SQL,
        <<<'SQL'
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`)
SQL,
        <<<'SQL'
ALTER TABLE `menu_groups`
  ADD PRIMARY KEY (`menu_id`,`group_name`)
SQL,
        <<<'SQL'
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`)
SQL,
        <<<'SQL'
ALTER TABLE `route_registry`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_registry_endpoint` (`endpoint`),
  ADD KEY `idx_route_registry_module` (`module`),
  ADD KEY `idx_route_registry_controller` (`controller`),
  ADD KEY `idx_route_registry_status` (`is_discovered`,`is_routable`,`is_allowed`)
SQL,
        <<<'SQL'
ALTER TABLE `route_registry_menus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_registry_menus_route` (`route_id`)
SQL,
        <<<'SQL'
ALTER TABLE `route_registry_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_registry_permission` (`route_id`,`permission`),
  ADD KEY `idx_route_registry_permission` (`permission`)
SQL,
        <<<'SQL'
ALTER TABLE `route_registry_verbs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_registry_verb` (`route_id`,`http_verb`)
SQL,
        <<<'SQL'
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`,`ip_address`),
  ADD KEY `ci_sessions_timestamp` (`timestamp`),
  ADD KEY `id` (`id`)
SQL,
        <<<'SQL'
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`)
SQL,
        <<<'SQL'
ALTER TABLE `storage_files`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `disk_storage_key` (`disk`,`storage_key`),
  ADD KEY `organization_id` (`organization_id`),
  ADD KEY `uploaded_by` (`uploaded_by`),
  ADD KEY `status` (`status`),
  ADD KEY `checksum` (`checksum`)
SQL,
        <<<'SQL'
ALTER TABLE `storage_file_relations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_relation_active` (`file_id`,`module`,`entity_type`,`entity_id`,`purpose`,`is_active`),
  ADD KEY `file_id` (`file_id`),
  ADD KEY `module_entity_type_entity_id` (`module`,`entity_type`,`entity_id`),
  ADD KEY `purpose` (`purpose`)
SQL,
        <<<'SQL'
ALTER TABLE `tbl_email_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_email_templates_code` (`code`),
  ADD KEY `idx_email_templates_category` (`category`),
  ADD KEY `idx_email_templates_channel_active` (`channel`,`is_active`),
  ADD KEY `idx_email_templates_active` (`is_active`)
SQL,
        <<<'SQL'
ALTER TABLE `tbl_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_settings_scope_name` (`organization_id`,`unit_id`,`name`),
  ADD KEY `updated_by` (`updated_by`),
  ADD KEY `idx_settings_scope` (`organization_id`,`unit_id`,`name`)
SQL,
        <<<'SQL'
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`)
SQL,
        <<<'SQL'
ALTER TABLE `user_organizations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_organizations_user` (`user_id`),
  ADD KEY `idx_user_organizations_unit` (`organization_unit_id`),
  ADD KEY `idx_user_organizations_status` (`status`),
  ADD KEY `idx_user_organizations_period` (`user_id`,`tanggal_mulai`,`tanggal_selesai`)
SQL,
        <<<'SQL'
ALTER TABLE `user_positions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_positions_user` (`user_id`),
  ADD KEY `idx_user_positions_position` (`position_id`),
  ADD KEY `idx_user_positions_unit` (`organization_unit_id`),
  ADD KEY `idx_user_positions_atasan` (`atasan_user_id`),
  ADD KEY `idx_user_positions_status` (`status`),
  ADD KEY `idx_user_positions_period` (`user_id`,`tanggal_mulai`,`tanggal_selesai`)
SQL,
        <<<'SQL'
ALTER TABLE `user_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_profiles_user` (`user_id`),
  ADD UNIQUE KEY `uq_user_profiles_nomor_pegawai` (`nomor_pegawai`)
SQL,
        <<<'SQL'
ALTER TABLE `user_profile_photos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_profile_photos_user_id` (`user_id`)
SQL,
        <<<'SQL'
ALTER TABLE `auth_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21
SQL,
        <<<'SQL'
ALTER TABLE `auth_groups`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5
SQL,
        <<<'SQL'
ALTER TABLE `auth_groups_users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8
SQL,
        <<<'SQL'
ALTER TABLE `auth_identities`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24
SQL,
        <<<'SQL'
ALTER TABLE `auth_logins`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=157
SQL,
        <<<'SQL'
ALTER TABLE `auth_permissions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23
SQL,
        <<<'SQL'
ALTER TABLE `auth_permissions_users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2
SQL,
        <<<'SQL'
ALTER TABLE `auth_rbac_audit_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT
SQL,
        <<<'SQL'
ALTER TABLE `auth_remember_tokens`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT
SQL,
        <<<'SQL'
ALTER TABLE `auth_token_logins`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=655
SQL,
        <<<'SQL'
ALTER TABLE `core_organizations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3
SQL,
        <<<'SQL'
ALTER TABLE `core_organization_memberships`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3
SQL,
        <<<'SQL'
ALTER TABLE `core_organization_membership_units`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5
SQL,
        <<<'SQL'
ALTER TABLE `core_organization_units`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4
SQL,
        <<<'SQL'
ALTER TABLE `developer_recovery_audits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT
SQL,
        <<<'SQL'
ALTER TABLE `developer_recovery_sessions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT
SQL,
        <<<'SQL'
ALTER TABLE `developer_recovery_totp`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT
SQL,
        <<<'SQL'
ALTER TABLE `menus`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=318
SQL,
        <<<'SQL'
ALTER TABLE `migrations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18
SQL,
        <<<'SQL'
ALTER TABLE `route_registry`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=373
SQL,
        <<<'SQL'
ALTER TABLE `route_registry_menus`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14
SQL,
        <<<'SQL'
ALTER TABLE `route_registry_permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=140
SQL,
        <<<'SQL'
ALTER TABLE `route_registry_verbs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170
SQL,
        <<<'SQL'
ALTER TABLE `settings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50
SQL,
        <<<'SQL'
ALTER TABLE `storage_files`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT
SQL,
        <<<'SQL'
ALTER TABLE `storage_file_relations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT
SQL,
        <<<'SQL'
ALTER TABLE `tbl_email_templates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32
SQL,
        <<<'SQL'
ALTER TABLE `tbl_settings`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104
SQL,
        <<<'SQL'
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4
SQL,
        <<<'SQL'
ALTER TABLE `user_organizations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT
SQL,
        <<<'SQL'
ALTER TABLE `user_positions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT
SQL,
        <<<'SQL'
ALTER TABLE `user_profiles`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5
SQL,
        <<<'SQL'
ALTER TABLE `user_profile_photos`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT
SQL,
        <<<'SQL'
ALTER TABLE `auth_groups_permissions`
  ADD CONSTRAINT `fk_agp_group` FOREIGN KEY (`group_id`) REFERENCES `auth_groups` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_agp_permission` FOREIGN KEY (`permission_id`) REFERENCES `auth_permissions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `auth_groups_users`
  ADD CONSTRAINT `auth_groups_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `auth_identities`
  ADD CONSTRAINT `auth_identities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `auth_permissions_users`
  ADD CONSTRAINT `auth_permissions_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `auth_rbac_audit_logs`
  ADD CONSTRAINT `fk_rbac_audit_actor` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rbac_audit_target` FOREIGN KEY (`target_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `auth_remember_tokens`
  ADD CONSTRAINT `auth_remember_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `core_organization_memberships`
  ADD CONSTRAINT `fk_core_memberships_legacy_unit_org` FOREIGN KEY (`organization_id`,`unit_id`) REFERENCES `core_organization_units` (`organization_id`, `id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_core_memberships_organization` FOREIGN KEY (`organization_id`) REFERENCES `core_organizations` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_core_memberships_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `core_organization_membership_units`
  ADD CONSTRAINT `fk_core_membership_units_membership_org` FOREIGN KEY (`organization_id`,`membership_id`) REFERENCES `core_organization_memberships` (`organization_id`, `id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_core_membership_units_unit_org` FOREIGN KEY (`organization_id`,`organization_unit_id`) REFERENCES `core_organization_units` (`organization_id`, `id`) ON DELETE RESTRICT ON UPDATE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `core_organization_units`
  ADD CONSTRAINT `fk_core_units_organization` FOREIGN KEY (`organization_id`) REFERENCES `core_organizations` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_core_units_parent_org` FOREIGN KEY (`organization_id`,`parent_id`) REFERENCES `core_organization_units` (`organization_id`, `id`) ON DELETE RESTRICT ON UPDATE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `menu_groups`
  ADD CONSTRAINT `menu_groups_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `route_registry_menus`
  ADD CONSTRAINT `fk_route_registry_menus_route` FOREIGN KEY (`route_id`) REFERENCES `route_registry` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `route_registry_permissions`
  ADD CONSTRAINT `fk_route_registry_permissions_route` FOREIGN KEY (`route_id`) REFERENCES `route_registry` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `route_registry_verbs`
  ADD CONSTRAINT `fk_route_registry_verbs_route` FOREIGN KEY (`route_id`) REFERENCES `route_registry` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
SQL,
        <<<'SQL'
ALTER TABLE `user_profiles`
  ADD CONSTRAINT `fk_user_profiles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
SQL
    ];

    public function up(): void
    {
        foreach (self::TABLES as $table) {
            if ($this->db->tableExists($table)) {
                throw new RuntimeException(
                    'Baseline migration requires an empty database. Existing table found: ' . $table
                );
            }
        }

        foreach (self::CREATE_TABLES as $sql) {
            $this->db->query($sql);
        }

        foreach (self::ALTER_TABLES as $sql) {
            $this->db->query($sql);
        }
    }

    public function down(): void
    {
        $this->db->query('SET FOREIGN_KEY_CHECKS = 0');

        try {
            foreach (array_reverse(self::TABLES) as $table) {
                $this->db->query('DROP TABLE IF EXISTS ' . $this->db->protectIdentifiers($table));
            }
        } finally {
            $this->db->query('SET FOREIGN_KEY_CHECKS = 1');
        }
    }
}
