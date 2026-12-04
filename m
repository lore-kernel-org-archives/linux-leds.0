Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395242;
	b=hccYKh/BfL9lfh+WhTldavvUrNHwtePWYxmMjmEbf/A3lj+tLMI4C9At6JvU8kTUiOoS
	 D/GpJqieTzizR37LwXopqrLHtzECsJv/ONgwKx04RwhGXW5Fso69IwV/YusY1q8rYGf/V
	 ZlKb5wyT//kOESl5u977aZ68NJ26em8Ryf0Sba4K89qTObOyc/Q/vMgBty2Re3e6ivoBZ
	 uf6QtZ/3c8dExENUPazFqkMfCKXuVPhsAkVJsyd5iMjccb4og7KRHq4OpAQbMbwvWgU2Q
	 wAEHd3ntr+gvGBPnu9aBfzyypcAbtozBx+upWBGxUE2aS3aSh4OhtGR4JyjalfjafTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395242;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y7gDfUNkGQFg1aAt6LwrSlnC26T7HaVOlvqwaBnH+fw=;
	b=p6Sltsl76NoNzevTtZz+UCS4NqGPsZGljRIelvLSBQEDPOlUwxNSQm6iHAdoQ3PqIIou
	 Ouy/4G6RKP5y2dKUN0Fqe36P2aKrVdpVAx0JaQ+yspqRnSf/5X2j6aaYi38feoEG2RGbS
	 16dTtVNp0rI0yadtgrS/hYec73xrLN6TbWgfmPNKRgy351i/+cuYZ/kF2Dpz+yP8zXfH6
	 EbPqtm45Eblyg+Hpw3REryEAOIaLGKOSxI9l5Y6JEwZOP5ynLgR82SMkOFD9DxNz2GHL9
	 NAJWEb4pw6PykRFRiWhmEGpxGIWOT0ueLe4A5+XLe95vfRCMY8Yt/eL/DfV4EiSto/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fJ/Aah6C";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF3F606A322;
	Fri,  4 Dec 2026 14:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fJ/Aah6C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796395242;
	b=FijZl/7Gg13SEwyFcAwZ3sHC0JPRP/QBGk+5oOw27I/KD80jjRA0jQ5KlTJv5fQI7hJw
	 pjsNlWBWYO117wq1+FMvcHxxWe7KRHKmbRTu3pZv6K09jzGQdRpmORTvtskSf4rPEQuTf
	 rYByBJILBUngA3HKKUS733fWU4JKOKiRnYHl6qkeEccA6GjOSDpHOfdj8K9ySpM1ErQJU
	 UH2IWqDszwyK0XojZyJHxPO0MN3ZkKPGq2Z9ZHZQyK8/Riu7jiHeurTM2hM4HKqYyjvGv
	 GjPJwZpgax+1BVldVpwF2AOrSVRmFaXLfcQ2218alEBKCegOTf6mCUdDhQeDHBLr5zA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796395242;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y7gDfUNkGQFg1aAt6LwrSlnC26T7HaVOlvqwaBnH+fw=;
	b=MqbNlxuHD8A4lfVgjuMeAuVtB73Hj40UISCglQ96lbx020hhncBfL84GAK/kjX6f9akD
	 RDoyDwmsToaymEZcYx4tzDfkl14uoelstgnoU+l2BUSSuq2Bg/f1Lbsr6tVbHNVAazZ83
	 M0QcZgKElOqgxcCkHdluoEm/BiVcrD2R2O6z57ltsdGpWkVrI37nN83QRPM/5WunLaYCQ
	 IhnLRJkgdiwOjZHDCifN8m7jg1Y7ua7zvafLOk6wydeh7ecPrmNX6ohPJJLV8UyJrJZA+
	 zzvaNoGGvincit2piu3gZj0X6SQDXpe46J1AiRy3vO2kDhiRUiYce+PVHEz2iKtPsDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 616831F000CE;
	Fri,  4 Dec 2026 14:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395241;
	bh=Y7gDfUNkGQFg1aAt6LwrSlnC26T7HaVOlvqwaBnH+fw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fJ/Aah6CBan9dAhjqytHddE1fScY4JjyEQFMvEVaV9FaZS6wCp0xCS+Fxbhv0kUq3
	 F4HJn87tUWQ+KRPLwmdR//4XfO/ocYvdw0k0BADdJUeuMa2Te0Xdoq185zrOUp6Nq+
	 fk3ISEW2vL9dZDexJ6omg6C2HeO2QkakGtzlsvrZyg4F8t/tzK/dGTriqnqUT458J4
	 c/KyCDXoVVvKCmBg0wXav9VLO28R/cip7/kIbxPCyBYpqy6ZvO+B0p+lLeVko29xMc
	 4Mf/JqBQUChiWSzigJy0MRs91Lr/jKUwWIvnCMIgtDEZ3cvAEV/+tFtIqkTKmNPpdy
	 /Ax0+CDUmQe9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E30294DB53;
	Fri,  4 Dec 2026 14:40:40 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:40:36 -0800
Subject: [PATCH v5 1/4] leds: rgb: lp5860: Fix off-by-one bounds checks for
 LED channels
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
Message-Id: <20261204-add-i2c-support-for-lp5860-v5-1-4cba58fe3c5b@gmail.com>
References: <20261204-add-i2c-support-for-lp5860-v5-0-4cba58fe3c5b@gmail.com>
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v5-0-4cba58fe3c5b@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Peter LaDow <pladow@gmail.com>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796395240; l=2197;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=YmdSXz+NgXNDv5SPN3E7IDm40UYKnNjYw6+yGOZKWUQ=;
 b=4hjE7uqBcyvS/J5lETSc1TDjkM2JaZFbzxp4X4Z8uN50Hyg5PpSprgFA/3w6y3Eq4vaSTKxYE
 cjE1Eid/RH1CWHlLsKjo/HmWszR2QYNnoRaW9piUt05oLTLrIva4oiF
X-Developer-Key: i=pladow@gmail.com; a=ed25519;
 pk=GEdL9uXOAV0PnykeFpXX87oqKs0/Ac0qAUc4Oow7WN4=
X-Endpoint-Received: by B4 Relay for pladow@gmail.com/20261120 with
 auth_id=1585
X-Original-From: Peter LaDow <pladow@gmail.com>
Reply-To: pladow@gmail.com
Content-Transfer-Encoding: 7bit

From: Peter LaDow <pladow@gmail.com>

Valid LP5860 dot indices and LED channel numbers are 0-indexed up to
LP5860_MAX_LED - 1 (197). Using '>' instead of '>=' allows an
out-of-bounds value equal to LP5860_MAX_LED to pass validation.

Additionally, in lp5860_iterate_subleds(), when fwnode_property_read_u32()
succeeds with an out-of-range channel, 'ret' is 0, causing the error
path to log and return 0 (success) while leaving the subled entry
uninitialized.

Change both bounds checks to '>=' and separate the out-of-range channel
check so it logs and returns -EINVAL.

Fixes: f0a66563aa2d ("leds: Add support for TI LP5860 LED driver chip")
Signed-off-by: Peter LaDow <pladow@gmail.com>
---
 drivers/leds/rgb/leds-lp5860-core.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/leds/rgb/leds-lp5860-core.c b/drivers/leds/rgb/leds-lp5860-core.c
index e21d5f2302be..0ad99d11dfdf 100644
--- a/drivers/leds/rgb/leds-lp5860-core.c
+++ b/drivers/leds/rgb/leds-lp5860-core.c
@@ -24,7 +24,7 @@ static int lp5860_set_dot_onoff(struct lp5860_led *led, unsigned int dot, bool e
 	unsigned int offset = dot / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
 	unsigned int mask = BIT(dot % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
 
-	if (dot > LP5860_MAX_LED)
+	if (dot >= LP5860_MAX_LED)
 		return -EINVAL;
 
 	return regmap_update_bits(led->chip->regmap,
@@ -114,11 +114,18 @@ static int lp5860_iterate_subleds(struct lp5860_led *led, struct led_init_data *
 		}
 
 		ret = fwnode_property_read_u32(led_node, "reg", &channel);
-		if (ret < 0 || channel > LP5860_MAX_LED) {
-			dev_err_probe(led->chip->dev, ret,
-				      "%pfwP: 'reg' property is missing. Skipping.\n", led_node);
+		if (ret < 0) {
 			fwnode_handle_put(led_node);
-			return ret;
+			return dev_err_probe(led->chip->dev, ret,
+					     "%pfwP: 'reg' property is missing. Skipping.\n",
+					     led_node);
+		}
+
+		if (channel >= LP5860_MAX_LED) {
+			fwnode_handle_put(led_node);
+			return dev_err_probe(led->chip->dev, -EINVAL,
+					     "%pfwP: invalid 'reg' channel %u\n",
+					     led_node, channel);
 		}
 
 		led->mc_cdev.subled_info[subled].color_index = color_index;

-- 
2.43.0


