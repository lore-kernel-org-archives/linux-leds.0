Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823629;
	b=4zT74oUnO+K1R+pSsC37g74+p3uPGq8YVikwuVyDH2xbcGGjqOwtPGwAtwQF4wQQsZrQ
	 r5u927qICVY9uKVLzuOQ3OLpvu8xB+JOMpZ6y4RdbeCI0mKfst7lUuZNaYCsXAa0f7vQh
	 m2xtJovzh0w/DYm7jegepB0VoTJKJBFHn53bQXJy9yduDTjM6ehfvCysvDFEIoy4vxZLJ
	 qYvk58IT7+CPplLbdevHHsuvbalBT23bywX2CUW1xZdPpD5bO/LR42jtGFXwka4nbnG9W
	 DyGKVmW61UGQYcOICWxipgybSLVsDiuZJwPZ2Kb6xwHucohH2P4wFfCqAn389dUUi8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
	b=q1/16cJCkKEaiwzO1xhDXXrdGwWeKn5dEO50dlupL1QdyUXQe7cSkKsJvXe+hijlxYmq
	 TjNWWk2HaHSnEqGOO7gxoKK8sdVRHyz1cBpjF7JNHaanK+LE66Z0XtyrrwOZLwb1YCdq9
	 r8sjbw45n9I6VaA1vD+VEXPU2q4kRaQEdpog9Vge42/RV9L5THroTf73frQPT/BvLo+wP
	 1wClGZoYLAx5WZwxVDKu5TO964RF7nA90sGmLLOgdtWP6uJC887f/eK4kqmdh1ebyUz3s
	 QM5WZ31NSyj3FS83bf4mnOZq/0cBbS+mda4i9nn/ZKGsFzMPNVBcIOACAyfA+w4iHIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gce+NygW;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952BC606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 17:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gce+NygW
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5606ff21b94so138402671cf.0
        for <linux-leds@vger.kernel.org>; Fri, 01 Jan 2027 09:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823626; x=1799428426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
        b=gce+NygWjvQBKVl3zFWBbmP55IRhlpCKc9/OqsvEv+y50+g13ZZ2PNsoCWBH4TtUj5
         hOf04XIy7JqpGmOnTgPS9ONH6AeZH4RSim0cS+9Q5u0B3Ys0EVpd+NjA/9gRrJqlC5DY
         Cso69+Ka2RbbzYU7aZnqGGMO5OUjwpSY5wOha7CrPzyzlj2+VjdISLmOI38l+RmaWxOT
         zuCFzjh9uddwhFu74ymBBHhnGd1bejlgj5XXzk0D1Sr7yeJ3qGDrwDh4RHTLCUr3RGYq
         zVIcn9Zp51PawTbtoCw4AWSv+9IwV5ucri6/7sfSt5PfbDrqbOLTdW92AVyqZSQQm8+3
         x9dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823626; x=1799428426;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
        b=REGNw24HE4bISh92QCA58ei4rwwtzgXfAP3F6+N/kFT3E6CSs4SdwozcAEZqwl0p5g
         w3AXM1Cg+D8Em7aUb3mkSYzPq8RmqDqcuMjxS9RSmd9uK6GXf5z1blW5h2WaUNPVbL5G
         40YYNhCMkiyQX6YXso4Fe2T1K34zfEIaPDwgcbd4iBhjx+WF0ee4fzf32D3QxtrsJr80
         ClxrNPcPZnhWr0nNsoj53TnhfIptU/suSaqHOYhS0rZHFjJlGu7LwkcjJLG7CGMavN2S
         geYarYHp+tZo7q6MsJ6a0V+rQcNdEiDYo9xzuOIK9aXvP8SATZC0blCbrPqtOR9T6hQr
         uLEA==
X-Forwarded-Encrypted: i=1; AL+hErFAszuHhFJCVVxDkunRzpphJrl601bUKOIbRlqDqhvpnP7FdMAGyc7eZlJlN8iOTqetEEjXkmkmFdex@vger.kernel.org
X-Gm-Message-State: AB4q+uFggiJ7JrvjHnKqEdGLWGwAr5h/djqM5qd1TWROLaSjDQb/inB3
	dd2baaUQY6xuu0qQPfk8c+wyCRy8KOq59ImBnsm4xnyY5MtBz+59zT9Z
X-Gm-Gg: AZFdTZdKbQVVN1GQtSYW/xsBuYQwHMvS9pvIsXpPs/P4HzadwqigK4lFKaItuPYdLR/
	7DerjSFsCL94jyv+xkJznO+7JGFjO+tbNubyuACfFz42ir+sFtFVtq0AAB9VHA0NSRPR8GXjdhD
	kADmtRDU2kw/kRvgqWbwPZApGXbjq8BqCMUuvtQU+R+//NRNLQgyPY7HOkU66nFkEOOxRzy3PyA
	ssJzfUWKpNw363v8EwKzDGV70nmk2GZPN31fB8BiY8fKYaqoDlaUuOYqnIDVJ4SVPERFm448btJ
	i0JUQ/246IAm5VavQMxrYCDdTokMo1V7/bxf8e0aetVo6ys4sVX/m6qEI96LUZml9Hrdf8uIPOR
	4IJ/Qjxy2UwqvCcQ/4+ZDomHUbXq2Oe52MadE06/ToWxbhILFDjtPxGC0psqxhqbtdK6pQ6hrSw
	RuTCn/tlpSBeJ6QJq2ytNehJcuu9C9OBHR22bt03B0TSjRgnd1ERIvW7CAd5OMKAMuhqT2b8l18
	HbuSxrXUj3tCd/VMKsSoeXJK95D8EUc4HlI6RaIXWqiWYtIjRzD9fbTFVzi/w3Wq6hbdNgV3UTX
	1EukpeZ1tOYhkY8VcZWqtRLeebqs+usRn6qoRJhTUPkzC3nY906MRkE=
X-Received: by 2002:ac8:5706:0:b0:562:5994:5d41 with SMTP id d75a77b69052e-56259945dfemr109930081cf.58.1798823626694;
        Fri, 01 Jan 2027 09:13:46 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249faef6c8sm272083416d6.2.2027.01.01.09.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:46 -0800 (PST)
Message-ID: <97f401cd60883a7444a00778eaea1377.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 16:58:23 +0000
Subject: [PATCH v2 2/2] leds: qcom-wled: add support for PM7325B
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
is the same WLED5-class block as in the PM8150L, so add the
qcom,pm7325b-wled compatible to the driver's of_device_id table with
the WLED5 handling, allowing the driver to bind and expose
/sys/class/backlight for the panel.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
 drivers/video/backlight/qcom-wled.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index a95eb6736642..49c32b6b30eb 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -1836,6 +1836,7 @@ static const struct of_device_id wled_match_table[] = {
 	{ .compatible = "qcom,pm660l-wled", .data = (void *)4 },
 	{ .compatible = "qcom,pm6150l-wled", .data = (void *)5 },
 	{ .compatible = "qcom,pm8150l-wled", .data = (void *)5 },
+	{ .compatible = "qcom,pm7325b-wled", .data = (void *)5 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, wled_match_table);
--
v2: split the DT binding change into a separate patch (1/2) ahead of this
driver change, per Documentation/devicetree/bindings/submitting-patches.rst.
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/

base-commit: 4282ca8931bba4e3ad7c7ff52be8daca1482aa15
-- 
2.47.3

