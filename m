Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898554;
	b=CfofKLTi4Fe88UHMubqZfxgoAr6wnaY/rpo/X0VtXw2ovd0aGDXHrcESw/YvOE1zknuo
	 mVbljUSbhK3jwfpo0RHH50DR8p7P7eu9gp+RUwJT6qeasnlmYPzCk5roNNGQzv13smZ/A
	 vuHHm3eqDkudypcMmGmeeTsXDHmBr9g0y57f//+GaGdUJgKDgJJa8LzJCw774uUO5zLdM
	 F5Ir3csRtASMTuGKygk68vDn7qWZUW1YK4kAFowu0wsahB0hbiVpcwn/zbUSymeQ7AnNz
	 GAjGQpu5BlUHSF4+2hS1jeyQEQ8gLLA8RvbeHDe00OtDYC3Ahz9S+x9aTJ/OwFM1EnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QZBQ6gD5FzddezQ7B+Dlg7Ii5R0sJvihJdutRj9S37w=;
	b=L4mMKYWlwIIbCRPwMNYcRCGmjD+tKfjoM//cPEqdoYdvqrOT/s8eoVfhmCg/oKrtrqq4
	 oqTg5HVH6TrlL1WKkXedAwL5pb8n0zir0VGP5/nLgA62vhsQ6K6XHMWb4stwvMZMB5kmm
	 8hF/EDiY4nvnman4NyERgZtaeaHambV/QZKJIClWU5qwE/jXjzlkBh+ebtiYxE6xZW/FB
	 HDmW6CYvWPYjyL8JCxNo+scGbdhu+AwXrV7aJDJ62/h6IjAeinmK33ItdTDfon3XcrNN6
	 f/6dYx9bPNOtKG/H1uM7cd+hu/MuuVBt9sFfRsHlxmNdrvHQqwKaRc8g5Rhaqe+sTDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pjdHT/OR";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B53606A683
	for <linux-leds@vger.kernel.org>; Sat,  2 Jan 2027 14:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B53606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjdHT/OR
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a3a7cb097so17514925eec.0
        for <linux-leds@vger.kernel.org>; Sat, 02 Jan 2027 06:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898552; x=1799503352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QZBQ6gD5FzddezQ7B+Dlg7Ii5R0sJvihJdutRj9S37w=;
        b=pjdHT/ORF5r2rbpYKft/ro7WfUlu6EMYNKI79+inOUyYnNMgPm4wvFugMJNdEgFrMt
         DadzlHoazsjDW4Ljeqm/qUqLrpRl/CLRNRc7cvjga4wSTaru8MYrNC14yfcP3kayAnre
         a1fUCbCgcVlWBiEb3r/nTrr/PqtjiYmkzLfYHmEA61YQh6Ojol5HwlXUVPwuy5UnusEk
         B9Je//FknxqjaX1EeGZwpDJIolW/N2u3TYy4uWL19LxmDHBL7ydIYHSExlgSMZ5tVWZj
         wpBTM7nppk1o97rj3eXjhGob9bs8pXV6lJa6Bu+p3E3OwJyj6ZR+fu79q9+p0lJgTV/S
         S8FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898552; x=1799503352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QZBQ6gD5FzddezQ7B+Dlg7Ii5R0sJvihJdutRj9S37w=;
        b=lix1LD6AEKuhPWylHvtY2q+YSMGVVxeNAAKkbMfSiPccZGKL5IVePaMYKOsl275ySB
         33whu8DLGa1lt0kMXqYou1+xemjM1NcEA8vXEORjCRdMrmN7UIeUjvo9vVeMOBulc4ZZ
         WKALDPu3W6jQZ9YE2kzJwLS3V87ZyYVGRU3rcohnTGTbqvOjuV1cJvylOojb6QVXn9cU
         NOcIXWHb6XaXimYdE62Hi09ARg6JOyQl+2EoAarxJXsCLFy8AUZmQ/92utrb52zUMmy+
         mi02o8/tvul25DEjM0cml2drMEF7KsJxi9+B9BFlRZD1++IH0Xu4nseyUvP7O+A9r51t
         cxlw==
X-Forwarded-Encrypted: i=1; AL+hErFoq2WQb8kk1nvOrZKWsgMdQWhfaJOLRfp76z3+WpDult6OUM5hCLbWNPJsWKzsR3ki5anfDL88ofOE@vger.kernel.org
X-Gm-Message-State: AB4q+uGPsW7kTgGpifZXbJWaeYz5ZrGDxYfo6LKUmsfQnek4lyLwu8b9
	gX52/PEaoTOrEx/k/C3ciW7dZCu2zn/ov+knwKXLH1gc0Ez7iukTSJqj
X-Gm-Gg: AZFdTZdroHVxSwD8kfJHj07pBGfLu3q0QtwR7tjJjpHvRNsU8m9DAenOHLnWO7Bhe0X
	X7uWuMen8dyWFOaVA1mzPkKpW/r0lQNGj7UzX7Nhxoj4NuFvD7wThFleL+VxsVSHyMMJCxC9Pjx
	8W8CxrRmVZiJ/wAwJDMTA8BTjHyByLkCZLsGDdlYXRcy/QIoy0RCpLkw4MgATZE6wKLc3sowbke
	io1qJAsy2Er3efbE9K+ubrYF2h0Thr5i49TR5S6xYFBfPwL4K9Nugqig23x4aBYaKwd93TsyY2q
	Il7NtpQz+eirM4j0MJO1TG4J873ckppekjgKqZprzUyggjtXfJgPUzmVwt6yafg7iDKUI0KA//M
	TKpw1sKPB+Q+87rJnV1aEgJlGrwmxyoBKtnibxyoHPH4AlaJ/sFshnIIEnQ627wJ0IYUEsB2/iF
	RhF0592plbMeZGfdpmiQtQ5pTGozyMKe5U9p0B5yABjuIZcYhI9VsFoerlGovLvK2wnjA+tbAcX
	4Ja9ZfpZbClmiod7uyQ/8irnozeT1yKCX72drQ+7dvSNC2HhODa5fEauJBiWGAfcJd1+ujLdnBm
	u6A+Taz1I/f1csNJ8vDmxzv7dUuJKCEyuuPekQ5FWGN7YMqVv1I6YhqXLZI1+44YbxP8tj4wK1t
	Rt/4knE74OG5z2t3j
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr53223271eec.5.1798898552079;
        Sat, 02 Jan 2027 06:02:32 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm93678492eec.23.2027.01.02.06.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:02:31 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Chuanhong Guo <gch981213@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nam Tran <trannamatk@gmail.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/4] dt-bindings: vendor-prefixes: Add Xinglight
Date: Sat,  2 Jan 2027 19:32:11 +0530
Message-ID: <20270102140204.17c4ebb369d935b9@lapis-mainline>
In-Reply-To: <20270102140204.027e74fabc082e1e@lapis-mainline>
References: <20270102140204.027e74fabc082e1e@lapis-mainline>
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

Shenzhen Chengxing Electronic Technology Co., Ltd. sells LEDs under
the Xinglight brand, including addressable RGB LEDs with a built-in
controller.

Link: https://www.xinglight.cn/index.php?c=category&id=88
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 07a1fb35e1b4..a458854173a8 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1985,6 +1985,8 @@ patternProperties:
     description: Xillybus Ltd.
   "^xingbangda,.*":
     description: Shenzhen Xingbangda Display Technology Co., Ltd
+  "^xinglight,.*":
+    description: Shenzhen Chengxing Electronic Technology Co., Ltd.
   "^xinpeng,.*":
     description: Shenzhen Xinpeng Technology Co., Ltd
   "^xiphera,.*":
-- 
2.98.0

