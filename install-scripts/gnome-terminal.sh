#!/bin/bash

gnome_color () {
  AA=${1:1:2}
  BB=${1:3:2}
  CC=${1:5:2}

  echo "#${AA}${AA}${BB}${BB}${CC}${CC}"
}

rgb_color() {
  hexinput=$(echo $1 | cut -c2-7 | tr '[:lower:]' '[:upper:]')  # uppercase
  a=$(echo $hexinput | cut -c-2)
  b=$(echo $hexinput | cut -c3-4)
  c=$(echo $hexinput | cut -c5-6)

  r=$(echo "ibase=16; $a" | bc)
  g=$(echo "ibase=16; $b" | bc)
  b=$(echo "ibase=16; $c" | bc)

  echo "rgb(${r}, ${g}, ${b})"
}

set_palette_dark() {
  COLOR_01=$(rgb_color "#282C34")              # HOST
  COLOR_02=$(rgb_color "#E06C75")           # SYNTAX_STRING
  COLOR_03=$(rgb_color "#98C379")           # COMMAND
  COLOR_04=$(rgb_color "#E5C07B")           # COMMAND_COLOR2
  COLOR_05=$(rgb_color "#61AFEF")           # PATH
  COLOR_06=$(rgb_color "#BE5046")           # SYNTAX_VAR
  COLOR_07=$(rgb_color "#56B6C2")           # PROMPT
  COLOR_08=$(rgb_color "#C678DD")           #

  COLOR_09=$(rgb_color "#393E48")           #
  COLOR_10=$(rgb_color "#D19A66")           # COMMAND_ERROR
  COLOR_11=$(rgb_color "#56B6C2")           # EXEC
  COLOR_12=$(rgb_color "#E5C07B")           #
  COLOR_13=$(rgb_color "#BE5046")           # FOLDER
  COLOR_14=$(rgb_color "#f79ce0")           #
  COLOR_15=$(rgb_color "#56B6C2")           #
  COLOR_16=$(rgb_color "#ABB2BF")           #

  BACKGROUND_COLOR=$(gnome_color '#282C34')
  FOREGROUND_COLOR=$(gnome_color '#979EAB')   # Text
  CURSOR_COLOR=$(gnome_color '#C678DD') # Cursor
}

set_palette_light() {
  COLOR_01=$(rgb_color "#383A42")              # HOST
  COLOR_02=$(rgb_color "#E45649")           # SYNTAX_STRING
  COLOR_03=$(rgb_color "#50A14F")           # COMMAND
  COLOR_04=$(rgb_color "#986801")           # COMMAND_COLOR2
  COLOR_05=$(rgb_color "#4078F2")           # PATH
  COLOR_06=$(rgb_color "#A626A4")           # SYNTAX_VAR
  COLOR_07=$(rgb_color "#0184BC")           # PROMPT
  COLOR_08=$(rgb_color "#CDCED1")           #

  COLOR_09=$(rgb_color "#696C77")           #
  COLOR_10=$(rgb_color "#CA1243")           # COMMAND_ERROR
  COLOR_11=$(rgb_color "#50A14F")           # EXEC
  COLOR_12=$(rgb_color "#C18401")           #
  COLOR_13=$(rgb_color "#A626A4")           # FOLDER
  COLOR_14=$(rgb_color "#0184BC")           #
  COLOR_15=$(rgb_color "#4078F2")           #
  COLOR_16=$(rgb_color "#FAFAFA")           #

  BACKGROUND_COLOR=$(gnome_color '#FAFAFA')
  FOREGROUND_COLOR=$(gnome_color '#383A42')   # Text
  CURSOR_COLOR=$(gnome_color '#A626A4') # Cursor
}

gnomeVersion="$(expr "$(gnome-terminal --version)" : '.* (.*[.].*[.].*)$')"
dircolors_checked=false

profiles_path=/org/gnome/terminal/legacy/profiles:

set_theme() {
  profile="$1"
  profile_path=$profiles_path/$profile

  dconf write $profile_path/palette "['${COLOR_01}', '${COLOR_02}', '${COLOR_03}', '${COLOR_04}', '${COLOR_05}', '${COLOR_06}', '${COLOR_07}', '${COLOR_08}', '${COLOR_09}', '${COLOR_10}', '${COLOR_11}', '${COLOR_12}', '${COLOR_13}', '${COLOR_14}', '${COLOR_15}', '${COLOR_16}']"

  # set foreground, background and highlight color
  # dconf write $profile_path/bold-color "'$SOME_COLOR'"
  dconf write $profile_path/background-color "'$BACKGROUND_COLOR'"
  dconf write $profile_path/foreground-color "'$FOREGROUND_COLOR'"

  # make sure the profile is set to not use theme colors
  dconf write $profile_path/use-theme-colors "false"

  # set highlighted color to be different from foreground color
  dconf write $profile_path/bold-color-same-as-fg "true"
}

create_new_profile() {
    local profile_ids=($(dconf list $profiles_path/ | grep ^: |\
                        sed 's/\///g' | sed 's/://g'))
    local profile_name="$1"
    local profile_ids_old="$(dconf read "$profiles_path"/list | tr -d "]")"
    local profile_id="$(uuidgen)"

    [ -z "$profile_ids_old" ] && local profile_ids_old="["  # if there's no `list` key
    [ ${#profile_ids[@]} -gt 0 ] && local delimiter=,  # if the list is empty
    dconf write $profiles_path/list \
        "${profile_ids_old}${delimiter} '$profile_id']"
    dconf write "$profiles_path/:$profile_id"/visible-name "'$profile_name'"
    echo $profile_id
}

get_uuid() {
  profiles=($(dconf list $profiles_path/ | grep ^: | sed 's/\///g'))
  # Print the UUID linked to the profile name sent in parameter
  local profile_name=$1
  for i in ${!profiles[*]}
    do
      if [[ "$(dconf read $profiles_path/${profiles[i]}/visible-name)" == "'$profile_name'" ]]
        then echo "${profiles[i]}"
        return 0
      fi
    done
}

install() {
  local profile_name="$1"
  if [[ "$profile_name" =~ [Ll]ight$ ]]
  then
    set_palette_light
  else
    set_palette_dark
  fi
  local profile=$(get_uuid "$profile_name")
  if [ -z "$profile" ]
  then
    create_new_profile "$profile_name"
  fi

  profile=$(get_uuid "$profile_name")

  set_theme "$profile"
}

if [ -z "$1" ]
then
  install "one_dark"
  install "one_light"
else
  install "$1"
fi
