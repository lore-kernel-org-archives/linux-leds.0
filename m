Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230821;
	b=2dhr0ItjmTcH3uQ551vzgYoJkLT5tb2ZoSDPC+xgyXw1QQoDLXP/1kp4j1jZdjkmzDvJ
	 RC3ES4zY7OLeFjAKj6jR78/nQCT6w6PIuslXfmj1/LRQ/cOTlfaP33Fg8KNisfIhTETpj
	 bEX+qdXWVBIJ4jNyX55quCTVFV164v0IivSzJHvXF7j59oxWoJsWLhJcnKHMKUAaMBlaO
	 b9oHBHuWWtgSTXUDTtz+B5d0bomOZejHUJCHvSb9L+FHMHt6gwWEnT9yd6BsxzU0EDLRb
	 gcjNaupjUDv2e4oCiSUVABDQLklRPuIaxUVH0hjxR/2/V9v3jas4gP+Rvswl5XTPx5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230821;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ldHb/9d5hOhSNdVEbJA2Ngj57W8NrjDx6D6LOuzKZmg=;
	b=yVJe3AVvpfW6unAtYoZ3h8BM3OrlRva+MbNwYqel16Til2/txc+024RmRt1M1U6h+Kxq
	 GDx4zbApRt/2r+AjZruYyxqh5bJnqknYVTRQlcjxCCmltMWlHX2gvYPe8MAZe0qlqoLwF
	 mdvxrVPKsRVlmCytITotH7Qjz/ZM05za0zSxWinJ4KuFAiz5HBxFOWTXaU2+Oud+mZPt8
	 9sVcaXpOi6IYCYpup0KADwYHxW+B55YlC+xzDAxxHTC+GFzXKBpo1GDgdQBmOOSw+Azbn
	 g2sZrJQIV1G8loCxo7X7vWQ6nyC8DAvb5rnulS1i1K5buThYLwWxTuV/dy1nLJNrAmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKiDBZO4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430ED606A325;
	Wed,  2 Dec 2026 17:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKiDBZO4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1EA1F0089C;
	Wed,  2 Dec 2026 17:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230820;
	bh=ldHb/9d5hOhSNdVEbJA2Ngj57W8NrjDx6D6LOuzKZmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NKiDBZO439YTwg8Y701533vYZ6P1AA5z1eeKQwHAkQtLMHA207VWZ30HvpZF2jX/8
	 VIJeLAx99q7JPTfbU40lHcMiWFieYUF4cm7zcoooc0Q1MvJrxcyS0PxwPxXK7cy6R3
	 zTOqxzCwA1dPgsxigQGQI0HEViIXHspxxbKLGG/Fe0U1f03szpGyDyGJZ2WXHAm5yL
	 MU9PZvsGxZqUGoODammS+S9GC73EABvNJ7L8hji/aP8G2dU/8r5Ori24opg6TT+AOt
	 qfM60d/dojMFrklYUG7USpPbpxp762kLL94xl1/Zu5+nuCMgGZCQH9ZG6mUio9gPet
	 lC/MI/gnEqRww==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Wed, 02 Dec 2026 18:00:04 +0100
Subject: [PATCH 2/3] leds: flash: qcom: add PMI632 flash subtype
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
Message-Id: <20261202-topic-pmi632_flash-v1-2-b4a092729377@oss.qualcomm.com>
References: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
In-Reply-To: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796230808; l=1312;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=Z4/T4AWSMmadecwdgMOGLC6AoN1DAlZRn3/u4DMPLh0=;
 b=N92Tpc+xeerJt90aXMeajsDRa0cYcItmwkxHdK5ggDcfZhqqfUvCTBZTNMEYxbLsd9zJbOlNL
 PMNJgRbDB0VA4NH+gv9cyR4uWmhYkWFo1w1wjn5lME3Ky+hqUDPxJFw
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PMI632 features a two-channel flash controller.
Recognize and accept it.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/leds/flash/leds-qcom-flash.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/leds/flash/leds-qcom-flash.c b/drivers/leds/flash/leds-qcom-flash.c
index 847a141271dd..34e1705968f9 100644
--- a/drivers/leds/flash/leds-qcom-flash.c
+++ b/drivers/leds/flash/leds-qcom-flash.c
@@ -23,6 +23,7 @@
 #define FLASH_SUBTYPE_REG		0x05
 #define FLASH_SUBTYPE_3CH_PM8150_VAL	0x04
 #define FLASH_SUBTYPE_3CH_PMI8998_VAL	0x03
+#define FLASH_SUBTYPE_2CH_PMI632_VAL	0x05
 #define FLASH_SUBTYPE_4CH_VAL		0x07
 
 #define FLASH_STS_3CH_OTST1		BIT(0)
@@ -892,6 +893,13 @@ static int qcom_flash_led_probe(struct platform_device *pdev)
 				    sizeof(mvflash_3ch_pmi8998_regs), GFP_KERNEL);
 		if (!regs)
 			return -ENOMEM;
+	} else if (val == FLASH_SUBTYPE_2CH_PMI632_VAL) {
+		flash_data->hw_type = QCOM_MVFLASH_3CH;
+		flash_data->max_channels = 2;
+		regs = devm_kmemdup(dev, mvflash_3ch_pmi8998_regs,
+				    sizeof(mvflash_3ch_pmi8998_regs), GFP_KERNEL);
+		if (!regs)
+			return -ENOMEM;
 	} else if (val == FLASH_SUBTYPE_4CH_VAL) {
 		flash_data->hw_type = QCOM_MVFLASH_4CH;
 		flash_data->max_channels = 4;

-- 
2.56.1

