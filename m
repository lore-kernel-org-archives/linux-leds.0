Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945936;
	b=loSIRDSHRsDs/UTZK73GfroooD+s467T+CGgHcRvV/CkgIfuflkoDJY6N64vOYKSPyny
	 Ap4UwhEdd7z64FKc8BOyxDV0fKEZCnXhzLLhpPxEyvHvfA+8CC+EuNSonyUqSOpLJ2gpY
	 EvVcbFWOSJYkYjEoKW//3wOVP0Rs/n9gVpmyHBx71/u1SHiy7iub6KRn/liMjklvXG5xB
	 HAaaB3soY/RlxG1h8f5N5DT5sllzwbzoE9qqxzfwYhNP5Q+A2cs3QL48yOf8QeTZBDTvu
	 I9hZ+1UaK7ndb7gXbbopHNU8WjFY/+k4wE4dn+u5slx6sczsVp3So+c8m5VPXq+5+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rYXCGryUTDqdkxyw2bGvBXn6WUl0ZVKIgeGQdmY69So=;
	b=1J+PsSo2L2Pb0baKQJgbkfntfYgLS+hJGK+cugqI5JQZL799onEXV3XDWpxdrVg5O20j
	 piB4KZQxEal6UICOw/vgdFvhzLhh/Dz+JI0HXezhW6QOOnNOHMG/9hE2Xxh+MLruHKUDy
	 bbPrCW4jxAfYFLCkQP3y++nXXDb0ukZaJzBfxjdY07r4XwwSo2JyK6VT+FtA1UYLV682C
	 FIH77ct+k1b91luVhgrczhPJsZYN8YPiFFlyFnQKECSsDJI/hMOPAnixxyoB0JNeY8sS4
	 kNiotrZD8PY18F89gQSrEhrpExAsxUZPtg5GU+XNHMJ/Qc0g7xPs5CQm6NdjbBHs07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf6dV+fT;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A203606A333
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 13:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A203606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf6dV+fT
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb73499772so456007a91.0
        for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 05:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945934; x=1798550734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rYXCGryUTDqdkxyw2bGvBXn6WUl0ZVKIgeGQdmY69So=;
        b=rf6dV+fTkJTVDPdlxY/WfMaauSVMkYMhC8KSrWWE1Dyw1zhSTwTLKXa/Z9I4q701Tr
         30is40TzWqMhaMIjAVIevYHSCxqUsLPej3DP2RYqoV8p/LptI8TOe3n9CtXVpApYB1nG
         FH7clcE5olqK9YvqElo+GgYDKjQ5z2KESCAhyUvxJs07kH2rEFqWTUONfIdabKcCrNQ+
         06CAeTKTQa0nTKE6uSbAz4htN40x1W+d1uzKztB1JIKlDXe4UWnQioDMAzZDqEJ3Wi2j
         +HfVJZgCKSlPj/qb+RT6Y5tKrSYxMTHAPFYf8M1lBECfeuwDpSlWoChZSaRUywiialS8
         +SrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945934; x=1798550734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYXCGryUTDqdkxyw2bGvBXn6WUl0ZVKIgeGQdmY69So=;
        b=vNFilz6JfXwEfr6QTTCnw+MfL2cNINZYltx8EDQKS52bA/4aDC34OLidDEmn+UEtT9
         ZiFVQt/CT+x8Ta+8qLd40eGYSHqWzFhGBlphwt1wOlxRJj+Jt0qhV1UKXYFAc922uOSL
         66nLQFnlbBDQkJGeqS2Zr3oT64TAs06xfZmBzklzWiCEFz8Eo31q8fPsm0qMkv3HJRup
         jy5i9RHgVIlYnmgZAj1bsTmJhiQe3TJlWPz4G3xAqVCzqyag94pLUiPURadd0StQXKfW
         JWgDFGkrmGb/q/QxV6Pngls+GNDujhR2YF6q5blgiAw4Mw3Fa3K96PD+s/R59TSyawzv
         xxvQ==
X-Gm-Message-State: AB4q+uHLv7Tm2rSG0G50I8t0YkP8Z6fjMPENSMfCwo9ft4byPwXFMCyd
	mybu6D6B+vH05HjMiih/ZoAhApKGLrbUAY8Eywl8wpLdmOC1cl0kKsKR1dUfVg==
X-Gm-Gg: AZFdTZeHdgjs5dewZBEqwZC0hrXqSoY9BUdyMTaVF/Z9CgdNrbYc3/Y4UXb/BKDi+BS
	gBmx9iLLZ2rrZnKMGh2g9qF94umc1Xx858jkOHpyzA5+ag2PNyegt7TbIn2oBnlo4eFetyfrUiK
	9ZR0sf1+eKlQwURWXGnus/8n5ZiZi5vd+jPdl6f89rUTn0gZeD0HjOCjIfr9Pr55JAMChXkCqmZ
	Qp6UnVDLkVvhfWmZb5ps2CDvdrLbHwJ/oIUkMuOpSgo1E6iGpFO4phoC6SPheX+h/5MPWHj2T9c
	ZyL+CxQVY57y3177fkm35CsXWPIKO1vznediwOTWzetwRJrOYaPJZ3A9NLfEel+cSzHSQkOA06E
	GjgPquJvCQQ99jDGKw4MkArwwh9IlVnG5RIlCQfvWL140upljaY7DitEP+Amy+ZgUij/OrGfy7E
	AJLoZhv35jJ1LjyWLEd4bGGJyDXw8jiaDnfECoLCRuw3YcPt9g2r6zovMk0HddEdi1XNNhW9n4X
	ec9FzaBYl3wMfxJ1/ucsLPBCnUi1qcZWHEP8FMmmyeKzGF6lesTS/T+/9boGQcbcMurSsB3RkXL
	dAEWV9a3YSi+XRpYmGd8dr/VRVvKdBik+AYr42np/WbELmPxl2FV9uqM8ePeeaIieqH9ygxD+6H
	BGBrDhqpve5HHGswA6MDaRFMjWuSlkQvspDrSC4sMZzgZTTQfxpRAjKPMv9EkgGbItc/4A98abO
	px
X-Received: by 2002:a17:90b:3cc4:b0:3ab:afca:1d79 with SMTP id 98e67ed59e1d1-3bbbb43f71bmr2002851a91.21.1797945934356;
        Tue, 22 Dec 2026 05:25:34 -0800 (PST)
Received: from arch.localdomain (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9091501a91.3.2026.12.22.05.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:25:33 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 0/2] dt-bindings: leds: issi,is31fl32xx: Convert to DT schema and document missing features
Date: Tue, 22 Dec 2026 21:25:04 +0800
Message-ID: <20261222132506.337248-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series updates the IS31FL32xx/SN32xx LED controller binding:

- Convert the text binding to DT schema, use the common LED schema, add
  per-chip LED channel limits, update the product datasheet links, and
  update the example.
- Add the missing IS31FL3236A compatible and datasheet link, and document
  the optional issi,22khz-pwm property supported only by the
  IS31FL3236A; the driver already supports the chip and the property
  (commit 758e743362cd).

This series is a reorganization of the earlier series [1], split out to
include only the DT binding changes for easier review and merging.

[1] https://lore.kernel.org/linux-leds/20260607152002.446617-1-jerrysteve1101@gmail.com/

Changes in v2:
- Shorten the YAML conversion patch subject to avoid repeating
  "binding".
- Add Reviewed-by from Krzysztof Kozlowski to the IS31FL3236A binding
  patch.
Link to v1: https://lore.kernel.org/linux-leds/20261219095622.112833-1-jerrysteve1101@gmail.com

No driver changes are included.

Jun Yan (2):
  dt-bindings: leds: issi,is31fl32xx: convert to DT schema
  dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a

 .../bindings/leds/issi,is31fl32xx.yaml        | 186 ++++++++++++++++++
 .../bindings/leds/leds-is31fl32xx.txt         |  54 -----
 2 files changed, 186 insertions(+), 54 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
 delete mode 100644 Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt

-- 
2.56.1

