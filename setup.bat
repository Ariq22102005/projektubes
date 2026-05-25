@echo off

mkdir lib\app\routes
mkdir lib\app\bindings
mkdir lib\app\theme

mkdir lib\core\constants
mkdir lib\core\errors
mkdir lib\core\network
mkdir lib\core\services
mkdir lib\core\utils
mkdir lib\core\extensions

mkdir lib\data\datasources\remote
mkdir lib\data\datasources\local
mkdir lib\data\models
mkdir lib\data\repositories

mkdir lib\domain\entities
mkdir lib\domain\repositories
mkdir lib\domain\usecases\auth
mkdir lib\domain\usecases\mission
mkdir lib\domain\usecases\user
mkdir lib\domain\usecases\external

mkdir lib\presentation\splash

mkdir lib\presentation\auth\login
mkdir lib\presentation\auth\register
mkdir lib\presentation\auth\forgot_password

mkdir lib\presentation\main_wrapper

mkdir lib\presentation\dashboard\widgets

mkdir lib\presentation\missions\mission_list
mkdir lib\presentation\missions\mission_detail
mkdir lib\presentation\missions\add_edit_mission
mkdir lib\presentation\missions\widgets

mkdir lib\presentation\external\external_list
mkdir lib\presentation\external\external_webview
mkdir lib\presentation\external\widgets

mkdir lib\presentation\skill_tree\widgets

mkdir lib\presentation\profile\widgets

mkdir lib\presentation\notifications

mkdir lib\presentation\shared\widgets
mkdir lib\presentation\shared\dialogs

mkdir assets\animations
mkdir assets\fonts
mkdir assets\images\avatars
mkdir assets\images\rank_badges
mkdir assets\images\backgrounds
mkdir assets\icons

echo Struktur project berhasil dibuat!
pause