Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468520;
	b=176E2zi/zSD7FiDvx6dbcTKv8it3BeVwtLjt70WynT5y1C3uXTlmi4Ww71vfLFY707ba
	 sZOfNK67/osb631QOZ9UtwrnBUoh+j3P/TLbjp+Q9oxga1Dza3hVViPuVBCDGYU3BSUWC
	 jKSXDVrbubW2zg9fb8VdSxFi4tb0HDSOXI9wTV+i/NGaSLFihARvHnbtWYCZLoNTsAuUt
	 w6o/f249bnfRGon0+vM5SnL+OjWEWGG06Lkms5Xb3aNoPp806hUMwXlM00NIt3mSTnfnD
	 NrlP5d43MWRRIHHrtBMKDQC1vBu60/5SWI5dPvXk71z0BmDndUh7RA2h8rg8glYO23A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i74iYvy3n7tigCKoZQTiH5NhZ1XPfDZhKxg/FungeL0=;
	b=ftrW/yPjNyhc8ct7LG3wLY03JnzTHgxFFaWD9U5BnXSJb46UuAQSqbvAtTUzikuLzVyA
	 SuFcXKBKH8C7nQsSv9GtjF5L8RJGQxMQt6dgZnJHSN5ZG+/q3qCJ5S0z3uC5xe784IUN3
	 1WWmbvMmkvE4KplyKND1avqgGUnXEvp2nPTRdggMTeMbwi0X4y0So7fYln0KcsK7DWT6W
	 ChMKBYUldN6BPiIQmisoqBQMfZ3+zLiL1IE+Fy42GuKt2Ypf5r/CMaxEhwxPeEdKy8d37
	 fE1rLIPJpb00I01/tEGUTSPf8w1J5SMen/NFDDvEDBZbjGEbf2EwnFXjajqNAEaG4Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qnuSbmg3;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484CE606A691
	for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 14:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484CE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qnuSbmg3
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56c646b924so730099966b.3
        for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 06:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798468518; x=1799073318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i74iYvy3n7tigCKoZQTiH5NhZ1XPfDZhKxg/FungeL0=;
        b=qnuSbmg3shUvXLNGWCrc58BEMOX17n8MXLXfxcABwfaH3dgEQ2qJgkisQZ8EvI4Ir3
         dHZPgFN4nW/mkqcqFtS8qmcP/hraMJL4er08LK+E0ZPLZr26jsvl65AAJZBvpWkNd25a
         GlEHBv1AdiFc5Fosr6Kr07XyY3Gd9oxjJyzrrc95I/zv+MPeooBWQJt89f8OMfFAWJF+
         P0vW3HaqfjywTncQJEnNt1UfewvB3bFBkqbM3POAV+qe0Cys8oYdXdf3S+ipZ2UIYSxF
         K37mVbwFhm6+xwFGJ/2Y80MO6F4PXCs1lNBpZrL9QKEDxKZc2Y1wPKe3d5q71MxpCQXD
         m0sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468518; x=1799073318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i74iYvy3n7tigCKoZQTiH5NhZ1XPfDZhKxg/FungeL0=;
        b=cbV6FSpHeem24FWdb1DmrW17pK1tzh0tFS2YZbj436Rd7GBEx0xMkxBFtefUOEyED8
         yCFbpP5MCvdgR9tixFtouQTdBoGQpSSboe3ohGI2+2FRQ4T+nLrddyNtrraeEsecsbKX
         Ns1UAcigm95KbsByLVC1PNPW5XCWLqEWkF3eeM55fJNltui3dHQfgXbgdYTfKpY5jGCM
         oVp1nl3RWbd8WbuUHXrlznslMLSl7zL3c0CvzUcZSlRfg7UwrOgmR8ol7obwUpk71c5Y
         RdC+DKM1UL7nvb9+0tWP9a9NtvgqZBvTunHo5FEi71TcODdEmQV/dAyJlkv4MJY3Ufnh
         zc6g==
X-Forwarded-Encrypted: i=1; AL+hErGmtH1It6bfM+6JzEoJiT9gKnUtkihoM/WSBDwqCD1RzNZiAJZpDdC17npqK5BnFdW1rFYF7IrTyfSx@vger.kernel.org
X-Gm-Message-State: AB4q+uGRFe0nsx4pbaisiu+5QCGBaqO7ekwDRc6cjUBymR49DpFyJK4u
	HhA8B/pZ2R/sRLLfi7RijROMF+M1Hxnm0pzilLAxWy3xgD49p26ipZh5Zk1PcHL3zQ==
X-Gm-Gg: AZFdTZf7uBV+ehG/od1PXFeELdA36O2XZz8NT0RGzaM2Si1nf468ALT8jbQfPjwKR+A
	tR6z2FfX0xSqMrJm2x1F4G/rG8iKvSQ5AM7Z4kEELmy3EM4Iuaa2Qg8m2lPg47sBK5mh2/q7MmC
	7zCsp5dJTL6guaL2EWwI7TnUN0KhvPLGhW7e4GrSVRvpMabH/D94LcIDjd8ddnVQDVM/FYjhMMk
	0kPOwDXa6X/oTzNniQCrjhEaOrnWLXThar75kdA37a55HcjW+dQxL+GlBXcaIkp7sJA6FD1cZNI
	Ik56o5b0RyZ8opjJzJPF5c2sO+rxE90AZhzgU6zxl2AamTwoJaN3iDNwqZr9prbB5hhPIKYQUsm
	nK7emIpOAxdXrixVz6X6dBcxCmq69BEJRx8fiR2+iOE9CGkVu07JVln114dEGUPBG1KFzFsKZx+
	rA7q+PJJk2KYnEhEMgwhDkMjDjETV6j+r+CH8je6uthkwgOynmduTgVDGqKcCzciEb0PJkpk//6
	OrTIDUktm0taVRXwdPIUSVKso66w+CmUcrkoplMrZi7h8MJcDygx2PgWXFkdEbJzaAUDzV/rhY8
	4i7z3MPMLJQFZfH3mXlRlVRyEStwY0cr3Wp5TCfDrSBki4q3S04IjgzOtgNSeamLhM5GXy58rdN
	ZjiLrzrS/ftwe6XB5XuC8w85mwiZCd3mLF3NWejkWkDzJJbC74RT1Zb0cZASr6CgTK1D5txPsQ/
	ZWV1gJBqeXXrccycfIqydNbRbJ4FS/MShBxRk4KAqSl4G2kh+Nk3+eupBCBXeuzJGzKCHaZgqtj
	sjBNqMLII/PjiO9LMxxl1Iq6xJHSpfmymShkd/B4vGxDeOH2pvphH5A/7CKQpCJRVPpbkGIYR7U
	llLg5Pr1fuVk04XCkqd7zJ6iGO756iEf6rqHimSgR4ZrFkyFa/Kj/DfRUEvHog5A
X-Received: by 2002:a17:907:2d08:b0:c55:8c17:378c with SMTP id a640c23a62f3a-c59ea811475mr1126891166b.20.1798468517679;
        Mon, 28 Dec 2026 06:35:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbe8asm774592266b.13.2026.12.28.06.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:35:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: leds: lp55xx: allow chan-name in a multi-led
Date: Mon, 28 Dec 2026 15:35:16 +0100
Message-ID: <183ee9a2e82c6dd35a7cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The driver reads chan-name from the channels of a multi-led too and names
the multicolor LED after it. Without the property the LED is called
<label>:channel<n>, with the name of the I2C device in place of a missing
label. The binding knows chan-name only for a single LED, so dtbs_check
rejects a board that names its multicolor LEDs.

Allow it in the channels of a multi-led.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    OpenWrt's device tree of the Zyxel NBG7815 names its nine multicolor LEDs
    this way.
    
    I used Claude (Anthropic) to help write these patches.

 Documentation/devicetree/bindings/leds/leds-lp55xx.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml b/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
index 67637efac3783..0a447badba635 100644
--- a/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
+++ b/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
@@ -112,6 +112,10 @@ patternProperties:
           reg:
             maximum: 8
 
+          chan-name:
+            $ref: /schemas/types.yaml#/definitions/string
+            description: name of channel
+
         required:
           - reg
 

base-commit: 811324a0480318c72c662f66b2f895998ded4be7
-- 
2.53.0

