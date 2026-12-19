Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640696;
	b=rfIjkXThGRX7++XkglwZ7QAKOE5JJAOC19BSkc499yc+z/zL+24TkMTBxvRFzSTRVGEE
	 cSUOFz8Gnk8Xm8mPH1mKAfqQ+PVvr6MiKYAaXa2cFv+vGFq27VPI5TdmTmhS+pbXYuWGQ
	 nYEhxCwQEQRzD3uatajeHK/XhR1eKX5EvFm7m9ctnPmcAMVq7IxDiJcRqtpZT7dbK4Rd3
	 f1YJNgTcevimtJL8DdX2fowqD1MPXEiXFkRQUGufCz26daAphfjwJ5rre+9M6j6Vq1nVG
	 ut/xm7IyDdARok/Z9ZU4OuObE9Qd9UApj2rhJWPM3XMBVTYPXK7/8zORQHTHD1v/6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=I+U9/+m7QjDmrK4nfyZpQv4kUQwe+v3jPgeSZnq8uF4=;
	b=kxX18FyBW6AEGs3un1SWOlMRFl5gQmZ5E/rqu/1N3TY67tlfjEE5fitt5ExV+PsjWurm
	 PvgjITSV/p9SrgLWeiv6iM3wLwtr1ZJ+Drk0VFF4xkDrst4AjIOpnHdZgs0jvDrOMlRKi
	 2Ynpz6AX4ynb2GJfXVRWh1R+82BTqqW+U4w4N59DZKV8XCyR6DFJn4eKPga6nJuq94LmU
	 eQLSSL59gyFirGkeQFK4AWo3qp34+FKcYYXnP0TIl33T67JO4LK7aLSQjE6UmGwolVckX
	 HWOyi4lAdDQ59JbF9SMHHLJNq6yD6yZod3Xd8GzxndaFVgkO4MowE/itFzPMGLN65BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pTmouU9v;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4E6606A32D
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 00:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D4E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pTmouU9v
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-864d8135184so1429586a34.2
        for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 16:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797640693; x=1798245493; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I+U9/+m7QjDmrK4nfyZpQv4kUQwe+v3jPgeSZnq8uF4=;
        b=pTmouU9vHmbkxMkHCgPyQ4ctiTlHE5Xc40FSDJcds1DQ2e9hFqaHa/FudJ2+DaNbzr
         k9nJUR3VuqeQLNKusRIdbu64FHgfqoYph0LzMsftgthlJko1v7rO8xlx73eDP7tGRVrI
         3846jUra6w5QrUdmyl0hJlPTVE7PCklDCeYEMIcZ/KP/tqa9PoKRsS/J7AbglSBllnI+
         JLnTO5ow0U5HAL16ZQVWfm3Md7DzrJvJiUU0H6yc5vvRUr8G1F4tZyFgegofFSxUF+jk
         BwOLzELKQasnIsgtiTzRvlVllnJHcPrgFuS5kaN7LfTWyhmQ1c/uK5DIdZcqkQfPA303
         LcjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640693; x=1798245493;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=I+U9/+m7QjDmrK4nfyZpQv4kUQwe+v3jPgeSZnq8uF4=;
        b=ID6LN8yWfGpO44T1AWbqGe/MhkJPhzc38luXMn/nCV1AuflUwcFOarbFGJGX3uMg7L
         AS7N5AvcNizgbba0GPbKGSD0HPQyKExgGjgIhJhQp2q+DI63vfBEEt2sJmZQw3gsBXls
         6oSWdQ3z+gDPb1wSov6lI0x5MLIf6ylJoIqLKtIqFeBWzYlA5z6iqvRvh+I4u2IW12BB
         ri/BPnqrgN8uUKMD63QBDfWAh7M6Kl+L/MhcFy6ezDpeip/QxvIyiCGuNlmetc5fNYJG
         6G4doyNO5qIUMZWdA1GqJi2cGaACEHTfuBOabRt8x9t5bjqR7lojiPKSBYw1JmG7JPHg
         6SbQ==
X-Gm-Message-State: AB4q+uF9Mgxq3IDcHKSTPlneyaTGHrLzczJwBnRdvT4OU5vYS+v/yyBc
	We0hI52p0QiZoiXK7REojwc1QSQVCY+QYk9FPm83YWBGiZXiHKEFhoVzZwMPamVT290=
X-Gm-Gg: AZFdTZcoU2xsGKLSQlrzlIC3rThkj95JyEv7NKYTvaSmdpybzYqSzmhi5VLFiOdM1XR
	Orb2NNLPVbbZuthQzpM/2PCZLHzefsP6RKS2mEwc7u5kPecUKLsTsu0mg541pDFeXoifQam873P
	0tf5UUV3sWhLx/O1j1UkNE1pCL3jbnrvu7SewCONgpLMCqGGcj7ofnRRifNE2xpRlvha51pArrz
	7dLOLqeIj48294To6H/aMvE/Svrh6DSqYWWq96stYc9WRqtMkeOvA/1EbPsuzPFsei+IsKHN1XT
	RpLzziCVuSR51sJwJzSaGf+TzAZH5Yk25J0cg/frrkmUTEerXpom5a+eOvb2UiZjBXVmvfzTKg/
	l4dibSKsH2XZanmhGxV57lu2QZkIsvT5wtl9LA9diPMiRiQ/9TMRyn9RQVKVD8KFQ9bKey1d0Vk
	w+Fd+EO0BIXIvRXWG+jGjy3XhQ4hIlkKY1iOBxWuJ4cSFw/xGm4CdHkOLTGqxgM8JPskVxb2t8S
	MhhY+cPjJJsxTwH5AuSLP+SQz5vAf7pdxfrqN+59rU+jBehdH71F131UEwcUBTheKBvJ7OetMkK
	z4EAAwsDYPCbJ6vfEkY0JesnZw3Z+ULUANFlNdcpV8eBkEBO9+2dgzM=
X-Received: by 2002:a05:6808:4f06:b0:4f5:e12:b47c with SMTP id 5614622812f47-58542f1d9e0mr288744b6e.48.1797640693269;
        Fri, 18 Dec 2026 16:38:13 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:acae:9385:7eab:d88e])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58566e1103csm55410b6e.17.2026.12.18.16.38.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:38:11 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 18 Dec 2026 18:37:56 -0600
Subject: [PATCH] platform/x86: intel: wmi: Add NUC LED driver
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nuc-led-v1-1-ea49c5eb1174@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqAIBCF4VeJWSfoEN1eJVqUTjURFloRSO+e1
 fKD/5wAnhyThzoJ4Ohkz6uNUGkCeursSIJNNKDEXKEqhT20WMgINNQVCitZZD3EenM08PU9Ne1
 vf/Qz6f2dw30/VVTHBGsAAAA=
X-Change-ID: 20261218-nuc-led-2dea7129074b
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, David Lechner <dlechner@baylibre.com>, 
 Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-leds@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=29579;
 i=dlechner@baylibre.com; h=from:subject:message-id;
 bh=juvBlkQ6qfULOSfm28uopaItAna/vPVjtsk7jE1RvJA=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrJdHshyx+JhUSxlpvb4L228XivxQ6JrC5wxkM1
 gOJ0Lrl/RSJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayXR7AAKCRDCzCAB/wGP
 wNJsB/4rPUbAfOwhC5pspHoQg16sajDGIZ8n3lFP8JqpXkZiCKQTBenTmuDIOucOkgfZweucR4n
 kxzClq5F6pR2I6H9CepKQIprJSooCn4+7kpd9WGPSx1YwCQ3aa5wTs8r1+sxL22KxxVZ3dCRvoF
 GQ8MMCVDpbLxwwLSgcGmufQSuIQ4uut5/K5snVObE4DVcpLXHFdUhBpmvVEcByty2Irerht0byk
 I+5/zgxt/QN75JetUokPf4KanKV/pFXETeJJGOBGUjoRWKalKkdrzMJvUcZTWPjOLzXNBPH+A94
 FtReucxkz++uvfqnJ7VjyyUUTetnYCjouo9GKfLwR5pKQ1oM
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Add a driver for the power button LED and the ring LED of the Intel NUC
Kit NUC6CAY, which the firmware lets the OS control through WMI when an
LED is set to "SW control" in the BIOS setup.

Both LEDs are registered as multicolor LEDs with on/off channels: blue
and amber for the power button LED, red, green and blue for the ring LED,
mapped to the colors the firmware can show. The firmware's blink rates
are used for blink_set, and its fades are offered as a hw_pattern.

The firmware rejects every command for an LED that isn't in "SW control",
so only the LEDs that answer at probe are registered. It also keeps each
LED's setting through reboots and while the system is off, so the driver
reads the setting at probe and doesn't turn the LEDs off when it is
removed.

Other NUCs use the same WMI GUID with a different interface, and the
firmware's replies can't tell them apart, so the driver only binds on
boards matched by DMI.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
The Intel NUC6CAY has a power button LED and a ring LED that can be
controlled via WMI once they are set to "SW control" in the BIOS setup.
This adds a driver for them using the LED class, including the hardware
blink and fade modes.

There was an attempt at this back in 2021 [1], but it used a custom sysfs
interface and wasn't merged. This one starts over and sticks to the
standard LED ABI.

Tested on a NUC6CAY.

[1]: https://lore.kernel.org/all/cover.1621349813.git.mchehab+huawei@kernel.org/
---
 Documentation/leds/index.rst                    |   1 +
 Documentation/leds/leds-intel-wmi-nuc.rst       |  66 +++
 Documentation/wmi/devices/intel-wmi-nuc-led.rst | 142 ++++++
 MAINTAINERS                                     |   9 +
 drivers/platform/x86/intel/wmi/Kconfig          |  13 +
 drivers/platform/x86/intel/wmi/Makefile         |   2 +
 drivers/platform/x86/intel/wmi/nuc-led.c        | 556 ++++++++++++++++++++++++
 7 files changed, 789 insertions(+)

diff --git a/Documentation/leds/index.rst b/Documentation/leds/index.rst
index 23fa9ff7aaf4b..de72834072d60 100644
--- a/Documentation/leds/index.rst
+++ b/Documentation/leds/index.rst
@@ -19,6 +19,7 @@ LEDs
    leds-blinkm
    leds-cht-wcove
    leds-el15203000
+   leds-intel-wmi-nuc
    leds-lm3556
    leds-lp3944
    leds-lp5521
diff --git a/Documentation/leds/leds-intel-wmi-nuc.rst b/Documentation/leds/leds-intel-wmi-nuc.rst
new file mode 100644
index 0000000000000..f0f76ebef2c78
--- /dev/null
+++ b/Documentation/leds/leds-intel-wmi-nuc.rst
@@ -0,0 +1,66 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+====================================
+Kernel driver for Intel NUC Kit LEDs
+====================================
+
+The intel-wmi-nuc-led driver controls the power button LED and the ring LED
+of the Intel NUC Kit NUC6CAY. See
+Documentation/wmi/devices/intel-wmi-nuc-led.rst for the firmware interface.
+
+Each LED is registered only if it is set to "SW control" in the BIOS setup
+(Advanced > Power > Secondary Power Settings). In the other modes the
+firmware drives the LED itself and rejects commands from the OS.
+
+Both LEDs are multicolor LEDs with a brightness from 0 to 100. Each channel
+is either on or off (``max_intensity`` is 1):
+
+- ``multi:power``, the power button LED, has blue and amber channels. It
+  can't show both at once; if both channels are on, it shows amber.
+- ``rgb:indicator``, the ring LED, has red, green and blue channels. Every
+  combination is a color the firmware can show: for example red and blue
+  together show pink.
+
+The firmware keeps an LED's setting through reboots and while the system is
+off, so the driver reads the current setting at probe and doesn't turn the
+LEDs off when it is removed. As for any LED, removing the driver while a
+trigger is set turns that LED off.
+
+Blinking
+--------
+
+The firmware can blink an LED at 1, 0.5 or 0.25 Hz, on for half of each
+period. The LED core uses these for a ``delay_on`` and ``delay_off`` of 500,
+1000 or 2000 ms, both the same; for any other timing it blinks the LED in
+software.
+
+/sys/class/leds/<led>/hw_pattern
+--------------------------------
+
+The only supported pattern is a fade up to brightness B and back down::
+
+    "0 2000 B 2000"
+
+	^
+	|
+      B-|     ---
+	|    /   \
+	|   /     \
+	|  /       \     /
+	| /         \   /
+    Min-|-           ---
+	|
+	0------2------4--> time (sec)
+
+B is 1 to 100, and the rise and fall times must be the same: 500, 1000 or
+2000 ms, for fade frequencies of 1, 1/2 and 1/4 Hz. As with blinking, the
+brightness can be changed by writing the brightness attribute while the LED
+fades.
+
+The firmware's fade is not exact: at the bottom the LED is dim rather than
+off, and on a NUC6CAY the fade periods measured 6% to 18% longer than
+nominal.
+
+According to Intel, BIOS versions before AY0038 have only 1 Hz and 1/4 Hz
+blinking and a single fade, with no stated frequency. The driver hasn't been
+tested with those versions.
diff --git a/Documentation/wmi/devices/intel-wmi-nuc-led.rst b/Documentation/wmi/devices/intel-wmi-nuc-led.rst
new file mode 100644
index 0000000000000..0734acde128b7
--- /dev/null
+++ b/Documentation/wmi/devices/intel-wmi-nuc-led.rst
@@ -0,0 +1,142 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+========================================
+Intel NUC LED driver (intel-wmi-nuc-led)
+========================================
+
+Introduction
+============
+
+The Intel NUC Kits NUC6CAY and NUC7i[x]BN have a power button LED and a
+ring LED on the front panel. In the BIOS setup (Advanced > Power > Secondary
+Power Settings), each LED can show the power state, disk activity and other
+states, or be set to "SW control". In "SW control" the firmware leaves the
+LED to the OS, which sets it through a WMI interface that Intel documented in
+its support article 000023426, "Use WMI Explorer to Program the Ring LED and
+Button LED".
+
+The driver registers each LED that is in "SW control" as a multicolor LED;
+see Documentation/leds/leds-intel-wmi-nuc.rst. It only binds on the NUC6CAY
+(board NUC6CAYB), the only one tested so far.
+
+WMI interface description
+=========================
+
+The WMI interface description can be decoded from the embedded binary MOF (bmof)
+data using the `bmfdec <https://github.com/pali/bmfdec>`_ utility:
+
+::
+
+  [WMI, Locale("MS\0x409"),
+   Description("This class contains the definition of the package used in other classes"),
+   guid("{53FAF357-C2BE-44f3-AF46-7A7A6AA9ADAE}")]
+  class CISD_Package {
+    [WmiDataId(1), read, write, Description("128 bytes of data")] uint8 Bytes[128];
+  };
+
+  [WMI, Dynamic, Provider("WmiProv"), Locale("MS\0x409"), Description("CISD WMI - EC"),
+   guid("{8C5DA44C-CDC3-46b3-8619-4E26D34390B7}")]
+  class CISD_WMI {
+    [key, read] string InstanceName;
+    [read] boolean Active;
+
+    [WmiMethodId(1), Implemented, read, write, Description("Return the contents of a package")]
+    void GetState([in, Description("Command")] uint32 Cmd,
+                  [out, Description("Package Data")] CISD_Package Data);
+
+    [WmiMethodId(2), Implemented, read, write, Description("Return the contents of a package")]
+    void SetState([in, Description("Command")] uint32 Cmd,
+                  [out, Description("Package Data")] CISD_Package Data);
+  };
+
+``GetState`` reads an LED's setting and ``SetState`` changes it. The 4 bytes
+of ``Cmd`` hold the arguments, and only the first 4 bytes of the returned
+package are used.
+
+GetState
+--------
+
+Input byte 0 selects the LED: 1 for the power button LED, 2 for the ring LED.
+Bytes 1 to 3 are reserved.
+
+The output is ``[status, brightness, behavior, color]``.
+
+SetState
+--------
+
+The input is ``[led, brightness, behavior, color]``. The output has a status
+for each field, ``[brightness status, behavior status, color status, 0]``.
+The firmware checks and stores each field on its own: if one field is out of
+range, the other two are still applied.
+
+Values
+------
+
+Status:
+
+==== ==========================================================
+0x00 Success
+0xE1 Function not supported (also returned for an unknown LED)
+0xE2 Undefined device: the LED isn't set to "SW control"
+0xE3 The embedded controller doesn't respond
+0xE4 Invalid parameter
+0xEF Unexpected error
+==== ==========================================================
+
+Brightness: 0 to 100 (percent).
+
+Behavior:
+
+==== =================
+0x01 Blink at 1 Hz
+0x02 Blink at 0.25 Hz
+0x03 Fade at 1 Hz
+0x04 Always on
+0x05 Blink at 0.5 Hz
+0x06 Fade at 0.25 Hz
+0x07 Fade at 0.5 Hz
+==== =================
+
+According to Intel, BIOS versions before AY0038 (NUC6CAY) and BN0043
+(NUC7i[x]BN) have only behaviors 1 to 4, and behavior 3 is just "Fade".
+
+Color, power button LED:
+
+==== =======
+0x00 Off
+0x01 Blue
+0x02 Amber
+==== =======
+
+The firmware also accepts 0x03, which shows amber.
+
+Color, ring LED:
+
+==== =======
+0x00 Off
+0x01 Cyan
+0x02 Pink
+0x03 Yellow
+0x04 Blue
+0x05 Red
+0x06 Green
+0x07 White
+==== =======
+
+Behavior 0 is rejected, so an LED is turned off with brightness 0 or color 0.
+
+Things to keep in mind
+======================
+
+- Right after an LED is switched to "SW control" in the BIOS setup,
+  GetState returns 0 for the brightness, behavior and color, which isn't a
+  valid setting.
+- Other NUCs use the same GUID: the NUC8 and later for a different
+  interface, and some (e.g. the NUC6i7KYB) answer with all zeros. Zeros are
+  also what ``GetState`` returns for an LED that was just switched to
+  "SW control", so the interface can't be probed, and the driver matches
+  the board with DMI instead.
+- The firmware keeps an LED's setting through reboots, through the BIOS setup
+  and while the system is off (S5).
+- On the NUC6CAY (BIOS 0076), the ``WMAA`` method only stores the values in
+  memory shared with the embedded controller. It doesn't call into SMM.
diff --git a/MAINTAINERS b/MAINTAINERS
index 7545efddd014c..65a7a182edc77 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13895,6 +13895,15 @@ S:	Maintained
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/pci/intel/ivsc/
 
+INTEL WMI NUC LED DRIVER
+M:	David Lechner <dlechner@baylibre.com>
+L:	linux-leds@vger.kernel.org
+L:	platform-driver-x86@vger.kernel.org
+S:	Maintained
+F:	Documentation/leds/leds-intel-wmi-nuc.rst
+F:	Documentation/wmi/devices/intel-wmi-nuc-led.rst
+F:	drivers/platform/x86/intel/wmi/nuc-led.c
+
 INTEL WMI SLIM BOOTLOADER (SBL) FIRMWARE UPDATE DRIVER
 S:	Orphan
 W:	https://slimbootloader.github.io/security/firmware-update.html
diff --git a/drivers/platform/x86/intel/wmi/Kconfig b/drivers/platform/x86/intel/wmi/Kconfig
index 8e159f712179d..149218b68a362 100644
--- a/drivers/platform/x86/intel/wmi/Kconfig
+++ b/drivers/platform/x86/intel/wmi/Kconfig
@@ -6,6 +6,19 @@
 config INTEL_WMI
 	bool
 
+config INTEL_WMI_NUC_LED
+	tristate "Intel NUC LED WMI driver"
+	depends on ACPI_WMI
+	depends on LEDS_CLASS_MULTICOLOR
+	select INTEL_WMI
+	help
+	  Say Y here to control the power button LED and the ring LED of the
+	  Intel NUC Kit NUC6CAY. Each LED must be set to "SW control" in the
+	  BIOS setup to be controlled by this driver.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called intel-wmi-nuc-led.
+
 config INTEL_WMI_SBL_FW_UPDATE
 	tristate "Intel WMI Slim Bootloader firmware update signaling driver"
 	depends on ACPI_WMI
diff --git a/drivers/platform/x86/intel/wmi/Makefile b/drivers/platform/x86/intel/wmi/Makefile
index c2d56d25dea0b..3ab8bd0891878 100644
--- a/drivers/platform/x86/intel/wmi/Makefile
+++ b/drivers/platform/x86/intel/wmi/Makefile
@@ -3,6 +3,8 @@
 # Intel x86 Platform Specific Drivers
 #
 
+intel-wmi-nuc-led-y					:= nuc-led.o
+obj-$(CONFIG_INTEL_WMI_NUC_LED)		+= intel-wmi-nuc-led.o
 intel-wmi-sbl-fw-update-y				:= sbl-fw-update.o
 obj-$(CONFIG_INTEL_WMI_SBL_FW_UPDATE)	+= intel-wmi-sbl-fw-update.o
 intel-wmi-thunderbolt-y					:= thunderbolt.o
diff --git a/drivers/platform/x86/intel/wmi/nuc-led.c b/drivers/platform/x86/intel/wmi/nuc-led.c
new file mode 100644
index 0000000000000..2c3c95bd327f8
--- /dev/null
+++ b/drivers/platform/x86/intel/wmi/nuc-led.c
@@ -0,0 +1,556 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Intel NUC LED WMI driver
+ *
+ * Controls the power button LED and the ring LED of the Intel NUC Kit
+ * NUC6CAY, using the WMI interface that Intel documented in its support
+ * article 000023426, "Use WMI Explorer to Program the Ring LED and Button
+ * LED".
+ *
+ * The firmware only accepts commands for an LED that is set to "SW control"
+ * in the BIOS setup (Advanced > Power > Secondary Power Settings), so only
+ * those LEDs are registered.
+ *
+ * The firmware keeps the last setting of an LED through reboots and while
+ * the system is off, so this driver reads the LEDs' setting at probe and
+ * doesn't turn them off when it is removed.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/dmi.h>
+#include <linux/errno.h>
+#include <linux/led-class-multicolor.h>
+#include <linux/leds.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/types.h>
+#include <linux/wmi.h>
+
+#define NUC_LED_GUID "8C5DA44C-CDC3-46B3-8619-4E26D34390B7"
+
+#define NUC_LED_METHOD_GET_STATE	1
+#define NUC_LED_METHOD_SET_STATE	2
+
+/*
+ * Both methods take 4 bytes: the LED ID, then for SetState its brightness,
+ * behavior and color. GetState returns a status code followed by the
+ * brightness, behavior and color. SetState returns one status code each for
+ * the brightness, behavior and color; the firmware applies every valid field
+ * even if another one is rejected.
+ */
+#define NUC_LED_ARGS_SIZE		4
+#define NUC_LED_ARG_ID			0
+#define NUC_LED_ARG_BRIGHTNESS		1
+#define NUC_LED_ARG_BEHAVIOR		2
+#define NUC_LED_ARG_COLOR		3
+#define NUC_LED_SET_STATUS_COUNT	3
+
+#define NUC_LED_STATUS_OK		0x00
+#define NUC_LED_STATUS_NOT_SUPPORTED	0xe1
+#define NUC_LED_STATUS_UNDEFINED_DEVICE	0xe2	/* LED not in SW control */
+#define NUC_LED_STATUS_EC_NO_RESPONSE	0xe3
+#define NUC_LED_STATUS_INVALID_PARAM	0xe4
+
+#define NUC_LED_ID_POWER		1
+#define NUC_LED_ID_RING			2
+
+/* Firmware behaviors: always on, or a hardware blink or fade */
+enum nuc_led_behavior {
+	NUC_LED_BLINK_1HZ	= 1,
+	NUC_LED_BLINK_0_25HZ	= 2,
+	NUC_LED_FADE_1HZ	= 3,
+	NUC_LED_ALWAYS_ON	= 4,
+	NUC_LED_BLINK_0_5HZ	= 5,
+	NUC_LED_FADE_0_25HZ	= 6,
+	NUC_LED_FADE_0_5HZ	= 7,
+};
+
+#define NUC_LED_MAX_BRIGHTNESS		100
+#define NUC_LED_MAX_CHANNELS		3
+
+/*
+ * The firmware selects colors by number. Each LED is a multicolor LED whose
+ * channels are either on or off; a mask with one bit per channel, in
+ * channel order, maps to the firmware's color number and back.
+ */
+struct nuc_led_desc {
+	u8 id;
+	const char *label;
+	unsigned int num_channels;
+	unsigned int channels[NUC_LED_MAX_CHANNELS];
+	/* channel mask -> firmware color, indexed by mask */
+	const u8 *mask_to_color;
+	/* firmware color -> channel mask, indexed by color */
+	const u8 *color_to_mask;
+	unsigned int num_colors;
+	/* channel mask to use while the firmware reports the LED as off */
+	u8 default_mask;
+};
+
+/* Channel mask bits, in the channel order of nuc_led_descs[] */
+#define NUC_LED_POWER_BLUE		BIT(0)
+#define NUC_LED_POWER_AMBER		BIT(1)
+
+#define NUC_LED_RING_RED		BIT(0)
+#define NUC_LED_RING_GREEN		BIT(1)
+#define NUC_LED_RING_BLUE		BIT(2)
+#define NUC_LED_RING_ALL		(NUC_LED_RING_RED | NUC_LED_RING_GREEN | \
+					 NUC_LED_RING_BLUE)
+
+/*
+ * Power button LED: blue or amber. The firmware accepts color 3 as well,
+ * which shows amber like color 2. Blue and amber can't be lit together,
+ * so amber wins when both channels are on.
+ */
+static const u8 nuc_led_power_mask_to_color[] = {
+	[0] = 0,
+	[NUC_LED_POWER_BLUE] = 1,
+	[NUC_LED_POWER_AMBER] = 2,
+	[NUC_LED_POWER_BLUE | NUC_LED_POWER_AMBER] = 2,
+};
+
+static const u8 nuc_led_power_color_to_mask[] = {
+	[0] = 0,
+	[1] = NUC_LED_POWER_BLUE,
+	[2] = NUC_LED_POWER_AMBER,
+	[3] = NUC_LED_POWER_AMBER,
+};
+
+static const u8 nuc_led_ring_mask_to_color[] = {
+	[0] = 0,						/* off */
+	[NUC_LED_RING_RED] = 5,					/* red */
+	[NUC_LED_RING_GREEN] = 6,				/* green */
+	[NUC_LED_RING_RED | NUC_LED_RING_GREEN] = 3,		/* yellow */
+	[NUC_LED_RING_BLUE] = 4,				/* blue */
+	[NUC_LED_RING_RED | NUC_LED_RING_BLUE] = 2,		/* pink */
+	[NUC_LED_RING_GREEN | NUC_LED_RING_BLUE] = 1,		/* cyan */
+	[NUC_LED_RING_ALL] = 7,					/* white */
+};
+
+static const u8 nuc_led_ring_color_to_mask[] = {
+	[0] = 0,
+	[1] = NUC_LED_RING_GREEN | NUC_LED_RING_BLUE,
+	[2] = NUC_LED_RING_RED | NUC_LED_RING_BLUE,
+	[3] = NUC_LED_RING_RED | NUC_LED_RING_GREEN,
+	[4] = NUC_LED_RING_BLUE,
+	[5] = NUC_LED_RING_RED,
+	[6] = NUC_LED_RING_GREEN,
+	[7] = NUC_LED_RING_ALL,
+};
+
+static const struct nuc_led_desc nuc_led_descs[] = {
+	{
+		.id = NUC_LED_ID_POWER,
+		.label = "multi:" LED_FUNCTION_POWER,
+		.num_channels = 2,
+		.channels = { LED_COLOR_ID_BLUE, LED_COLOR_ID_AMBER },
+		.mask_to_color = nuc_led_power_mask_to_color,
+		.color_to_mask = nuc_led_power_color_to_mask,
+		.num_colors = ARRAY_SIZE(nuc_led_power_color_to_mask),
+		.default_mask = NUC_LED_POWER_BLUE,
+	},
+	{
+		.id = NUC_LED_ID_RING,
+		.label = "rgb:" LED_FUNCTION_INDICATOR,
+		.num_channels = 3,
+		.channels = { LED_COLOR_ID_RED, LED_COLOR_ID_GREEN, LED_COLOR_ID_BLUE },
+		.mask_to_color = nuc_led_ring_mask_to_color,
+		.color_to_mask = nuc_led_ring_color_to_mask,
+		.num_colors = ARRAY_SIZE(nuc_led_ring_color_to_mask),
+		.default_mask = NUC_LED_RING_ALL,
+	},
+};
+
+struct nuc_led_priv;
+
+struct nuc_led {
+	struct led_classdev_mc mc_cdev;
+	struct mc_subled subleds[NUC_LED_MAX_CHANNELS];
+	const struct nuc_led_desc *desc;
+	struct nuc_led_priv *priv;
+	/* behavior to use while lit */
+	enum nuc_led_behavior behavior;
+};
+
+struct nuc_led_priv {
+	struct wmi_device *wdev;
+	/* The firmware method uses a single buffer for every call. */
+	struct mutex lock;
+	struct nuc_led leds[ARRAY_SIZE(nuc_led_descs)];
+};
+
+static int nuc_led_status_to_errno(u8 status)
+{
+	switch (status) {
+	case NUC_LED_STATUS_OK:
+		return 0;
+	case NUC_LED_STATUS_NOT_SUPPORTED:
+		return -EOPNOTSUPP;
+	case NUC_LED_STATUS_UNDEFINED_DEVICE:
+		return -ENODEV;
+	case NUC_LED_STATUS_EC_NO_RESPONSE:
+		return -ETIMEDOUT;
+	case NUC_LED_STATUS_INVALID_PARAM:
+		return -EINVAL;
+	default:
+		return -EIO;
+	}
+}
+
+static int nuc_led_call(struct nuc_led_priv *priv, u32 method_id,
+			const u8 in[NUC_LED_ARGS_SIZE], u8 out[NUC_LED_ARGS_SIZE])
+{
+	u8 args[NUC_LED_ARGS_SIZE];
+	const struct wmi_buffer input = { .length = sizeof(args), .data = args };
+	struct wmi_buffer output;
+	int ret;
+
+	memcpy(args, in, sizeof(args));
+
+	scoped_guard(mutex, &priv->lock)
+		ret = wmidev_invoke_method(priv->wdev, 0, method_id, &input, &output,
+					   NUC_LED_ARGS_SIZE);
+	if (ret)
+		return ret;
+
+	memcpy(out, output.data, NUC_LED_ARGS_SIZE);
+	kfree(output.data);
+
+	return 0;
+}
+
+static int nuc_led_get_state(struct nuc_led_priv *priv, u8 id,
+			     u8 state[NUC_LED_ARGS_SIZE])
+{
+	const u8 in[NUC_LED_ARGS_SIZE] = { [NUC_LED_ARG_ID] = id };
+	int ret;
+
+	ret = nuc_led_call(priv, NUC_LED_METHOD_GET_STATE, in, state);
+	if (ret)
+		return ret;
+
+	return nuc_led_status_to_errno(state[0]);
+}
+
+static int nuc_led_set_state(struct nuc_led *led, u8 brightness,
+			     enum nuc_led_behavior behavior, u8 color)
+{
+	const u8 in[NUC_LED_ARGS_SIZE] = {
+		[NUC_LED_ARG_ID] = led->desc->id,
+		[NUC_LED_ARG_BRIGHTNESS] = brightness,
+		[NUC_LED_ARG_BEHAVIOR] = behavior,
+		[NUC_LED_ARG_COLOR] = color,
+	};
+	u8 out[NUC_LED_ARGS_SIZE];
+	int i, ret;
+
+	ret = nuc_led_call(led->priv, NUC_LED_METHOD_SET_STATE, in, out);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < NUC_LED_SET_STATUS_COUNT; i++) {
+		ret = nuc_led_status_to_errno(out[i]);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static struct nuc_led *to_nuc_led(struct led_classdev *cdev)
+{
+	return container_of(lcdev_to_mccdev(cdev), struct nuc_led, mc_cdev);
+}
+
+/* The firmware color for the channels that are currently on */
+static u8 nuc_led_color(struct nuc_led *led)
+{
+	unsigned int i;
+	u8 mask = 0;
+
+	for (i = 0; i < led->mc_cdev.num_colors; i++)
+		if (led->subleds[i].intensity)
+			mask |= BIT(i);
+
+	return led->desc->mask_to_color[mask];
+}
+
+static int nuc_led_update(struct nuc_led *led, enum led_brightness brightness)
+{
+	u8 color = nuc_led_color(led);
+
+	/*
+	 * Brightness 0 ends any hardware blink or fade, as the LED core
+	 * expects. With every channel off, the blink or fade resumes once a
+	 * channel is turned back on.
+	 */
+	if (!brightness)
+		led->behavior = NUC_LED_ALWAYS_ON;
+
+	/* The firmware rejects behavior 0, so "off" uses a valid behavior. */
+	if (!brightness || !color)
+		return nuc_led_set_state(led, 0, NUC_LED_ALWAYS_ON, 0);
+
+	return nuc_led_set_state(led, brightness, led->behavior, color);
+}
+
+static int nuc_led_brightness_set(struct led_classdev *cdev,
+				  enum led_brightness brightness)
+{
+	return nuc_led_update(to_nuc_led(cdev), brightness);
+}
+
+/*
+ * Hardware blinks are on, then off, for half a period each; hardware fades
+ * ramp up, then down, for half a period each.
+ */
+static const struct {
+	unsigned long half_period_ms;
+	enum nuc_led_behavior blink;
+	enum nuc_led_behavior fade;
+} nuc_led_rates[] = {
+	{  500, NUC_LED_BLINK_1HZ, NUC_LED_FADE_1HZ },
+	{ 1000, NUC_LED_BLINK_0_5HZ, NUC_LED_FADE_0_5HZ },
+	{ 2000, NUC_LED_BLINK_0_25HZ, NUC_LED_FADE_0_25HZ },
+};
+
+static int nuc_led_find_rate(unsigned long half_period_ms)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(nuc_led_rates); i++)
+		if (nuc_led_rates[i].half_period_ms == half_period_ms)
+			return i;
+
+	return -EINVAL;
+}
+
+/* Light the LED with a hardware blink or fade. */
+static int nuc_led_set_behavior(struct nuc_led *led,
+				enum nuc_led_behavior behavior,
+				enum led_brightness brightness)
+{
+	int ret;
+
+	led->behavior = behavior;
+
+	ret = nuc_led_update(led, brightness);
+	if (ret) {
+		led->behavior = NUC_LED_ALWAYS_ON;
+		return ret;
+	}
+
+	/*
+	 * The LED core doesn't record the brightness of a hardware blink or
+	 * pattern, but reapplies cdev->brightness when the color changes.
+	 */
+	led->mc_cdev.led_cdev.brightness = brightness;
+
+	return 0;
+}
+
+static int nuc_led_blink_set(struct led_classdev *cdev, unsigned long *delay_on,
+			     unsigned long *delay_off)
+{
+	struct nuc_led *led = to_nuc_led(cdev);
+	int rate;
+
+	if (!*delay_on && !*delay_off)
+		*delay_on = *delay_off = nuc_led_rates[0].half_period_ms;
+
+	/*
+	 * Only an exact match blinks in hardware. Anything else falls back to
+	 * the LED core's software blink, which needs the LED steady; the timer
+	 * trigger sets delay_on and delay_off one at a time, so rounding here
+	 * would make some rates unreachable.
+	 */
+	rate = *delay_on == *delay_off ? nuc_led_find_rate(*delay_on) : -EINVAL;
+	if (rate < 0 || !nuc_led_color(led)) {
+		led->behavior = NUC_LED_ALWAYS_ON;
+		return -EINVAL;
+	}
+
+	/*
+	 * Coming from a software blink, the brightness is 0 if the blink was
+	 * stopped while off; the LED core keeps the on level in
+	 * blink_brightness.
+	 */
+	return nuc_led_set_behavior(led, nuc_led_rates[rate].blink,
+				    cdev->brightness ?: cdev->blink_brightness ?:
+				    cdev->max_brightness);
+}
+
+/*
+ * The only hardware pattern is a fade, "0 T B T": up to brightness B in T ms
+ * and back down in T ms, repeated indefinitely. T is 500, 1000 or 2000. The
+ * firmware's fade doesn't quite reach off at the bottom.
+ */
+static int nuc_led_pattern_set(struct led_classdev *cdev,
+			       struct led_pattern *pattern, u32 len, int repeat)
+{
+	struct nuc_led *led = to_nuc_led(cdev);
+	int rate;
+
+	if (repeat > 0 || len != 2 || pattern[0].brightness != 0 ||
+	    !pattern[1].brightness ||
+	    pattern[1].brightness > cdev->max_brightness ||
+	    pattern[0].delta_t != pattern[1].delta_t)
+		return -EINVAL;
+
+	rate = nuc_led_find_rate(pattern[0].delta_t);
+	if (rate < 0 || !nuc_led_color(led))
+		return -EINVAL;
+
+	return nuc_led_set_behavior(led, nuc_led_rates[rate].fade,
+				    pattern[1].brightness);
+}
+
+static int nuc_led_pattern_clear(struct led_classdev *cdev)
+{
+	return nuc_led_update(to_nuc_led(cdev), LED_OFF);
+}
+
+static int nuc_led_register(struct nuc_led_priv *priv, struct nuc_led *led,
+			    const struct nuc_led_desc *desc)
+{
+	struct device *dev = &priv->wdev->dev;
+	struct led_classdev *cdev = &led->mc_cdev.led_cdev;
+	u8 state[NUC_LED_ARGS_SIZE];
+	u8 brightness, behavior, color, mask;
+	unsigned int i;
+	int ret;
+
+	ret = nuc_led_get_state(priv, desc->id, state);
+	if (ret == -ENODEV) {
+		dev_dbg(dev, "%s LED is not in SW control\n", desc->label);
+		return ret;
+	}
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read the %s LED\n",
+				     desc->label);
+
+	brightness = state[NUC_LED_ARG_BRIGHTNESS];
+	behavior = state[NUC_LED_ARG_BEHAVIOR];
+	color = state[NUC_LED_ARG_COLOR];
+
+	/*
+	 * Right after an LED is switched to SW control the firmware reports
+	 * brightness, behavior and color 0, which isn't a valid setting; treat
+	 * that and any other invalid state as off.
+	 */
+	if (brightness > NUC_LED_MAX_BRIGHTNESS || color >= desc->num_colors ||
+	    behavior < NUC_LED_BLINK_1HZ || behavior > NUC_LED_FADE_0_5HZ)
+		brightness = 0;
+
+	mask = color < desc->num_colors ? desc->color_to_mask[color] : 0;
+	if (!brightness || !mask) {
+		brightness = 0;
+		mask = desc->default_mask;
+	}
+
+	led->desc = desc;
+	led->priv = priv;
+	/*
+	 * A hardware blink or fade set before the driver was loaded keeps
+	 * going until the LED is next changed; the LED core can't represent it.
+	 */
+	led->behavior = NUC_LED_ALWAYS_ON;
+
+	for (i = 0; i < desc->num_channels; i++) {
+		led->subleds[i].color_index = desc->channels[i];
+		led->subleds[i].max_intensity = 1;
+		led->subleds[i].intensity = !!(mask & BIT(i));
+	}
+
+	led->mc_cdev.subled_info = led->subleds;
+	led->mc_cdev.num_colors = desc->num_channels;
+
+	/* The firmware keeps the setting, so don't turn the LED off on removal. */
+	cdev->name = desc->label;
+	cdev->flags = LED_RETAIN_AT_SHUTDOWN;
+	cdev->max_brightness = NUC_LED_MAX_BRIGHTNESS;
+	cdev->brightness = brightness;
+	cdev->brightness_set_blocking = nuc_led_brightness_set;
+	cdev->blink_set = nuc_led_blink_set;
+	cdev->pattern_set = nuc_led_pattern_set;
+	cdev->pattern_clear = nuc_led_pattern_clear;
+
+	return devm_led_classdev_multicolor_register(dev, &led->mc_cdev);
+}
+
+/*
+ * Other NUCs use the same GUID: the NUC8 and later for a different interface,
+ * and some (e.g. the NUC6i7KYB) answer with all zeros. Zeros are also what
+ * this firmware returns for an LED that was just switched to "SW control",
+ * so the interface can't be probed. Only bind on boards known to have it.
+ */
+static const struct dmi_system_id nuc_led_dmi_table[] = {
+	{
+		/* NUC6CAY */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Intel Corporation"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "NUC6CAYB"),
+		},
+	},
+	{ }
+};
+
+static int nuc_led_probe(struct wmi_device *wdev, const void *context)
+{
+	struct device *dev = &wdev->dev;
+	struct nuc_led_priv *priv;
+	unsigned int i, registered = 0;
+	int ret;
+
+	if (!dmi_check_system(nuc_led_dmi_table))
+		return -ENODEV;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->wdev = wdev;
+
+	ret = devm_mutex_init(dev, &priv->lock);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < ARRAY_SIZE(nuc_led_descs); i++) {
+		ret = nuc_led_register(priv, &priv->leds[i], &nuc_led_descs[i]);
+		if (ret == -ENODEV)
+			continue;
+		if (ret)
+			return ret;
+
+		registered++;
+	}
+
+	return registered ? 0 : -ENODEV;
+}
+
+static const struct wmi_device_id nuc_led_id_table[] = {
+	{ .guid_string = NUC_LED_GUID },
+	{ }
+};
+MODULE_DEVICE_TABLE(wmi, nuc_led_id_table);
+
+static struct wmi_driver nuc_led_driver = {
+	.driver = {
+		.name = "intel-wmi-nuc-led",
+		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
+	},
+	.id_table = nuc_led_id_table,
+	.probe = nuc_led_probe,
+	.no_singleton = true,
+};
+module_wmi_driver(nuc_led_driver);
+
+MODULE_AUTHOR("David Lechner <dlechner@baylibre.com>");
+MODULE_DESCRIPTION("Intel NUC LED WMI driver");
+MODULE_LICENSE("GPL");

---
base-commit: 2d2c81b350bf9edbcf74532a842781a7ad8d5271
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86.git for-next
change-id: 20261218-nuc-led-2dea7129074b

Best regards,
--  
David Lechner <dlechner@baylibre.com>

