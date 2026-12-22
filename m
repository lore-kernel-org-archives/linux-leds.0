Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966238;
	b=RPm5nwUFOviT19ed0eOiheFziOs5O8JQ62Isj61JWoPFSbL/8eKznNPq+e+Q7LymjgDY
	 ZioH3OlO8YNahOt/AKi8sDkbsSLFD5rca/4NBCnnEgIVY8SbWx1Y57XqVRle14WUeVGVp
	 6CYdmnF4cj1mA+VhSm6Tk8VfDVjGZ1s6TwUKRdhWMEnr81cMkiAfnmOzyfaJIZ4DGEI7A
	 m/3Iuwbv+8V6pmPdb2L/zB7IRZtuvX/sGhU4K8Z/Gb+3VVNMMRbu8FFfBn4ZZzx9Oyf1h
	 b4yptIyjvlJbqayBrVaZQ/i+Qmb73c9V/OwsogmOuDHSwfWaJpAsgq3Ep+/GeRTCPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jQi+ahgN3+shNXF2mMFgrL+xCbdEC0RS9WL0nDu+DbU=;
	b=i97sPlvMHmvRBE6BsOUncxPl7/deHO+pnkqVyzLniourmXEBes/EGzFBQGjGBQKPlGER
	 8idgNmUshKKP8Q+Jk0JMsJVbpu9oj46e9DXgITtdh+Z8aCJrR+x0qG0xJ5tWWdYz2d4Xu
	 TWjxQewWMF+0haUeUXqORuUFsXnPEvkjFyx6shxL7Ihtzxvfrr8WZG1WEPTpuwA3/9nJu
	 5rq3MhhNNrNnB2LHVtED1+/1XMWCQM3/inHkj6gmYmmFRQpcbTglDgdnS3LnNUTibBzzW
	 8bJLbXiZUrCNxm6/Z/P6CY/Oqwc6BmwUPpFTyuY2UzxTPV/bf4tbo09bu/kMRlogZZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="G/UOy1mo";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC03606A333
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 19:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC03606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G/UOy1mo
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so1245802a12.2
        for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 11:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797966236; x=1798571036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQi+ahgN3+shNXF2mMFgrL+xCbdEC0RS9WL0nDu+DbU=;
        b=G/UOy1moiIfuJqeIa1IOX/ynnzfczZb/oBnptIrN1GUDeDTIcuERGETkwTwe5x+5mv
         wnDtPfwFxfcdK5YBP/t4oqoMVtpS6qk6gwoIaIwkZtBKFTyEL6kStcAepYmVZtVJLLq4
         WelMQuT8LXwWKyi5N8pHHUnq2Ucdm1XTDzx4gCC1XEX68+LZVGw92upVdiGFGl98OlLd
         WbV7GiKQdxlk56pPKoE57d7H2NnvcAJHrFq1eu5m6Dwlku5nu86GWZ7HnpjAE6WXxa/I
         VnVZ0TO/dlkAdX/f6HG/WVE5aZ/zM4TFR6mf1esDPxLdujHP/S+j2UhGdSKqI9ZhBTKW
         6FBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966236; x=1798571036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQi+ahgN3+shNXF2mMFgrL+xCbdEC0RS9WL0nDu+DbU=;
        b=JYlRsSHwDFdYXtYJDKb/vx9ZVtMkO0gqWGUFzwCRDtYKo3wjtbVNaMydMZGxiKMHRI
         f3UZC+VNsEQvkylMpTdaayT46TEC/MuN45+bU/4JGOMcJiKsmXe6pXO8DzIzyLnvrlpe
         rRafAEuuDEfK3JkPlR87Ynzy56bzp1T9wSlpKtu8gbocMtQy6LuHVc599YVFgRSMnkRu
         1NNQh/68Tnrl1oybaCwetH8MkyXnpwoP9rjnjscTBumtieGaxaNlVejHLJ71KDqEl9RM
         4a6UT+4YXoC3gyZUzw7aFUAD3I8fKdg1M9/qVC9sqbZFVpzRFuHSGUyGSaLyivxbbKyt
         UgdA==
X-Forwarded-Encrypted: i=1; AL+hErFq7Z1CLAOijdMj/meHGerBKAOWrqWOGgHhJBN/Jq2kP7m4QDLgwZZShjThOyG9OJgsLtk9XYESwHp6@vger.kernel.org
X-Gm-Message-State: AB4q+uF1LfVBTTEbHCSvkqho2KoIcAif+1iBG3gLL8m4880uGCLY0oZq
	QMZJi272VMaamEich+RHbedeLYjn80Ng1ysH70OP+5+g2H8AaPY4moZ3Riqz+mW1wQ==
X-Gm-Gg: AZFdTZelVI+b/zrYGotf+2pcGY16k4S8ElMXOsibYx0RYVFK2sd5K/EpRD5BNpNNC/q
	9SgzRXjJtNE94g0b3WFynFBUNtVVSQcuQbRyozvWZCS1vSe3bjXtTvNhK6uSeY9TZzuJ62OklX/
	9kRRPbZ6npkTkVshBARF7N+u05VRBos+PfxtRCnqZtquKT2jl6b8vtRDGBE7XoYERaJR6l2HjEl
	OnZo6vgsLYDbsVkxgJ0Pjh4+YH3j3y0FX/iDtC+2I4cyVgbTC8LGtiDT8GJpsdXb2KwxRUDvOJo
	tqDPm0fP+gpxS1apgY6xSx8bh9OFVyzHk7nrhwHchjC+5HDSV7WypSKUNZM1pJozpj2jlri95BZ
	5kPAph21Aim9V4xBmr1xO3IuWX816fFdUsVMlQ9znaOMcXyx2NVw8UyxW5YpTrsATc790LhQb5e
	aSsaznljEtLOj2GoPn9/qiLzJDDEJEqmn8j23H7jukAcl8BcXB6hG4Ow53reF+PADev0wSgvIMc
	/0oHETJ5osF5eW1Xl0XOUDoHfgV/EUPrRQwOxeN3wJu7lxoAd5WtpaBCX3+qT7u1aYl+H5aSas6
	H+4AAl69Zdtb6DJTNNfvukmO8JqBWJDcLbuiDN812knlFOnZLz30l9hftWnxorgjgBjp6PHYPVS
	Uf8fKc+CO3junJkvLujiQ422c2MOPYTiUXDG+MX0U9iISSVeJD7fEvmnmbQe1xgtCYdZ64wqmWx
	i37P8cmKWClSPFY6qdZYAwzsv7MRcEwK1CJsk1UP1jiN/mMGMLgH1UHlMMHG1PFMdD58YaSMdzl
	TcexPk2mnMAfmWGLEm60+Xijzs9d0BXAwTkpygDUUbynUcvvLbdx6muQwuJk8Go1LarKoTxgpat
	KdR6lDWHkU89GdjW2cSCXGnYs2so1lQ=
X-Received: by 2002:a05:6402:4287:b0:6c8:7d56:a0dd with SMTP id 4fb4d7f45d1cf-6d2ff8cab24mr1820622a12.19.1797966235533;
        Tue, 22 Dec 2026 11:03:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm966197a12.12.2026.12.22.11.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:03:55 -0800 (PST)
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
Subject: [PATCH] dt-bindings: leds: Allow the mac80211 assoc, radio and tpt triggers
Date: Tue, 22 Dec 2026 20:03:52 +0100
Message-ID: <20261222190352.3196531-1-julius@bairaktaris.de>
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

mac80211 registers an assoc, a radio and a tpt trigger for each PHY next
to rx and tx, but the binding accepts only the last two. dtbs_check
rejects phy0tpt and phy1tpt on the ALFA Network AP120C-AC, phy0tpt on
the Check Point L-50 and phy0assoc on the BeagleBone Blue.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
dtbs_check on these three boards reports the triggers four times without
this patch and not at all with it.

I used Claude (Anthropic) to help write these patches.

 Documentation/devicetree/bindings/leds/common.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/leds/common.yaml b/Documentation/devicetree/bindings/leds/common.yaml
index 2502e6f221f85..0234af45f86eb 100644
--- a/Documentation/devicetree/bindings/leds/common.yaml
+++ b/Documentation/devicetree/bindings/leds/common.yaml
@@ -146,8 +146,8 @@ properties:
       - pattern: "^hci[0-9]+-power$"
         # LED is triggered by SD/MMC activity
       - pattern: "^mmc[0-9]+$"
-        # LED is triggered by WLAN activity
-      - pattern: "^phy[0-9]+(rx|tx)$"
+        # LED is triggered by WLAN activity, association or radio state
+      - pattern: "^phy[0-9]+(assoc|radio|rx|tpt|tx)$"
 
   led-pattern:
     description: |

base-commit: 811324a0480318c72c662f66b2f895998ded4be7
-- 
2.53.0

