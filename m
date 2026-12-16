Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436789;
	b=UE2vPYVjzT+XDGdroN4/pdNyYhqLppeQogI058reotvktFh/HWGpejqJotxIDa/e/NAC
	 wx43Xzw5untwm7NijS4tKw7F5qiWE+3kpkbR4M7Czk2qR7pffOCvFnNxhRgCR9mDU+Yya
	 9sH2cTtuDhrFm0xgvwa2wP9tNvvCtJR+QL0JPGSaDn3ID8HWPk28i42DW+0R7TZqPBXBQ
	 t1IxCUdDvijRU3plTIMbGtMgxtnFRW6EnCrSRxC58yJSm+8iXqkWyfEnMOIQFntGGa4Sz
	 0WuWxIQFPbIy/vt3KPKe3ZL1mhnZx+3EhL+QunjUkQExbfbGpkyrB7lM7K4FGeKOUbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
	b=EYV3TzlR9BMc38AM+mum6iCVsULgvjGwmXHSQnfT9iinAIjqxYgq6sfQudP7kYxI1hjr
	 TtWsb4ZjB6J3+bjbE6smuh1XYm/gupAAaqoPuE4Ce0soASoA++z18TRUcMMNONpQt7XMk
	 uRyLB9cqYKwgoqYq//5rFKMvG4q6oL+MoG3tgHybaqjmpX6kfKFaLBVWiI5EgvTtWxAva
	 qPvZwYD/f/nCJpOfwPv8E2OYb788tkiFXBDCIaU8bTgUvfdQJjnBAN5vIPxQsmEk5K5JI
	 P9QQGI37488AHjYo6K+Akeaq91Xe+FYL05BK5hF6eGJPHpo1qiNiIIqbPgP+qpcV3Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTvZcuAI;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0503B606A31D
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 15:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0503B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTvZcuAI
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b02426c82cso21372671fa.3
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 07:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436787; x=1798041587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
        b=RTvZcuAIe9nw8eDUJei9WX9g9IsHjYzA4Qjf0u9TB3YtO2EKEx2m0b1EMcAmvSYkpI
         3yI6EYYMjiouWiIt2qC9/ftVkaagx01zjlPoRbtJ9AQJbcv448IiLzE82VYFPEQhL3uY
         pCiyeFLLoHUh+NL4xw9T0hdAcRAKVvJ0AMe7UKPzNl7y1tjo9ya4YGqBv4w985Al3By6
         EWGB6c+8DigYY/UIoPEO55gSmobBH3x/b9mtfN/bCg7Mn026AN38tRXwYMIebHD0XeAA
         ag9ljM4Hhd3u7eoIBj09FeI81wQkHyb3DwHIp1Qq5LXoyibI3qrwVnEx/U9lUi0uQY7X
         cplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436787; x=1798041587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
        b=Fq1O1827WHShv6lXKK10398f/NHKvA3WqTZep94l3KZMbJk35L23Vv9H9p9gtZr6vn
         W2Y+YhCenDRTBi4V9VKLvRUIXcKaPVXbj925LPc615V3OQYhmCKpNoRBeEeW7PiQo1+R
         b18aZgvKvdH7kFq0wO/c8SOoz1SB/EPAdJfvBKDrXELFPBZyNRD0st58atsSAjHu8qOT
         VrU72NbgBx9kNfDQ1E3o4CSvMZIcGm8K486fHK9VU5UC/Y9eDq76wFXGJyOQd3czocji
         3j7yHGaKgZehzJqy5tP3VBsw3qjhatt/auZ0R4mYYBFwMdnzHwcqyCyFpnnycsjwCWBL
         HERQ==
X-Gm-Message-State: AB4q+uHW5HAiNYAY4400TCroYdf7hZgjvh7VHHo2uA/xo6lbTkx4kG5z
	S8kLH/ulzCKCrHXihBu6Y9dYAb+ze3lXsuCIwMsqlzQ9s8x6uKLRhJW3
X-Gm-Gg: AZFdTZfSUyw+bMStFvJmIdPV56V75ihw6zJB1TYtIPYrKeSOg1u26auQ5rujM7oSsaa
	eIbj2yQNluUPMsCWaXTHhWUms8kLWuAzCjadVfQFaiMMRRVQY0CjrH5ogFauZtdWw+DW4IDPLsC
	N490+SAc7eO5ZHJJSuchDA+tH3WpK3aJz/IOp6liqw5IO72Kxv/YcMxs1eBINiw3Re+eED0N4L9
	DXtUfVbknkVjwQCIGhZHG87dT+f8NZr9zmVQEZxnupcfeCKUuIJhelv4X5J5B57kUgyFM84VYXl
	FldbP9xZ4MhRwlCffVu4+2XRd5w2Z3gRa+nC7JS8IwhgehxvrulJX6q5drFYvcVy+MOjDYy6t/J
	DB1CEi0K3kQu+o7WHA7pCm6HJhGCaJdZFKs6fSAZ6J9euVrPj3Apb5GaIRe358lxcleY4DKAMgO
	VG97GxWcolaTHDK/ASkOWYzFQYo2m7LfKO1UxxNMCrhZKfJEay71mdUZBcNVX/bpL/E5I2xBUV8
	6772p+CvjCykZZIJVnL0Mh1KAQcTGxz686xNZQb9BgrYbYd33zBTt1ZOdIYKIy4mtH41cV+ymgH
	5s96+cigH+Z+qNIP5TmPczRJLmJKWOPMOY6lV1udZnZqb6cyVesLrEse2dLAizpV2SbC/RAbBCr
	MhbIJMHLyG81nCDB9jr+mVWOKCg0YkZXhDw0wKAeUjqo4DaK/lTkj
X-Received: by 2002:a05:6512:3c90:b0:5c3:98d3:242c with SMTP id 2adb3069b0e04-5c54ba3f6dcmr980516e87.0.1797436787088;
        Wed, 16 Dec 2026 07:59:47 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:45 -0800 (PST)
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
Subject: [PATCH v9 0/4] mfd: aat2870: Convert to use OF bindings
Date: Wed, 16 Dec 2026 17:59:27 +0200
Message-ID: <20261216155931.420378-1-clamor95@gmail.com>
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

Changes in v9:
- set led-max-microamp  before skyworks,channels in example
- removed MFD_CORE and added depends on OF
- dropped .id_table
- rebased on top of "backlight: aat2870: Initialise driver data before registering backlight"
  https://git.kernel.org/pub/scm/linux/kernel/git/lee/backlight.git/commit/?id=92253b8e7ef7ee6251f149888e1b9b1c31ac4add
- rebased on top of "regulator: aat2870: Duplicate regulator data per device"
  https://lore.kernel.org/lkml/20261213175227.3606620-1-lee@kernel.org/

PATCH DEPENDS ON https://lore.kernel.org/lkml/20261213175227.3606620-1-lee@kernel.org/
DEPENDENCY WAS ACCEPTED BUT NOT YET APPLIED (as for 16.12.2026)!

---

Svyatoslav Ryhel (4):
  dt-bindings: leds: Document Skyworks AAT2870
  backlight: aat2870: Derive brightness steps from max current
  mfd: aat2870: Convert to use OF bindings
  mfd: aat2870: Add support for VIN and IN-LDO power supplies

 .../bindings/leds/skyworks,aat2870.yaml       | 124 +++++++++++++
 drivers/mfd/Kconfig                           |   4 +-
 drivers/mfd/aat2870-core.c                    | 133 ++++----------
 drivers/regulator/aat2870-regulator.c         | 168 +++++++-----------
 drivers/video/backlight/aat2870_bl.c          |  79 ++++----
 include/linux/mfd/aat2870.h                   |  95 +---------
 6 files changed, 263 insertions(+), 340 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

-- 
2.53.0

