#########################################################################
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# The Free Software Foundation; version 3 of the License.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
# Copyright @ 2008 Astfin <mark@astfin.org>
# Primary Authors: mark@astfin.org, pawel@astfin.org
#########################################################################

##########################################
# uClinux-dist package for Astfin.org
##########################################

UCLINUX_KERNEL_SRC=$(BUILD_DIR)/uClinux-dist-2008R1-RC8/linux-2.6.x
UCLINUX_SOURCE=uClinux-dist-2008R1-RC8.tar.bz2
UCLINUX_SITE=http://blackfin.uclinux.org/gf/download/frsrelease/378/4237
UCLINUX_UNZIP=bzcat
UCLINUX_HOME=$(BUILD_DIR)/uClinux-dist-2008R1-RC8
TOOLCHAIN_BUILD=$(BASE_DIR)/toolchain
VARIABLE_CONFIG_FILE=$(BUILD_DIR)/config_tmp
LIBS_CONFIG=$(BUILD_DIR)/uClinux-dist-2008R1-RC8/config/.config
ifeq ($(strip $(ASTFIN_IP04)),y)
ASTFIN_ANALOG=y
endif
ifeq ($(strip $(ASTFIN_IP01)),y)
ASTFIN_ANALOG=y
endif
ifeq ($(strip $(ASTFIN_FX08)),y)
ASTFIN_ANALOG=y
endif

################################################
# uClinux Dep....
################################################


UCLINUX_CONFIG_FILE=$(subst ",, $(strip $(ASTFIN_PACKAGE_UCLINUX_CONFIG)))#"

$(DL_DIR)/$(UCLINUX_SOURCE):
	$(WGET) -P $(DL_DIR) $(UCLINUX_SITE)/$(UCLINUX_SOURCE)

uClinux-source: $(DL_DIR)/$(UCLINUX_SOURCE) $(UCLINUX_CONFIG_FILE)

#---------------------------------------------------------------------------
#                              .unpacked Target
#---------------------------------------------------------------------------

$(UCLINUX_DIR)/.unpacked: $(DL_DIR)/$(UCLINUX_SOURCE)
	tar xjf $(DL_DIR)/$(UCLINUX_SOURCE) -C $(BUILD_DIR);
	rm -rf $(UCLINUX_HOME)/user/mtd-utils/Makefile
	ln -sf $(SOURCES_DIR)/mtd-utils/Makefile $(UCLINUX_HOME)/user/mtd-utils/
	ln -sf $(SOURCES_DIR)/mtd-utils/flashcp.c $(UCLINUX_HOME)/user/mtd-utils/
	ln -sf $(SOURCES_DIR)/mtd-utils/flash_erase.c $(UCLINUX_HOME)/user/mtd-utils/
	ln -sf $(SOURCES_DIR)/mtd-utils/nanddump.c $(UCLINUX_HOME)/user/mtd-utils/
	ln -sf $(SOURCES_DIR)/mtd-utils/nandwrite.c $(UCLINUX_HOME)/user/mtd-utils/
	


ifeq ($(strip $(ASTFIN_PR1_APPLIANCE)),y)
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/PR1-APPLIANCE/pre_config/mem.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/PR1-APPLIANCE/pre_config/flash.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/PR1-APPLIANCE/pre_config/Kconfig_arch.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/PR1-APPLIANCE/pre_config/boards.patch
	cp -f package/uClinux-dist/vendors/uCpbx/PR1-APPLIANCE/pre_config/Kconfig $(UCLINUX_KERNEL_SRC)/arch/blackfin/Kconfig

endif

ifeq ($(strip $(ASTFIN_IP04)),y)
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/Rowetel/IP04/pre_config/ip04.patch
endif

ifeq ($(strip $(ASTFIN_IP01)),y)
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/Rowetel/IP04/pre_config/ip04.patch
endif


ifeq ($(strip $(ASTFIN_FX08)),y)
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/FX08/pre_config/fx08.patch
endif

ifeq ($(strip $(ASTFIN_STAMP537)),y)
endif
ifeq ($(strip $(ASTFIN_BR4_APPLIANCE)),y)
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/BR4-APPLIANCE/pre_config/mem.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/BR4-APPLIANCE/pre_config/flash.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/BR4-APPLIANCE/pre_config/Kconfig_arch.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/BR4-APPLIANCE/pre_config/boards.patch
	cp -f package/uClinux-dist/vendors/uCpbx/BR4-APPLIANCE/pre_config/Kconfig $(UCLINUX_KERNEL_SRC)/arch/blackfin/Kconfig
endif

ifeq ($(strip $(ASTFIN_TL_2XS)),y)
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/TL_2XS/pre_config/mem.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/TL_2XS/pre_config/flash.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/TL_2XS/pre_config/Kconfig_arch.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/vendors/uCpbx/TL_2XS/pre_config/boards.patch
endif

	patch -d $(UCLINUX_DIR) -u -p1 < package/uClinux-dist/common/gsm.patch
	patch -d $(UCLINUX_DIR) -u -p0 < package/uClinux-dist/common/mkuclinux.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/common/dropbear.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/common/libbfgdots.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/common/i2c.patch
	patch -d $(UCLINUX_DIR) -p1 < package/uClinux-dist/common/u-boot-tools.patch

	touch $(UCLINUX_DIR)/.unpacked


#---------------------------------------------------------------------------
#                              .configured Target
#---------------------------------------------------------------------------

$(UCLINUX_DIR)/.configured: $(UCLINUX_DIR)/.unpacked

ifeq ($(strip $(ASTFIN_ANALOG)),y)
	echo "No need to do anything for analog boxes...."
else
ifeq ($(strip $(ASTFIN_CPU_REV_3)),y)
	echo "CONFIG_BF_REV_0_3=y" > $(VARIABLE_CONFIG_FILE)
endif
ifeq ($(strip $(ASTFIN_CPU_REV_2)),y)
	echo "CONFIG_BF_REV_0_2=y" > $(VARIABLE_CONFIG_FILE)
endif
ifeq ($(strip $(ASTFIN_SDRAM_128)),y)
	echo "CONFIG_MEM_MT48LC64M8A2_75=y" >> $(VARIABLE_CONFIG_FILE)
	echo "CONFIG_MEM_SIZE=128" >> $(VARIABLE_CONFIG_FILE)
	echo "CONFIG_MEM_ADD_WIDTH=11" >> $(VARIABLE_CONFIG_FILE)
endif
ifeq ($(strip $(ASTFIN_SDRAM_64)),y)
	echo "CONFIG_MEM_SIZE=64" >> $(VARIABLE_CONFIG_FILE)
	echo "CONFIG_MEM_ADD_WIDTH=10" >> $(VARIABLE_CONFIG_FILE)
ifeq ($(strip $(ASTFIN_CAS_3)),y)
	echo "CONFIG_MEM_MT48LC32M8A2_75=y" >> $(VARIABLE_CONFIG_FILE)
endif
ifeq ($(strip $(ASTFIN_CAS_2)),y)
	echo "CONFIG_MEM_MT48LC32M8A2_7E=y" >> $(VARIABLE_CONFIG_FILE)
endif
endif
ifeq ($(strip $(ASTFIN_NAND_256MB)),y)
	echo "CONFIG_BFIN_NAND_SIZE=0x10000000" >> $(VARIABLE_CONFIG_FILE)
endif
ifeq ($(strip $(ASTFIN_NAND_1GB)),y)
	echo "CONFIG_BFIN_NAND_SIZE=0x40000000" >> $(VARIABLE_CONFIG_FILE)
endif
endif

ifeq ($(strip $(ASTFIN_STAMP537)),y)
	cp -af package/uClinux-dist/vendors/AnalogDevices/BF537-STAMP/* $(UCLINUX_DIR)/vendors/AnalogDevices/BF537-STAMP/
	rm $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/BF537-STAMP_defconfig
	ln -sf $(UCLINUX_DIR)/vendors/AnalogDevices/BF537-STAMP/config.linux-2.6.x $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/BF537-STAMP_defconfig
	$(MAKE) -C $(UCLINUX_DIR) AnalogDevices/BF537-STAMP_config

endif

ifeq ($(strip $(ASTFIN_PR1_APPLIANCE)),y)
	mkdir -p $(UCLINUX_DIR)/vendors/uCpbx/PR1-APPLIANCE/
	cp -af package/uClinux-dist/vendors/uCpbx/PR1-APPLIANCE/* $(UCLINUX_DIR)/vendors/uCpbx/PR1-APPLIANCE
	cat $(VARIABLE_CONFIG_FILE) >> $(UCLINUX_DIR)/vendors/uCpbx/PR1-APPLIANCE/config.linux-2.6.x
	cp -af package/uClinux-dist/vendors/uCpbx/PR1-APPLIANCE/pre_config/pr1_appliance.c $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/mach-bf537/boards
	ln -sf $(UCLINUX_DIR)/vendors/uCpbx/PR1-APPLIANCE/config.linux-2.6.x $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/PR1-APPLIANCE_defconfig
	cp -af package/uClinux-dist/common/vendor.mak $(UCLINUX_DIR)/vendors/uCpbx
	$(MAKE) -C $(UCLINUX_DIR) uCpbx/PR1-APPLIANCE_config
endif

ifeq ($(strip $(ASTFIN_IP04)),y)
	mkdir -p $(UCLINUX_DIR)/vendors/Rowetel/IP04/
	cp -af package/uClinux-dist/vendors/Rowetel/IP04/* $(UCLINUX_DIR)/vendors/Rowetel/IP04
	cp -af package/uClinux-dist/vendors/Rowetel/IP04/pre_config/ip0x.c $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/mach-bf533/boards
	cp -af package/uClinux-dist/vendors/Rowetel/IP04/config.linux-2.6.x $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/IP04_defconfig
	cp -af package/uClinux-dist/common/vendor.mak $(UCLINUX_DIR)/vendors/Rowetel

ifeq ($(strip $(ASTFIN_PACKAGE_ASTERISK_G729)),y)
	if egrep "^CONFIG_BF532=y" $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/IP04_defconfig > /dev/null; then \
		echo "Compiling with G729 support,  ADSP-BF533 will be set..."; \
		sed -i -e "s/^CONFIG_BF532=y/CONFIG_BF533=y/" $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/IP04_defconfig; \
		sed -i -e "s/^# CONFIG_BF533 is not set/# CONFIG_BF532 is not set/" $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/IP04_defconfig; \
		sed -i -e "s/^CONFIG_BF532=y/CONFIG_BF533=y/" $(UCLINUX_DIR)/vendors/Rowetel/IP04/config.linux-2.6.x; \
		sed -i -e "s/^# CONFIG_BF533 is not set/# CONFIG_BF532 is not set/" $(UCLINUX_DIR)/vendors/Rowetel/IP04/config.linux-2.6.x; \
	fi
endif
	$(MAKE) -C $(UCLINUX_DIR) Rowetel/IP04_config
endif
ifeq ($(strip $(ASTFIN_IP01)),y)
	mkdir -p $(UCLINUX_DIR)/vendors/Rowetel/IP01/
	cp -af package/uClinux-dist/vendors/Rowetel/IP01/* $(UCLINUX_DIR)/vendors/Rowetel/IP01
	cp -af package/uClinux-dist/vendors/Rowetel/IP01/pre_config/ip0x.c $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/mach-bf533/boards
	cp -af package/uClinux-dist/vendors/Rowetel/IP01/config.linux-2.6.x $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/IP01_defconfig
	cp -af package/uClinux-dist/common/vendor.mak $(UCLINUX_DIR)/vendors/Rowetel
	$(MAKE) -C $(UCLINUX_DIR) Rowetel/IP01_config
endif

ifeq ($(strip $(ASTFIN_FX08)),y)
	mkdir -p $(UCLINUX_DIR)/vendors/uCpbx/FX08/
	cp -af package/uClinux-dist/vendors/uCpbx/FX08/* $(UCLINUX_DIR)/vendors/uCpbx/FX08
	cp -af package/uClinux-dist/vendors/uCpbx/FX08/pre_config/fx0x.c $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/mach-bf533/boards
	cp -af package/uClinux-dist/vendors/uCpbx/FX08/config.linux-2.6.x $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/FX08_defconfig
	cp -af package/uClinux-dist/common/vendor.mak $(UCLINUX_DIR)/vendors/uCpbx
	$(MAKE) -C $(UCLINUX_DIR) uCpbx/FX08_config
endif

ifeq ($(strip $(ASTFIN_BR4_APPLIANCE)),y)
	mkdir -p $(UCLINUX_DIR)/vendors/uCpbx/BR4-APPLIANCE
	cp -af package/uClinux-dist/vendors/uCpbx/BR4-APPLIANCE/* $(UCLINUX_DIR)/vendors/uCpbx/BR4-APPLIANCE
	cat $(VARIABLE_CONFIG_FILE) >> $(UCLINUX_DIR)/vendors/uCpbx/BR4-APPLIANCE/config.linux-2.6.x
	cp -af package/uClinux-dist/vendors/uCpbx/BR4-APPLIANCE/pre_config/br4_appliance.c $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/mach-bf537/boards
	ln -sf $(SOURCES_DIR)/i2c-pca9539.h $(UCLINUX_DIR)/linux-2.6.x/include/linux/
	ln -sf $(UCLINUX_DIR)/vendors/uCpbx/BR4-APPLIANCE/config.linux-2.6.x $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/BR4-APPLIANCE_defconfig
	cp -af package/uClinux-dist/common/vendor.mak $(UCLINUX_DIR)/vendors/uCpbx
	$(MAKE) -C $(UCLINUX_DIR) uCpbx/BR4-APPLIANCE_config
endif

ifeq ($(strip $(ASTFIN_TL_2XS)),y)
	mkdir -p $(UCLINUX_DIR)/vendors/uCpbx/TL_2XS/
	cp -af package/uClinux-dist/vendors/uCpbx/TL_2XS/* $(UCLINUX_DIR)/vendors/uCpbx/TL_2XS
	cat $(VARIABLE_CONFIG_FILE) >> $(UCLINUX_DIR)/vendors/uCpbx/TL_2XS/config.linux-2.6.x
	cp -af package/uClinux-dist/vendors/uCpbx/TL_2XS/pre_config/tl_2xs.c $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/mach-bf537/boards
	cp -af package/uClinux-dist/vendors/uCpbx/TL_2XS/pre_config/leds.c $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/mach-bf537/boards
	ln -sf $(UCLINUX_DIR)/vendors/uCpbx/TL_2XS/config.linux-2.6.x $(UCLINUX_DIR)/linux-2.6.x/arch/blackfin/configs/TL_2XS_defconfig
	cp -af package/uClinux-dist/common/vendor.mak $(UCLINUX_DIR)/vendors/uCpbx
	$(MAKE) -C $(UCLINUX_DIR) uCpbx/TL_2XS_config
endif


ifeq ($(strip $(ASTFIN_PACKAGE_ASTERISK_G729)),y)
	if egrep "^# CONFIG_LIB_LIBBFGDOTS_FORCE is not set" $(LIBS_CONFIG) > /dev/null; then \
        	echo "LIBBFGDOTS has been enabled..."; \
                sed -i -e "s/^# CONFIG_LIB_LIBBFGDOTS_FORCE is not set/CONFIG_LIB_LIBBFGDOTS_FORCE=y/" $(LIBS_CONFIG); \
	fi
else
	sed -i -e "s/^CONFIG_LIB_LIBBFGDOTS_FORCE=y/# CONFIG_LIB_LIBBFGDOTS_FORCE is not set/" $(LIBS_CONFIG)
endif
	touch $(UCLINUX_DIR)/.configured

#---------------------------------------------------------------------------
#                              uClinux Target
#---------------------------------------------------------------------------

uClinux: $(UCLINUX_DEP) $(UCLINUX_DIR)/.configured
ifeq ($(strip $(ASTFIN_TARGET_CUSTOM)),y)
	-$(MAKE) -C $(UCLINUX_DIR) ROMFSDIR=$(TARGET_DIR) menuconfig
endif
	$(MAKE) -C $(UCLINUX_DIR) ROMFSDIR=$(TARGET_DIR)
	cp -af $(SOURCES_DIR)/groups $(TARGET_DIR)/bin

uClinux-unpacked: $(UCLINUX_DIR)/.unpacked
	@echo "---- uClinux Unpacked ------"

uClinux-configure: $(UCLINUX_DIR)/.configured
	@echo "------ uClinux Configure -------"

uClinux-clean:
	@echo "------ uClinux Make clean -------"
	 -$(MAKE) -C $(UCLINUX_DIR) clean

uClinux-config: $(UCLINUX_DIR)/.configured
	$(MAKE) -C $(UCLINUX_DIR) menuconfig

uClinux-dirclean:
	rm -rf $(UCLINUX_DIR)
