set(DEPENDENT_MP_BIN2HEXpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef "c:/Program Files/Microchip/xc32/v5.00/bin/xc32-bin2hex.exe")
set(DEPENDENT_DEPENDENT_TARGET_ELFpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef ${CMAKE_CURRENT_LIST_DIR}/../../../../out/pic32cmpl10-cnano-rtc-alarm-vscode-harmony/default.elf)
set(DEPENDENT_TARGET_DIRpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef ${CMAKE_CURRENT_LIST_DIR}/../../../../out/pic32cmpl10-cnano-rtc-alarm-vscode-harmony)
set(DEPENDENT_BYPRODUCTSpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef ${DEPENDENT_TARGET_DIRpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef}/${sourceFileNamepic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef}.c)
add_custom_command(
    OUTPUT ${DEPENDENT_TARGET_DIRpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef}/${sourceFileNamepic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef}.c
    COMMAND ${DEPENDENT_MP_BIN2HEXpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef} --image ${DEPENDENT_DEPENDENT_TARGET_ELFpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef} --image-generated-c ${sourceFileNamepic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef}.c --image-generated-h ${sourceFileNamepic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef}.h --image-copy-mode ${modepic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef} --image-offset ${addresspic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef} 
    WORKING_DIRECTORY ${DEPENDENT_TARGET_DIRpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef}
    DEPENDS ${DEPENDENT_DEPENDENT_TARGET_ELFpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef})
add_custom_target(
    dependent_produced_source_artifactpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef 
    DEPENDS ${DEPENDENT_TARGET_DIRpic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef}/${sourceFileNamepic32cmpl10_cnano_rtc_alarm_vscode_harmony_default_oJQLnOef}.c
    )
