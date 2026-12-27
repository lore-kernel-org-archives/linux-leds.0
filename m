Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798372920;
	b=kKgoZp/29uFFSVZlPuxkwO7m7pB+ZBipCNQqBhqH0UpHsv9DaXRoi16d+okwEMv+jx0o
	 4qDDOUvbJ7XYbDVsU6EWGkK9ChYsj7HXrZJgjrPjFhVm8lasjpDaioVcHettqAmIGNZ7t
	 uqn3beetRTfORUvV8Jhkvlu8MdVKJtes17FfdQsVWkouB9QuTcihUQ+ZJ9m5kQWMKl6x0
	 KN+ObPKKpAkZo5Gv8DbPj44jJsud+QKT+f2/BK7Mdks08OrKa2OjmNf6Uhc2ywAeSChr/
	 5rk1T/zrr/evP2NYx0SSAMmCpaYHwsYprfuCfBMP69vohBEoHoSGj9zV+xNLgNr1ZGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798372920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nbKDFXUmc9deL61fx/FbShrmIEqqw5b6XeOFgNV+UiA=;
	b=2cjjvuXMG0wtqjc4BlnKsL93KjVZCS6NRqTppsoq9jas1BzVTSQ79Zue95OATR5WFhuu
	 jgNLng6UlqlJOtwbMz/y0i42CTyPYc2JOkqoK1rBFIfyB3BF6u43dCb8Vu8xdVubOZpao
	 v1pPDxsN+78OGFoCjElojLp+WOgIRO5RmbFI3eQfNeQu+G3eMyQvCZDdB8kK0GqLZOTaZ
	 8tmyvcolZJb0vE87FTdVTyz+UhyOwcRLVtjMlS98CIhjLfqZjTCIEHqsKGN/r8A0KCrvl
	 Xtk5IW0PFu7W+l3WGCREm6eCOCJZkaaf8W4cVSlQ7XDuBoY3tJfKtHaqFyHo+VPGnQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlubFMGG;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7A4606A31A
	for <linux-leds@vger.kernel.org>; Sun, 27 Dec 2026 12:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B7A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlubFMGG
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c649bfee7so335721185a.0
        for <linux-leds@vger.kernel.org>; Sun, 27 Dec 2026 04:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798372919; x=1798977719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:message-id:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbKDFXUmc9deL61fx/FbShrmIEqqw5b6XeOFgNV+UiA=;
        b=zlubFMGGTcsLahOCfYaxMGju9nZLvmIamnI1zgNo+hsxAAWQEhcxj9QF0UJGx0iRPE
         H0au1X6tzklFeuwoRdDTGhxja7UuqCm5Qs9Yfl6XbmKfwC1PITeL2AfbseRFIpEVJ3hm
         3V73CP0jqx2SiPx6ZvqTgaNvhi7UlQCJPj/ZJVyl+gUsz1XA5FiH6aviB3fjcdb+XGxJ
         i/ev45h2YvxZzlVBOKB+EY6S0AWkDFhjpX1/mFDFbrl/dv9nhDIUuQCstdJl21j69v+X
         j75mU4dH1bfYqxwprG91js9DWy0Ynh3igMYEvYCbnxPRM7Y/ufJ2bGzAqRcVpPvRIeR5
         rc5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798372919; x=1798977719;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nbKDFXUmc9deL61fx/FbShrmIEqqw5b6XeOFgNV+UiA=;
        b=pOboaprePS6vzvaBfaoLWg651LwEH3qcyOqkDSR8plmET8ngpnzhfmVn3Ukefes2kS
         gGWrEEJioI/4vc36gIuOIjm2cJT9t1ja/zQ2IcU+kmD8/58NDL2uzzhpFf1tpk3ZGpmy
         qzIgOZ8lamR/y/4qmySWMK8oCZUaH+n0YHVN6sTf0NkA2ivhmHuErvKBATBu8XHSGiU9
         soZYodNi7O3RqN0LiqTC/zxvQHPwZShRAW98Vo73qbjExTCYJ6Ccs8mNpP9r3b6axEEC
         70YOHR20Xjega1eujm3hCdGO5+xX8VzNxAMj4f+SQc+zqlPzcRHMbWD3nMe+msXyk56/
         NXXA==
X-Gm-Message-State: AB4q+uEWWr8bUZ5PeqS+Jah5/bhwRAAPo8bs88VVU47/xfIWYuZU4ism
	3Je+j7FI70VG0GKKoXWHUEVFffEy8GFgGCurSoWwD1JTWfpEkyRGSWa8poQKnoly
X-Gm-Gg: AZFdTZdIiAsp86neOBZjLSMXAPl/1CTQxnPutK4xcjoHFmVNH2eFbgkoFfWK8SmQaXR
	7EwdUDDROztajEjbeAJq7g/cNghGxeWuIPx+ibiDiJfq/PC/GBEa21FXk9xlX9iVHxhsfRa6mMy
	g3H+TsYaS6mX/TjOQwvF27Kgxhn7gKi6Yp2BJY50mJ33Y+kI74so1cBB3BcwhcEEbFyhiIEqrOV
	c8sbumQGZyLLwE/g4oPy84u8PJaa03HGg3sj8zcKw9WjPykRCGhmRB4IJLQlU5jxhb/skorCva1
	uGCY3Wb22l6GiuIN4HMbCGiuVFgcdwrP9scwcwBryn8u+J09aC17J4ApH/AOPlOSUjapAnb9Hs9
	hYZgAhv62+jx0tawyEKC9p10v2OUDwpBuigGN7SYKpNUij5uD28AdvLjh01HvGaFflpAy/GQsSt
	y7vqoF/fjzSNst3+yekIAIX5JnGF3XkuF1Sz2lLouJv53WRdcVO+Ri/CMN9FuXdG5BEwQWqFlRz
	PUr79F5ZM1bhpCAC8TMl554iH0HNqHhnMuEimF0DWdG8EBexocnFTeR6aKZ8wB6dX9/p3+AYCu7
	BTJ4XVbZKxPlMQqRfoe+KlCiAPtmVjZjmMInDY8Gt3FIuZpPKBSvpek=
X-Received: by 2002:a05:6214:f26:b0:921:de7a:e0e8 with SMTP id 6a1803df08f44-9249fe47b04mr315071416d6.24.1798372918996;
        Sun, 27 Dec 2026 04:01:58 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:f7c:a524:6a9:e317])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm76584966d6.11.2026.12.27.04.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:01:58 -0800 (PST)
Date: Sun, 27 Dec 2026 07:01:57 -0500
Message-ID: <c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com
Cc: linux-leds@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Subject: [PATCH] leds: qcom-wled: add support for PM7325B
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
Content-Transfer-Encoding: 8bit

The Motorola Edge 2021 (berlna) drives its display backlight with the
WLED controller integrated in the PM7325B/PM8350B PMIC. The controller
is the same WLED5-class block as in the PM8150L (two register regions:
wled-ctrl-base and wled-sink-base, 15-bit brightness), so the existing
qcom-wled driver supports it without any code change beyond adding the
compatible.

Add the qcom,pm7325b-wled compatible (WLED version 5, like pm8150l) to
the driver's of_device_id table and to the qcom-wled DT binding, so the
driver binds and exposes /sys/class/backlight for the panel. The
compatible is also added to the pm8150l brightness-range allOf block so
dtbs_check applies the WLED5 (0..32767) limits rather than the WLED3/4
(0..4095) ones.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -1835,6 +1835,7 @@ static const struct of_device_id wled_match_table[] = {
 	{ .compatible = "qcom,pm660l-wled", .data = (void *)4 },
 	{ .compatible = "qcom,pm6150l-wled", .data = (void *)5 },
 	{ .compatible = "qcom,pm8150l-wled", .data = (void *)5 },
+	{ .compatible = "qcom,pm7325b-wled", .data = (void *)5 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, wled_match_table);
diff --git a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
--- a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
@@ -25,6 +25,7 @@ properties:
       - qcom,pm660l-wled
       - qcom,pm6150l-wled
       - qcom,pm8150l-wled
+      - qcom,pm7325b-wled
 
   reg:
     minItems: 1
@@ -217,6 +218,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,pm7325b-wled
               - qcom,pm8150l-wled
 
     then:
