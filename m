Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074366;
	b=ZpAdL2LHJpzBCKrZ3xWk5sA1auZRfVPaJAqr3hCGLlnGRn795R9G/7ceJiBfCZNm5tsj
	 By/3f1Pckb11SddEFqaRHr+/9BJQSUuJYk/6Tk5R63JBaVvmdA26dZsxzuvXA4UaTJwfh
	 dfkSbKcyC5Mg6q0CqYpnlI+fIMdG7oK3ElT/fG8G85GBudu4CewBiPMekM4iO9CjQo58e
	 IIow6egFh5adxUJ2AeedPYzF/8qJqp9SvKfY50uC0Ha8YwHgq2lNPX3DesGPj4T4t8R+c
	 hKWEJOx6zdqfsKn4XJhBx669Rbdu5iKi0BG1zxxKwB7upK0puXwd85KnfdsInNtB2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074366;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RSVr/cI0Dk0+feyFtHVo3WmoaxFdQEaO4BHir4dRNyg=;
	b=TLDXnA/Q5MusZTMJeeyVlGgzPUvWTqNcpDrHm22Z0e75Dgz5iy10jMn04v8djrWpvMqC
	 0AEHlUxsmlL+9+chOpYfo5cnBck6ukJwKCpW0T4syvVAiZg0tTiCMvA+4TptBCMn4dUSb
	 bsnFblxz+HkadNd9efNg4W0giaUR8sPj1pptOCxHBJFs8HsTv9UAtio84KRDTiBv4vmfS
	 now06Vash981jJZPQSKm2+xy2NSl+OoT35bNuwfAMYVTEle69+ZnoIMagqV4rMglIrrIa
	 jZ2keMcmYwWlpN/gk6MRfsQwD0TN6GPG/mdmGLM725NksiRmTQcDvNOpV0Doexgf4sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="d/dP+L88";
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EC4606A325
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 11:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5EC4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=d/dP+L88
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797074362;
	bh=RSVr/cI0Dk0+feyFtHVo3WmoaxFdQEaO4BHir4dRNyg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d/dP+L889UUJX8/P+ja3ZbQ+Diqr77CjxaWYVQRilzJBx79w7/wNqnZSeY3zW6HIF
	 ECRx/jnuvykot9Z0L4cOEAJSD+Mfk8zW0a/vSpb3iNXo/K5ETHckRyD8VMS9ksdfyE
	 B2RPBHxProBrwQZy/rSUino3gEqFHfIRjBcZKPdw=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 4D181695; Sat, 12 Dec 2026 19:19:17 +0800
X-QQ-mid: xmsmtpt1797074359tp35vq4en
Message-ID: <tencent_C7BB84C734AEE5871D721BCC408745F40C05@qq.com>
X-QQ-XMAILINFO: OZMlMiGBv3y9Fw8JUWgJQHa1CHd0NDKpQmph8ZdOocRZBlYkbnQRE+J0/nqiLO
	 hQ5NYjs/4/KnDSrZpO1HkgC3OQhZS4rrj8I1qBg4iurxWzxqTAH77/k9hQLKit4s7GeFx669XeQp
	 iUQ8EQ5TRgKPhBJlggaSq/H47+BICIRsHLA1mmGRDYBUr8dQf3rvJWD31tSCVN1CkDoV4KsCkzHy
	 OJTEeTWn2a5IK5tIGlR0gxAQz82SKaVPnaIgIeTiDJyjVK4ztKkb5/iOflykarku0qR1inEfedWl
	 FIg2XNIbLrYPXiM5OxZCGD/hSbNAqJ1wljHL57KzE7nxiDYcgwTIDpSOOnG7UqmzqKihzY6ydWPk
	 wV6mOAk9mT0fg/IM8q7x4irSlcxW+4sh3J5hALNFSP4+NtdmXhWuwSw8uDUcioMw7j5VG3R7BDE0
	 kO/yz+NX1G2uXBHnfz8rWoxTkpScxIdYUk2k3h3H9BPFj9m7MosIEgxUHvvPZRqv+gGiLzMcISVT
	 FfAWKcO5dMz0jTLAcEOI2omawYpIDYlCuTSbZDJsr9bvgW/USsTNwUsnwSv4ah+SgetfNIFjjS9g
	 CR0Opi06wGABgCwyKEh8j7eSU7rP0vkJIu4ZJMPMCosp9rb1cfqi3Wh4tWRQvDh4eDWjREAYFOlp
	 /gOgrPZN61SSdC4GIFkhWfVnyBJWaiwdrqltinJNUZnPffbtoRCkT3xDj0u3C/5andK3gb6sqrca
	 Ltwg6yq7Jw5sXr4NtDxVmsLFYnmNoRXpl0+8JCm6H3B1YrFAAFYyS5/5Hlr5R/PwvP8DTHivHUvC
	 Vi1yHjJDLG4jcUQr53R3iDb0oaXCDFsfyxVWU5QjPlqtn63J4TleQBck31Q2L/1iWyPi6LL0pFmH
	 ZOpEm4rSSSnWp70FuMw+xWDvqW3Ekc0tZhXeaq118N3NUH9lbkq+W1SR/FlED2FR+n3yFIiSuNTJ
	 7pulNJdvuXKe6XK+SB7YLHTGMLSK54nRg9VhjnoOxHJLEPHlbFHcXOwRZlt5PDTTPMbz+/MLPsPU
	 pGax3+siOje9tf6P4yraKT8/geR9MFmR+nk52twp8vm0j3EsmBq9U7sirlBYg3JN650ee9EyZvgv
	 3oFC24B+npZyyOtbru926EQNWKY2IPOKDVWmWx
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-leds@vger.kernel.org
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Griffin Kroah-Hartman <griffin@kroah.com>
Subject: [PATCH 2/2] leds: el15203000: Keep the mutex alive until LEDs are unregistered
Date: Sat, 12 Dec 2026 11:19:10 +0000
X-OQ-MSGID: <20261212111910.1837712-2-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212111910.1837712-1-chenglingfei@foxmail.com>
References: <20261212111910.1837712-1-chenglingfei@foxmail.com>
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

el15203000_remove() destroys priv->lock before devres unregisters the
LEDs. When the LED core turns off an LED during unregistration, it
queues a brightness update. The worker then calls el15203000_cmd()
through el15203000_set_blocking() and tries to lock the destroyed
mutex.

Use devm_mutex_init() before registering any LEDs and drop the remove
callback. Devres then unregisters the LEDs before destroying the mutex.
This also handles failures partway through el15203000_probe_dt().

Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Fixes: fc19967bcb8f ("leds: add LED driver for EL15203000 board")
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) under QEMU with an emulated SPI
device and an artificially widened teardown window. All three unpatched
runs reported DEBUG_LOCKS_WARN_ON(lock->magic != lock) in the brightness
worker. None produced a KASAN report.

With both patches applied, normal removal, partial probe failure and a
forced SPI write failure produced no driver warnings or KASAN reports.
DEBUG_DEVRES showed that the LEDs were released before the mutex and
the driver's private data.

 drivers/leds/leds-el15203000.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/leds/leds-el15203000.c b/drivers/leds/leds-el15203000.c
index 1dc143f68e04..e5e53c4c7787 100644
--- a/drivers/leds/leds-el15203000.c
+++ b/drivers/leds/leds-el15203000.c
@@ -283,6 +283,7 @@ static int el15203000_probe_dt(struct el15203000 *priv)
 static int el15203000_probe(struct spi_device *spi)
 {
 	struct el15203000	*priv;
+	int			ret;
 	size_t			count;
 
 	count = device_get_child_node_count(&spi->dev);
@@ -295,7 +296,9 @@ static int el15203000_probe(struct spi_device *spi)
 	if (!priv)
 		return -ENOMEM;
 
-	mutex_init(&priv->lock);
+	ret = devm_mutex_init(&spi->dev, &priv->lock);
+	if (ret)
+		return ret;
 	priv->count	= count;
 	priv->dev	= &spi->dev;
 	priv->spi	= spi;
@@ -307,13 +310,6 @@ static int el15203000_probe(struct spi_device *spi)
 	return el15203000_probe_dt(priv);
 }
 
-static void el15203000_remove(struct spi_device *spi)
-{
-	struct el15203000 *priv = spi_get_drvdata(spi);
-
-	mutex_destroy(&priv->lock);
-}
-
 static const struct of_device_id el15203000_dt_ids[] = {
 	{ .compatible = "crane,el15203000", },
 	{},
@@ -323,7 +319,6 @@ MODULE_DEVICE_TABLE(of, el15203000_dt_ids);
 
 static struct spi_driver el15203000_driver = {
 	.probe		= el15203000_probe,
-	.remove		= el15203000_remove,
 	.driver = {
 		.name		= KBUILD_MODNAME,
 		.of_match_table	= el15203000_dt_ids,

