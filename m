Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859655;
	b=Mv0tl7ehNyxzr9jmyaVbW4HtD+rLez4Oiav5O4x7YQzvczLBDxHHk3rl0WvZlXf5lQo/
	 XzEDm1JtOr8RkuYvnoL3oL4IRl6ZXgFhhnzrsjmDqv0bPiKqIV+TeXdmIUuV/o+GFyfIS
	 /PBWzI7x268UQsdAssNDYex6O22twKwQvHWl5o9iqzHYt08bLDNXVFKiwZj7TF6jHzG7k
	 g4Ydj1AHvw975qcDLf5z+sfp6VBgFN2XKQkqWsqH0i+XhUvkhSGa1JwI6QOPGOeiBF3xo
	 Z9d62Lxb/7GPg+wTzwxBJhy4N6pIo91fITZuDoSbOjxIk8riM7JzcYhk5Lnybhn2Fww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uhI3b58+TDRP0WH1yh2CPUSdBClYQA6l7nHw0V6+FAU=;
	b=YQ5rRXDc1MsVGusewYd9KsClAxCO5CIq643FBaIhuBIPQMQDeiojyn49JjK+XfTGOuuG
	 arM863ZE04CcR685esKb16kC9zdlC6Pt/+4KUt9tx66CAHVNax3kMzv8EUynwzXr9U9lL
	 xwgGIAaGz/FSbgWGaJGIcyqqP1TiiCsJDF7rPZVee1q950UQh5GULvQbfmXmz1OtnoVr6
	 GKb37yEqX4Sffhkitz8630r9sg869idBNkgQLRbvjpixt0K1ENSN9i6lOJ44nL0TcquDX
	 0fIenPiFJ/TxtNJPaH3qVR9JoFnPic4u8ufbjrr7eJEa0pYlVoO7RQzx2MTnsERS+Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ne2LQvrQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54129606A333;
	Mon, 21 Dec 2026 13:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ne2LQvrQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859655;
	b=jru0cRWMoQs/yfsATuFB0+9FgKirOCulNxD934N9ZQzKfvLVm5P1WqkhrB9p0BHjRO/N
	 L/kdbB9EUD/4rsShnqO7mk2xdB3uPVBNm8n+90L2mc6isxWYrgIsJsX79ljjAKJtNd9kL
	 6b64t9uyYEAhlqB1WhUtzzprnbjCvvt0yVHhhJB4LsAU6M4mW8FmlcESL6Kol8cKsU0fI
	 a0g8MhWRvlZnlWNzKLWDRDcjReQ7f4IVsSpireAHbrcfc5EUuPWprJaZQRtOHeEXnESWd
	 h+u0gSqjFqaEXpiCIE0g+SV1DMXbnRXoWmBDDTANwfUcd0fKLcZkpHxqKWxipuTjeBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uhI3b58+TDRP0WH1yh2CPUSdBClYQA6l7nHw0V6+FAU=;
	b=aRgfGaJP3cgiildbz+GNkrMdh6zMKePgZgg2DqId+mF/fTFLoTVCodOMEsSH2wfUwK7f
	 9ln9ol/B59PfFvH8WI79I0pX/mUn6+jm5dqFt4Qi5aoujNo3ylFdB5XvyoGh98PSHQ1Rr
	 BHr4YBOA2KQJqG2XVt+g3e/98z4bfFieDcESVtyU4qAPWcsuthiLrGWhJi3950v+4Dhlw
	 KNoVWUaAnxqw1eSRGJcDcejet/haMORaicdIBpMlROPp9C3QIkSJcp4GXj1TosTSKddt4
	 iZrU4SXea/Te8xW63dGZGGfqIfih27NWTkMdXdNHJSECkyp9/baSvBHqlG28FrcBDVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 392781F00AF3;
	Mon, 21 Dec 2026 13:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859655;
	bh=uhI3b58+TDRP0WH1yh2CPUSdBClYQA6l7nHw0V6+FAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ne2LQvrQ1MMjnWKEPU6tUF0pdM1gA5C1K4cN2prr0P6MysYNvzpnbjThEwWejpv0u
	 LcdG+VHGNs6j+ioUk0oGtigZsaRwN6627lcVpCkg+q/lnVHQZHqVSqw9w9Fx/s3mgD
	 AtMtcampV9IjqPclIXb2rRHEFUzjxZlVVl+ror5WazqAw9ThwCf7lQWdUYh0bqZhLh
	 L3JeoizGkZ2+M5l0mV6ow14riidHSG9z8tseEwcdR38t5mKmprxW8LbrkyPqryp/7e
	 /4tGgnuKymnLFV5mDG/Vkh8XZFNRNnOJ0t9gJ7MD+Pi63KsPDTWsocFOB2GIlqK5XQ
	 Q++K2pgdiy8mw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDA245628D;
	Mon, 21 Dec 2026 13:27:33 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:32 +0000
Subject: [PATCH v4 1/4] mfd: sec: Skip IRQ handling during sleep without an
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
Message-Id: <20261221-regulator-s2mpb02-v4-1-23b95da1b2c9@gmail.com>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
In-Reply-To: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
To: lee@kernel.org, broonie@kernel.org, krzk+dt@kernel.org, robh@kernel.org, 
 andre.draszik@linaro.org, conor+dt@kernel.org, lgirdwood@gmail.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 dsankouski@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859651; l=1674;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=yRmPzols3B0hH0x16nCDzROeUKa3VN23zsWoUOpdkEI=;
 b=j/htlj2pK7KtfXsYHCu6xv3sEmAkrHXrj0Iy3p1nk31b3ZxbG560f0GKQE2k6ZsLEapeoasCw
 pPjtEDVEKv4B7AOk2zaJRSBzTqQJp5A+Li47VVMUtAX8peUtVrZJWcA
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

S2DOS05 was added without an IRQ chip. Its probe could succeed
without an interrupt because the driver ignored the result of
sec_irq_init(). The suspend and resume callbacks still operated on
IRQ 0. Returning NULL explicitly for S2DOS05 later allowed the same
callbacks to mask a supplied interrupt that the driver never owned.

Clear the saved IRQ number when no IRQ chip was registered and skip
both the wake and interrupt operations in that case.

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


