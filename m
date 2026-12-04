Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796397316;
	b=OhyMPkXywEcf7h3w6dKErO7wYs6XUOim5DaTCnlqlThcYZBoauzLTiat4M+o3HtEzTGU
	 GUXTuLcvPRRjR4WcNr6+29hstF6eXW3UNDyxQW9tA6z65NEwkf8RZSFF6FEeAguZajDjQ
	 0z/1v1nUIo+JIRpR+pw1ecIf1xpNv6nWC4WdCyykbSgrgF97uxN1dOnUDw1tc08lQZS2E
	 IKOEDBp2AE0Fi422/xdrLlpPntXIFgvckEDNjjeHSn5Ln+WcXj+AKSMNSV4inyQdkV/3i
	 3WyML/F/p4OunQbQaM51adJCIrcRkiNu7aG0oHTjvsGEocEJmfIwvLvKfUh9L7M4PiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397316;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qW2C8AYRcECM7gA2GS0SzoRpgXRzZHo17Rj4ytLLnDQ=;
	b=AwJ5ysXySui1rMwSDhq/1wCXkVY6Ael9potU1IM1Fjo/c9bTjEg5hIdfqf9cSdIYZDta
	 bINkVjMExMnXE7ImV4Jw/zhDvT5lkfFBYOXnXmTCx6alspIWu4Exb6ZeqINCND/Hpzkii
	 pAYsDKHp2oRw5FaQyPnhElXkKpiEI0jgf+8iiXJh13xtaxJTgPDOOiaxdwssqQH26FHyX
	 tRgHiqAphdLiKcLDc8+M75uHTBXgVVnMHxcbVudcv/JbZOcTcoHezEK+cskbOirqlVCj+
	 Vr8nVriCE8xAKaOeFGkW/HFNeXpV/rhiRZRg5Rt3PyDLCCy7f+udXVHZu/xavmhkWKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRBxPgJl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D17606A322;
	Fri,  4 Dec 2026 15:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRBxPgJl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796397316;
	b=ge15+Dc8gYTMTX2s7CUrIkMxb7TPG6FAG4+YKsgiWKb1B1GHLa54/xq7Xas0OwiKJOb1
	 2tDllde+ZJL1fwQp4NBVHgY0Z3n+1PaG247CSAVt0uY5olqp9lJIbu6H+lGE3msgxBruJ
	 uLzkBH4vs9QgyhJinAkEfK8yWJQrrS196mBOgWCmUYboZPQaWGN8ehPTtdAiGMJH9/tKH
	 Z3VjbioNiaUzOW1gOlGVM9pzhYCOQXSpYsxHT8SJS/rnScnwFTA1/PeSbKRxDF/TK05/S
	 Fz5ByfbBgrlw9p7KoOIOxld+NBxR/H9lD58whkXxg00nMdBkgZgU2Gp1DgRFeKEKlRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796397316;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qW2C8AYRcECM7gA2GS0SzoRpgXRzZHo17Rj4ytLLnDQ=;
	b=Uc5B5zXbiadsacOeoTz+Mg/pruSogNfxjcqCa35JBWNXLRusgJNUWr8NoH749IO8XRq2
	 EmPvtAR3hJVp2rdHq3OYEfUtzA16O8Fz4v0d4vH6VOvXL9I9HL1FldoAzb8H1QqwO/upI
	 1dzPjncNIgpwtD7BRuy9DTrt+b0+YooI0gBTa+zNSvQUdhoR24YTKZTtUKNv7ofhg4rsU
	 BC0uxTuet/lZIRUEHw6Q0jTQuwiSUEs1LG0GV9sFZUMTKPcrziobRaFASqHLyLgXUZoVI
	 3905A8FYOhGS+0FjE1zPuJEkdRz0SDhpaP7GApWUQ/NF3bs2vTIratAu7Pyw+10QXIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4FE01F00897;
	Fri,  4 Dec 2026 15:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397316;
	bh=qW2C8AYRcECM7gA2GS0SzoRpgXRzZHo17Rj4ytLLnDQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XRBxPgJlSUxPd1Alu0K7A1Gia2KTju0jDTREZQK7ExZraH//iBtW0YrQYOPXOHo4X
	 1AV80DSrWcYyAKppjQcnfbhnG9NT2HAA1ab8NsIvcJEckJ9Zx5OCxxPYzbhzykDHaM
	 23JCL9rasImvNZIKH9mfKFweTGbQHAW+ojROeecJ5F/rQkY8OkDfGgJ2zeojLtI71V
	 u5uWe1dGTq2XO+E7/whooojaYGNA6OQ/epyt8vougz67I3sG0lR3iMnUefpGIry5uY
	 8+Sz9YsimLQoQkBt8BBxTSQCOOWAfZ6lQvLsGo3snfBCB8YsF7dbeENjhkxX40ghx9
	 dfcFwUWg5K9iQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CA794DB74;
	Fri,  4 Dec 2026 15:15:14 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 07:15:10 -0800
Subject: [PATCH v6 1/4] leds: rgb: lp5860: Fix off-by-one bounds checks for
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
Message-Id: <20261204-add-i2c-support-for-lp5860-v6-1-08ab1f8f4039@gmail.com>
References: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Peter LaDow <pladow@gmail.com>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796397313; l=2144;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=Lssm3shYuTROZA0eNhoLUoM1nZcJXtPJsgXJR9fOJ74=;
 b=Pd9v8TSzXnvP4s/Ox++JkoyCQCwfxY8NcFhJ2M72MplntYDDCKxcrrufUKJfn5eK36ShXRodH
 xV/7V6uYh2iDSZZYtdQ3tyIfRlyfZX7+RZVa9Hb7jnt4JCNQJk1CQfu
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
 drivers/leds/rgb/leds-lp5860-core.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/leds/rgb/leds-lp5860-core.c b/drivers/leds/rgb/leds-lp5860-core.c
index e21d5f2302be..e64bef73b843 100644
--- a/drivers/leds/rgb/leds-lp5860-core.c
+++ b/drivers/leds/rgb/leds-lp5860-core.c
@@ -24,7 +24,7 @@ static int lp5860_set_dot_onoff(struct lp5860_led *led, unsigned int dot, bool e
 	unsigned int offset = dot / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
 	unsigned int mask = BIT(dot % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
 
-	if (dot > LP5860_MAX_LED)
+	if (dot >= LP5860_MAX_LED)
 		return -EINVAL;
 
 	return regmap_update_bits(led->chip->regmap,
@@ -114,9 +114,18 @@ static int lp5860_iterate_subleds(struct lp5860_led *led, struct led_init_data *
 		}
 
 		ret = fwnode_property_read_u32(led_node, "reg", &channel);
-		if (ret < 0 || channel > LP5860_MAX_LED) {
-			dev_err_probe(led->chip->dev, ret,
-				      "%pfwP: 'reg' property is missing. Skipping.\n", led_node);
+		if (ret < 0) {
+			ret = dev_err_probe(led->chip->dev, ret,
+					     "%pfwP: 'reg' property is missing. Skipping.\n",
+					     led_node);
+			fwnode_handle_put(led_node);
+			return ret;
+		}
+
+		if (channel >= LP5860_MAX_LED) {
+			ret = dev_err_probe(led->chip->dev, -EINVAL,
+					     "%pfwP: invalid 'reg' channel %u\n",
+					     led_node, channel);
 			fwnode_handle_put(led_node);
 			return ret;
 		}

-- 
2.43.0


