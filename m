Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364388;
	b=wFUQlq5r+7/Xa7Hj/eAwpVGEN1mkHk5yQsOsZOUW73Xn2ZwPNQ/wR7yizatkbTcvgqwu
	 /OjypTNqDmFnKaw/cG7tqug9xsY1G1Rc0dic8sTkmiCO4LVWLoTCOuVv+Sko/mlovp/uz
	 xWa+wZ4NIatahNIWPDyerdBC5L0UbC2GgxiqTz4SXxSwTbiC4stl6g3NCi/7ulkrhvC0H
	 hW6w2zoRTX+XNp88VaR/nURBLdwNSyPn2NxcC5skKJfclLC5H88N1P1FmTgpsT6St4ta7
	 Kd8Co22we7UKjlTWQo2Hfvko/HprS+ceCzBEdqjc80w+1y3GLX0VHlnj7q74CkqzQug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
	b=xRIDz3nb2mPZ9kxFmLLa096F5mlYAfvOtyWks7H/0arxOA06gCzVRA+XEr9wKhRyrI5m
	 Y9yYmIorpMHOVQ9A9yyA77WEL/I+ZuHsuhi8F3kmAFO9re7nC7eBCV7LXRrausw35uhOI
	 0/V4xTwLAOiipl5QGVaSZr4blv1P8oN0N3yM5Xp3XVGjRrRSprcS41h4ClZVZT77FbMHY
	 5SoO2DqchVFqt1Pfg1IZ1WIy5H0ekMHxwr4Zh4wwxvEAtxcZ/8qsfi819hhlslVXwLnNv
	 yWezhwPylWKmiaiLZ/m8Djc5p+NGSQyZzanZAlnhSXOyt8cN5QDtpYQcKHO14nKn6gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/qzJjVo";
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6AB606A32F
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 06:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B6AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/qzJjVo
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso389894e87.1
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 22:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364386; x=1796969186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
        b=b/qzJjVo26U8WGc5E9WJkA6OcU0pByhDmGiTBKG1EvhrLr4ALmtRsJlw5qiBYrLhbE
         3MFvRl2B+xgU+5MF3q+m8h/d1gRlHgfWsGjcybpptMmvrieFeONf8d9xot5nPGTO23eT
         6QsXnIliy6okMTnudMpIuHKXm3iJzir0WIezoygRxL5JPni8UzqB19v2R77D4pRac5Si
         h26bvgd16BkIoa5rGPRHJFgasmLEP8ZvTa+F5uDbXRH0ntv5AgTpdVjh8JiyDADHhysK
         RYuCYk+Wwt874U/D08aPgNMCR2lLkfex8ZCRN1w/FRybdp7HUW5hKGb/aIGj5kTt+6Zz
         EvGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364386; x=1796969186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
        b=N1Q9sgcOE696i8pQ9hXKFhSD30edJyswYd4WryJYqSsewP9ClcPKzVISHprPMO2xdm
         KLyJe8SMdDGnY/APpB0ga+Kv0QBYh1MnOeyH18CkWBf/JHkY2h1Z3JGgLVZlb5Pk4Dcj
         Yc4KTSqgCDLuVz3az+jMt5ixsQp0DhFEeqb5fGvekeElb5I1e5rzFXOuPMKQNdySzk3J
         fpwng6tMsIla6XiSVWungEPjOyj9v8CM7Eydb4c5IlQa0Qe3a6JRqKy7T3hNyJGYRA3u
         ndzO8XnvZOItTCaZM2XLHlcXKH09XRQRBb8XSB+VK/0L8vHEdnCbV1IrvQQnIQMQT+3C
         9Nsg==
X-Gm-Message-State: APuU4Z9r7VhraEu/Chz+jZ94DbPK4tSUOG67MsxfgdDIdhh/kI7B7wGV
	GVz1mt492uAqz9XTbdYfbgAFHUUJXj99GTd6MQ8+BJolzrN+Yaz8agkq
X-Gm-Gg: AZFdTZeFkDiKT3CNN19tUeQCiHTjp/2BouuAuZjPcqziwLvAkciZQbMJ3sOH0ClMtMI
	bH9LaKqMT115zVGOXm1+DMt/0l5f7Agww53PbOD5w6CZdCpAVyX4TICP4XqG8Gmu1mPuc3GlQac
	nzCg/KpmA+oYZ82XA2xVFCgxIdl3CH9DE7njRSDnm7vo3B71a0QJV904RNBQGjfclAKnofNkDR7
	UOLWueH/hQCnZERLSRya0QXREqhmjrppjRSRxuSEj+n7FwlGwSiAy0uFUwTUjS8ApsbK2hhpUyU
	BgS6Q7rZ6yWZkg6dJQPidWUZVWjdN0v80gL3SQkaFtW6tJkTIGIBXbEC22oLuIRqUbi7Sbloncq
	Qni3SrN8adj1qyCkZya/obRwBb+bJshMZzq+4lly60Uxj6ayT1M6vz8navjQIsRxgfUdA/htwmv
	MPWbwjCo9G16RVa/0UO+xEvF+IAZbuyMGKIjoM1K4Y0Lb76VHwN6rhsY37Bi0D6CO+/nUmexcg9
	HZ6+Db3qS7bAiPEBT7+FGkSaLVUycUfIVYNgKnqg20iEjLUkO44iADRt5UIkL5mRLf64spZZOpz
	qHDIa/A5U0uxH6mmrmjxxAR8Hs3H9Gl/Qvs4aI3wb8ruieeuZ+rIR3PG8DeYj86KSNJkbdvlsvk
	uGLtEoERenA==
X-Received: by 2002:a05:6512:b9a:b0:5c3:3776:a345 with SMTP id 2adb3069b0e04-5c3861cd7eamr212788e87.61.1796364386084;
        Thu, 03 Dec 2026 22:06:26 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:24 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 0/4] mfd: aat2870: Convert to use OF bindings
Date: Fri,  4 Dec 2026 08:06:01 +0200
Message-ID: <20261204060605.20688-1-clamor95@gmail.com>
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

Document Skyworks AAT2870 into schema, convert existing driver to
use OF bindings and remove platform data, add support for
in-supplies.

---
Changes in v2:
- fixed led-max-microamp scaling
- fixed max_brightness parsing
- fixed regulator init_data and of_node passing
- of_platform_populate > devm_of_platform_populate

Changes in v3:
- removed max-brightness property
- switched from dedicated max_brightness property to dynamically
  calculating brightness steps
- update regulator registration to use mostly core regulator framework

Changes in v4:
- set max_brightness form aat2870_bl->max_current instead pdata->max_current
- switch gpiod_set_value() > gpiod_set_value_cansleep()
- constify aat2870_regulators
- max_current in bl switched from int to u32

Changes in v5:
- drop max_current from aat2870_bl_driver_data entirely
- remove legacy gpio and mfd core headers
- headers in aat2870 sorted alphabetically

Changes in v6:
- led current set to default matching driver behavior
- max_current initialized with same default value as pre conversion

Changes in v7:
- rebased to be applicable on top of devm_kzalloc_obj conversion

Changes in v8:
- removed GPIOLIB_LEGACY dependency
---

Svyatoslav Ryhel (4):
  dt-bindings: leds: Document Skyworks AAT2870
  backlight: aat2870: Derive brightness steps from max current
  mfd: aat2870: Convert to use OF bindings
  mfd: aat2870: Add support for VIN and IN-LDO power supplies

 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++
 drivers/mfd/Kconfig                           |   1 -
 drivers/mfd/aat2870-core.c                    | 133 ++++-----------
 drivers/regulator/aat2870-regulator.c         | 160 ++++++++----------
 drivers/video/backlight/aat2870_bl.c          |  78 ++++-----
 include/linux/mfd/aat2870.h                   |  95 +----------
 6 files changed, 264 insertions(+), 327 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

-- 
2.53.0

