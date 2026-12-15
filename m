Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302080;
	b=0Pl9duoZUKzmOKjr8Lo/jdV3217VgnJYBuHwrpOG92WRYHJwbe7Rn9D8gcjpTyAeTWtR
	 FpVAt44t5aOiVk4GRKXH8cWGLWaVGYitDIeN6u549wZa+jN9wgGayySSIolzn46GmIHD4
	 XDF4nKkKVBvU+BOyuCulFh3fYZuucD4qOpSLXq4Tp4uJsrv5zVI7710iOeVgSQMPT5A5W
	 4D/UTCjXrA15cLF7+1b7x7vbxXJFuBcsSttqnmYzel0VcCySEUoP9QTSpkk5gGbi6+XPk
	 +v7+MXZLz7UzIkExJhZFGXd5mIjYQeNuDFxvVDH1KCEd0Au0wyJXrT5E8qkX0ILKoDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302080;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kEC6El6y/DZ/7EfwySk8wZxbGUJI4r05e0CcgcgMg/g=;
	b=aUz8fxc0LOa4NifFZeJBlzHcsgLC9C+XCtpvIqK5F503HM67ptJj8vuhMye4h7skAu3s
	 pGMsxeMopxxjf9CMll3IJBRCYPQHRrMVsl6R6xfffhjI+Vj6fDIM1J7SFmyIOXMJ80hoc
	 9qWPAjxxdrMK9cPe0ec0idHSSKZiIn6JUVJe+i4DJzrQ8uzjxJhNgEVSJl/hbVRupbmzW
	 d3TCoc7e9Jjn1r36vKTnCdWzjoCzFYStBaiElz6jmfvfuQE6xe6JqpqRNP/ls/ptifFvi
	 xtrxtL88+2CLum5Q/HOJ5a6N1wKnwO9rN5hrKU5euj/hrOMS32TuqBnG3A9zGSv53bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4nbFjmj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E34606A31D;
	Tue, 15 Dec 2026 02:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4nbFjmj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797302080;
	b=S26GC59y06rx1ybYwU/mqBn37rlTUYj1WsdzoteQb6PypypQ3ayCzoJvwKL9sIjvGGwI
	 N6KkP9xZKYXnKOKGO2ETqSIWWIsikw3Ll68lvEPQBvcucdktu1ZpB6QIofOq1BPwwJWxM
	 3vCeDyn7fWJs0Mfve3HRVJmFnVXJzRlp9Z7shITvmiex/4+zWSZDXwcUK2mq+3JeLiNi8
	 Kqz/eH+Nn+xGczxd5xwKitt43k4U5FfeUuAz5boF1pZql6gWMQK/O3aHhUjWIvy9Y2aRH
	 M3DeOgbRidRuMU/5ZUMJDWQ9Lgu0DkfzvlyXLrVIdxhXyus4BZZu6RG256dXC8WU7Yg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797302080;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kEC6El6y/DZ/7EfwySk8wZxbGUJI4r05e0CcgcgMg/g=;
	b=t4APuwSpGlGdWOBvB1mYNgCG0Z20HvSuKWIF7sMVwDDR0Hw12zfOLm6sA6SuTXzg9U+l
	 5PS5HG+3rD5+ma6r8VpubnOx/eI9Wf6kLiafpqTlIEtwTsLmKq28KOeSSInSREsEMdfP5
	 Ol57fQDvOl3Y70jQ0zUA06l4gFrURx/A0DZCPxhbRu5j96qfz5MfUMZJJlU/5LbVKIM8M
	 gb/s0kvkz6nH8ihBDJdGyLvyar4daCKt70A5Q5hqebaA1/joLYTlZmVS9r9bFFGvKpNoB
	 rin0RWLzRxKkUZMg2EWKYsz9NJ07xPIud/WfSeSCmdddXDfEKTAqdcyUGPU8HuAXvBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB9E81F01564;
	Tue, 15 Dec 2026 02:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302080;
	bh=kEC6El6y/DZ/7EfwySk8wZxbGUJI4r05e0CcgcgMg/g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=D4nbFjmjdulbSz/cVFTyupRnbc8u0NFYa60wehCELgXOUfpY6brg3QbivGU+V5YgF
	 Y69GKNL7en8kXdSO6KjHfpgdsQ9ifcXOrbdSkmP3PmmAa9S8P6JdMeJBgACza/P56B
	 RzP672QbCzvrfwH/jyT9kfQmgKGn+qkWOBpSui+1cnlPWneGMYzrYrmAA/2sTXb5jo
	 DMlT2sWZcu98X1349WP6WDgm7qeLBo3ll1pALLdlh7goRrU/jx7a7UR+tquVN7XmzG
	 2rqKB6ZxVr52e08SrED23mkh+lNz/FFCKTUaW6/60pZubwlu9wPr2AMyfv6iBDTlAu
	 aQVwjzxi1KEQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 586CE53F13;
	Tue, 15 Dec 2026 02:34:39 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 20:34:39 -0600
Subject: [PATCH] leds: lp55xx: NUL-terminate the firmware before parsing it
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
Message-Id: <20261214-kbug-l2421-v1-1-5f129dda9bdc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAD6nIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eyk0nTdHCMTI0PdtCRTY7NUMwtTMzNTJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaACvMMhBuAAAA
X-Change-ID: 20261214-kbug-l2421-fb536e685665
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, 
 Bryan Wu <cooloney@gmail.com>, "Milo(Woogyom) Kim" <milo.kim@ti.com>, 
 linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797302079; l=2342;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=vZ1LzSDc1PXVYqcJ03EmIYMPSqyscCvP5+nXlC61F+E=;
 b=PUAQIPC2e94lOAkvRVZn1DsRS2G/lX5dMvLGHn9ZOnbHzVnfl/PgHRDQKlEiFoVaAygLHUUZT
 a9wW/2FqNBUD/8Kk6Q5sVJaxlNx3zMH6dwKoMsaCMYvVlKI+ps4wQvS
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

lp55xx_firmware_loaded_cb() passes fw->data to
lp55xx_update_program_memory(), which parses it with sscanf(). The
firmware buffer is fw->size bytes with no terminating NUL, so parsing
the last byte of the program reads past the end of the buffer.

Parse a NUL-terminated copy of the firmware instead.

Found by a static analysis tool.

Fixes: 9ce7cb170f97 ("leds-lp5521: use generic firmware interface")
Fixes: db6eaf8388a4 ("leds-lp5523: use generic firmware interface")
Fixes: ff45262a85db ("leds: add new LP5562 LED driver")
Fixes: 33b3a561f417 ("leds: support new LP8501 device - another LP55xx common")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/leds/leds-lp55xx-common.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/leds/leds-lp55xx-common.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/leds-lp55xx-common.c b/drivers/leds/leds-lp55xx-common.c
index e2c55ce5d92b..a3be76318681 100644
--- a/drivers/leds/leds-lp55xx-common.c
+++ b/drivers/leds/leds-lp55xx-common.c
@@ -244,6 +244,7 @@ void lp55xx_firmware_loaded_cb(struct lp55xx_chip *chip)
 	const struct lp55xx_device_config *cfg = chip->cfg;
 	const struct firmware *fw = chip->fw;
 	int program_length;
+	char *prog;
 
 	program_length = LP55xx_BYTES_PER_PAGE;
 	if (cfg->pages_per_engine)
@@ -259,6 +260,11 @@ void lp55xx_firmware_loaded_cb(struct lp55xx_chip *chip)
 		return;
 	}
 
+	/* The firmware data is not NUL-terminated, the parser needs a string */
+	prog = kmemdup_nul(fw->data, fw->size, GFP_KERNEL);
+	if (!prog)
+		return;
+
 	/*
 	 * Program memory sequence
 	 *  1) set engine mode to "LOAD"
@@ -266,7 +272,8 @@ void lp55xx_firmware_loaded_cb(struct lp55xx_chip *chip)
 	 */
 
 	lp55xx_load_engine(chip);
-	lp55xx_update_program_memory(chip, fw->data, fw->size);
+	lp55xx_update_program_memory(chip, prog, fw->size);
+	kfree(prog);
 }
 EXPORT_SYMBOL_GPL(lp55xx_firmware_loaded_cb);
 

---
base-commit: b59f5b4ad729d93bdee9fb7fdad39427241c7e92
change-id: 20261214-kbug-l2421-fb536e685665

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


