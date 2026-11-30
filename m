Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044604;
	b=cxG1fEMNEybhqko2Cq3OVp5rtccKLpfVtQq2GsSRBnNI0DqUXYi6n/mSUsX7xUTCHe4W
	 JtIiQrohF12l5f8AAqoaFjdL+xJbeGFIAmkajFRy6wM965OidD2WZbum7B18tJ81MDesR
	 GXZY9yJWRMVrpa46A+A7b741VPYB5sHBaVjLhSWxYXvZl4ZEYqAvDIhFbJwRDmio0rlHW
	 t3yeMkwZ5E3+VdbBoeOvBUEKg8C7fca6L2JEbPJWRyS9hD1pSWbxhqbILizy1kjFnqbHK
	 1XXHVEyhcQDI7fX+iZD07ZjZMYIoeyyuIWkV8KOBCiAcBM0crKL3WjW7HvYO9LiLv+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E0eBCHODkqOCRio+OVwBGVGLgvBZPsUjo9rPXbSnQvQ=;
	b=Q+CcCLM/CbaKbZZbN8ePvn6AmQTBX7EclZ2241iqbyn/GsGZqhWcKNm8YsmDt+KSWDqv
	 MrYi2kw0N5SDh+E0OhOVkF9k792bBFi60VTx+v7zgpCJXqK6DS5nZdE7oWcDF+YO5FKZO
	 sJDNZ90pcwAlHI4CrW83BY/VCC+cE/ZQ29tPPX1BlbZxwX/kQHu2Ipkl/tfFSOhxMqqLr
	 Waqqpn0OjSmXsZsoLIgPGZGYef2USFrbOMcXMftklwfwhvC5mbW2i6ybCusXP404wjxIJ
	 8/LNTXpp7Q/0DgD1t87xI0IN38/JtskKAN0zPF3k3AueblElk4CE89wpWo3Jsw3fTQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgXos1pD;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA54A606A320
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 13:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA54A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgXos1pD
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-3831d564bcfso3655487eec.1
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 05:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044603; x=1796649403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E0eBCHODkqOCRio+OVwBGVGLgvBZPsUjo9rPXbSnQvQ=;
        b=TgXos1pDrJDlVg55ZRLPg3G1G/z/VF3eQ1GJW2hCBR0CaZIFYWg/odRc5QHTafoi3P
         hAjdkcysy90QFWfwDcRgJK7FiDe93wJez1cOtJm5PyCUNAiTNh/SfjYUPegV7JM/ywcR
         J0NxA+4z8dzsK9UX88tKHvvRYim7kW8EMDHtjFjw71uZaEzKoc0tOR4loCg3IHFxTdWw
         AHYytyn9VyL79hON2BLLeuqpVwq7aKufXp59rxZqQyvc49GvzhCy4T3NNv3vd+aqm8nO
         o94OyBydUnXXYZJum/p/+M9kc3rGUPLNHxKpEtUNjmy/EjvMcdZaH3Z/iYFfjJTgvgn1
         Ytng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044603; x=1796649403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E0eBCHODkqOCRio+OVwBGVGLgvBZPsUjo9rPXbSnQvQ=;
        b=wgeIHPCBFk3TAGcLB5njaD7zaP4W3OodOrwgfuT2JMqWUh4PFRpB6R9rRvKYI+qNH9
         d5Lpf+ld3V0GpPBwXjv7oUklw174W0Jv65CItTgpgVkXTTtW22KPpdmR5EUCrlK0Sx4Z
         J8NadoWp536asydhjKduSBQlC1uEnMDUtBFiUPEHZnTFk7Jde+N6hjh9ltuZUodQSXab
         NyL6mW02EGyFUw2ggt3IHPduTw0pmMF8h97GscQqNDgnuGbjmB/kapML/7WMMt+7uYNF
         TsIW8/w/LweTEmqAw8Nl3csyG2OldzqNzWOnBdgQGDp6xzbx17B5wlg0EmnpZ7ZG6k7O
         P5tg==
X-Forwarded-Encrypted: i=1; AL+hErHsS3fir+UDhaMI9NbOCGMvELWetrukNYAAoXy7zwMhWH4FqD6qSAP7dOWMR1ZZsHqOJv4WCE4s97wG@vger.kernel.org
X-Gm-Message-State: APuU4Z9aa+K5aXoDumNnEpExNK49opCQfKPYXKrS3KA3a3Nu1yWMpCR/
	9GUY+JQEaAElYN+I6WTRUUa9KfrMWtylB5kq2lU4Fz0iByqFF1jBkgJG
X-Gm-Gg: AZFdTZe8B2WgS7dS17KO856Q9cQAA77WQA0Lsqe1bkg5ApROTCl3+NsI33nx2rlFb5b
	8+9s98ceN0A02cYei/6TDwMIxGeRoQva7KMquafKNjuQN20hpw+kW1FFWFEif3PevFdx2pBfzfR
	VQTTSbE7knaheauavGkNP7FMzOyZSwiZ/4N7Hwqm10kBhGqJTX+fyNQ2gx0+lXACcE9B7ha7g9O
	4A+i6BSPDtXvYqsIHmnQWBQdOiCLNZUVloESgTavQ2UHb0e9Ujo3YQ562r7ANakbVaJLRsd5Zvf
	wia0wdbd+7b5bJYBRGbL6SvRz5ardx+iE8bRKBJodDVcagG2ei+EFRcyGjgeCP68pa9jPO1f3YF
	MYFr+YpgAG92HEdozDJX3s8lStEhcro9D7tu0PEBSD8nTzpE/5ZBckiffdiTUT3MpeVzUWjZMIO
	hjwwEkvQV35MdWdEC7pJV+/w8n9Z5oHg544RRVGRSjS0LKvX3rEY9qElM89dRKP+I+PQOlgqRFk
	QaKQz9nB98I7IV/nKMx6aBKM8uWUzHHGDZ9PJjw7MPUXRiD1DVweq0InY5lctbKARE+9illBG69
	W+psx3QUy956OhHNErziZ5Z4vsQEAQ==
X-Received: by 2002:a05:7300:f58f:b0:386:c6dd:261e with SMTP id 5a478bee46e88-386c6dd2a23mr18172811eec.19.1796044602847;
        Mon, 30 Nov 2026 05:16:42 -0800 (PST)
Received: from ThinkPad ([192.220.23.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84150401eec.1.2026.11.30.05.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:16:42 -0800 (PST)
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	vishnuocv@gmail.com,
	vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: [PATCH v5 5/6] platform/x86: thinkpad_acpi: Detect auto-mode capability via MLCG
Date: Mon, 30 Nov 2026 21:12:51 +0800
Message-ID: <20261130131252.80436-6-kmatzkaczor244@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

MLCG bit 20 indicates whether the EC supports the auto mode of the
keyboard backlight (0 = manual levels only, 1 = auto mode available), as
defined by the firmware.

Record it in tp_features.kbdlight_auto, for use when registering the
auto-mode trigger in a subsequent change.

Link: https://lore.kernel.org/r/CABxCQKuEP5wMSstO0MK1MhaqXTKrPhUSN3V2mrE_42j4cXsXZQ@mail.gmail.com
Signed-off-by: Qiling Zhu <kmatzkaczor244@gmail.com>
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 764b1efa6..c81f36775 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -363,6 +363,7 @@ static struct {
 		TP_HOTKEY_TABLET_USES_GMMS,
 	} hotkey_tablet;
 	u32 kbdlight:1;
+	u32 kbdlight_auto:1;
 	u32 light:1;
 	u32 light_status:1;
 	u32 bright_acpimode:1;
@@ -5105,6 +5106,9 @@ static struct ibm_struct video_driver_data = {
 /* EC level that selects the auto mode for the keyboard backlight */
 #define TPACPI_KBD_LIGHT_AUTO_LEVEL 3
 
+/* MLCG bit that indicates whether the EC supports the auto mode */
+#define TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT 20
+
 /*
  * Cached EC level, including TPACPI_KBD_LIGHT_AUTO_LEVEL.  All state
  * tracking compares EC levels; the auto mode is translated to a
@@ -5189,6 +5193,9 @@ static bool kbdlight_is_supported(void)
 	}
 
 	vdbg_printk(TPACPI_DBG_INIT, "kbdlight MLCG returned 0x%x\n", status);
+
+	tp_features.kbdlight_auto = !!(status & BIT(TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT));
+
 	/*
 	 * Guessed test for keyboard backlight:
 	 *
-- 
2.56.1

