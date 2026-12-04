# Inherit mobile mini common Lineage stuff
$(call inherit-product, vendor/custom/config/common_mobile_mini.mk)

# Inherit tablet common Lineage stuff
$(call inherit-product, vendor/custom/config/tablet.mk)

$(call inherit-product, vendor/custom/config/telephony.mk)
