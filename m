Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813303;
	b=DPriuUCLQo1IjhAngXbPKibV5H24C1zZ3j79c6qYUMsEq2aePvLxqvlgKViTV2FcLLvi
	 jG0z11koJbvyVM2tLnsoolUk/xl1Wj2szsIFGsQ54XRzXGk7H8k8OXeZGksTHLueXWK4m
	 E3KrUbEc56NHqHo+Z9B5qzhSsIv4PMyceIb4PsusBF36Kf/FmYcO2q0qkHgrsYtUAYdIk
	 8yudfh9bfbzK3ApmTw+rBnLngJmslmepfMokN6v5qf9WIebEi4bvua3ugHonkRPAsiSBV
	 xEDU+a5Kpj4ilBd34DLsn+eoQQoUlm8ED9EDhD3XZE8G3a4vD4GZmDUb1AkiZTmHueg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813303;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KVXir/7JgHWMav26M4AOp+G6+H9rPoEWpcx6qlK/+Nk=;
	b=qQoydM7c6nGTVQtWf2AHC2Fzz7REici8FDHxmYr7j07+EZublkhZ0zBe2omU6SOnaQKH
	 YRM4Tfr+I0FAb779cgsaDiP9fWrBKKu1oWz/KnhcljOmA+kstr99LcKDersVFH6qdgO7K
	 9z3+SHM/KLqaf5YV4M0n9voMc+wPvxoyFKmuJKnrcZOnQJb0DhSZQlL6tySnRnp5KPY3O
	 KPnZjOWSJNnDEs1zE/YWqKZO4xUk56+wPfMu22zY4uFgd1gsxAcrwKCzzOmmgkzKUw0OK
	 2/2D5xdzpyooBFhtpoSVk5Bqu47+UBmSGbYPcB4hGdGvATjAPvn7fqJi3lVL95mMYig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6ZwI8rZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B60606A6B5;
	Mon, 21 Dec 2026 00:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6ZwI8rZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813303;
	b=ZiX8s1V6PJlXrybjiOUO9QDOEUprNfDPTX9v+ya8f68XrudXldN630z7BDmAPR11p1uV
	 U79FV+kOdfzpEl+FYBHSpNXh0hW6GLOyIpZ5z94oLAy5Z6qW1gVXpY5d0DUbUbgTHFVTe
	 4D80QmrJyeQhh4HDQex1OFeggA1444/qLRIonZM6Y7jF4qbSNqmY30qkyUuTeJqcgAj1N
	 +BHfS1mRR7OXBhyVwrGoVnrpMOLr9xDDU8pOyaon3HuWW7mLVaaVBa0pg7HlLwy1ySTpU
	 2lPzesHgwxcezTyr3Zu+DSjjiK2mqKUxEa/aC3AqZbxjUf7DsdpIsh+m1uptMdO0hpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813303;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KVXir/7JgHWMav26M4AOp+G6+H9rPoEWpcx6qlK/+Nk=;
	b=EAULv08/tqviu9m0nLJO/Tl0vBoJ5ZrtZqBkjMEX7yPQNGI/Qfmma6BL5xhjVmuvggSq
	 +K9bZbw7FNYoY7WJTuN6RSU9PlID1sS8BnJ6TITEqHM+wK0b0B7yFbmCgobJpD59Q7nGf
	 kDAVq2xwetRyC2bQrtcjFYdDYQECfAoD2Isi5v9nIoOhm+xgrMJc1o38QmQdJEMEFpdx/
	 YODiFynP22pLpH93uqOCr7FSmJYcyXeldfFTZyXmqt4N41k6o3YNccHfljnSYqrgkRilk
	 ax2PmAxzgkjM4r6sUAxqU7rHmcrDaI9QpsjiltJi8VG0YISJv4CuIRlNL6wwbgxqdBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04FE91F000DE;
	Mon, 21 Dec 2026 00:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813303;
	bh=KVXir/7JgHWMav26M4AOp+G6+H9rPoEWpcx6qlK/+Nk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=d6ZwI8rZKRJnoNzBFY3lf0Pi7cTiAgFy3+ogFavaIhAP8kjXvw0O+lu8HJoCi93el
	 /KfwL4Wbp/G/Ue8k/bfef0f5Q2H16K1Xc8CqMf7IqnugF670q/LhBOhmXme2SYtx8r
	 GyMPsNgIYo+S7xW/Ft14iSJnYRapJ1Ox0z5V/a3AxZfy9KY1guMtqPFCnhNTAF/RIA
	 LnOzgTDySRkfa4Q+AFuTqIGakWMpkHl9F0EL4uN1aHWlSI76fN256CmIQxKQFb50Oy
	 J5Vh8EInOz5gL7LtyhoUM1ux3enZTQ8FH0DC6fH0P9BPHjuK1trlMR1f+liK+sxXzP
	 Xpv2YG1vDI8MQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A48055E61;
	Mon, 21 Dec 2026 00:35:02 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:35:02 +0000
Subject: [PATCH v3 1/4] mfd: sec: Skip IRQ handling during sleep without an
 IRQ chip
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
Message-Id: <20261221-regulator-s2mpb02-v3-1-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
In-Reply-To: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
To: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
 lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813301; l=1699;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=5Pf9deFdjbkaIFhN7KW7Vw3u8zq23ZbLJpnSKMSP4Ug=;
 b=QSLe2mWSvHcTmfo2gC2XvjjvJoJf3eh/s8NhUY3TK1rzSJneDA1CrkHLv2gXyRm15j1j8lauE
 oTvjInmjoOvD3Da2rJ+G8RtC+YQGW7pxus2XkfM5XoxrKn5g4ipSOOJ
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The PM callbacks unconditionally disable and enable the PMIC IRQ.
Without an interrupt in DT this operates on IRQ 0. For S2DOS05 the
IRQ setup also returns NULL even if firmware supplies an interrupt,
so the driver could mask an IRQ it never requested.

Clear the saved IRQ number when no IRQ chip was registered and skip
both the wake and interrupt operations in that case.

Fixes: 360d15d6ef6f ("mfd: sec-core: Fix IRQ handling after resume if this is not a wakeup source")
Fixes: bf231e5febcf ("mfd: sec-core: Add support for the Samsung s2dos05")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/mfd/sec-common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f852564..81d8ea8 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -220,6 +220,8 @@ int sec_pmic_probe(struct device *dev, int device_type, unsigned int irq,
 	irq_data = sec_irq_init(sec_pmic);
 	if (IS_ERR(irq_data))
 		return PTR_ERR(irq_data);
+	if (!irq_data)
+		sec_pmic->irq = 0;
 
 	dev->coherent_dma_mask = 0;
 	dev->dma_mask = &dev->coherent_dma_mask;
@@ -324,6 +326,9 @@ static int sec_pmic_suspend(struct device *dev)
 {
 	struct sec_pmic_dev *sec_pmic = dev_get_drvdata(dev);
 
+	if (!sec_pmic->irq)
+		return 0;
+
 	if (device_may_wakeup(dev))
 		enable_irq_wake(sec_pmic->irq);
 	/*
@@ -344,6 +349,9 @@ static int sec_pmic_resume(struct device *dev)
 {
 	struct sec_pmic_dev *sec_pmic = dev_get_drvdata(dev);
 
+	if (!sec_pmic->irq)
+		return 0;
+
 	if (device_may_wakeup(dev))
 		disable_irq_wake(sec_pmic->irq);
 	enable_irq(sec_pmic->irq);

-- 
2.56.1


