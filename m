Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069945;
	b=tNI+6OFVAAZG0KWdDfexqBu1UisQDJFzIcIZHz/6qYRKfFdbrDlb07i6DM+0wgqNwf2Y
	 xgLy3EHorhjin/SRJ/u2iylb8MRvTxRWXfP6+zXEU/BRLye6JE/JwFFGqQ8VRQue3Bp4f
	 w4QPTOCKh4tII5pWTVtX08ebdbJ+50HFGVIshcSd0CxPgvXFhnb+FyzbqWIT2ez9JCtoq
	 mlhtk4nrzxgc4lH8rQpnsdD/NmwafM7tAdm2xEbskD2xoxrm93kkYMjihAiZrzeuGS8Jj
	 S68O2yXLP9b2tSjQc9ZitWWamkk69vJqJh9KG4GDkris8Nip4EmVJNINZW0VwU1moeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069945;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OwZ6YV3TnOiIK2fU8oZoteb4WH0gvHtWUr92voBn5Po=;
	b=mcCdMng6qeZfWZ9Y6JwRlwjXfOaii5wUPSaz3VwDmAPKk8EH0EwOknPeoQZaorOKn+Ru
	 cjvZxPTBrWyiI4Ky9o3ItQd7o5/zaYb+LdrtsdVJKW4TXPT7/sUF4+niakqlSnHDeH9AG
	 BQDlnLpDJHSP2xfs7EejFXRBk31rsYNwoeLeT3qz2RlfjFzYM470m1yUIXj+P+Pw1WcIp
	 1qm0az89gpvw08AT+dUjHvhjTwdsiGUU8mLpidlu1n2SeZnC5roF+yKrl9PYZGHQLrIxd
	 /HNqg6g3mzMoVRQsOYaHTiMtw9Bo+AfcLpfgn4PGvq+dIZY2v0HSCbSG1HZpUO73wag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=lnIBa8Jo;
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003D1606A31A
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 10:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=lnIBa8Jo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797069935;
	bh=OwZ6YV3TnOiIK2fU8oZoteb4WH0gvHtWUr92voBn5Po=;
	h=From:To:Cc:Subject:Date;
	b=lnIBa8Jov6Ii+05QoI4BmRS06qPQcCyLR9R7Kal1/faZuoROf6HyvrxN+xf+DCEyR
	 AmWK86q7gJ1JhlONMSbEYBuHq6QOmMH4wDzCrzhhU4q/otQZ8CE9GvU3gRxha6YOQm
	 KPpMdUbi9xsiOxqrheIwod9AlYVs5lI8mBkjpAag=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 1608E612; Sat, 12 Dec 2026 18:05:32 +0800
X-QQ-mid: xmsmtpt1797069932tjwmnowck
Message-ID: <tencent_60C1F675264517B0ED7998E3B07EB8200109@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeDXU+O4yvvU+agWjtPbO/88T7dkGr6CWEC2GO/noq91eK3SjMbs
	 V+oy5zJjl9XONL+jMGVDLqVMAcNpZIM4z20qDYbuGq7dGt0lTiqkQcMRSMwqgV6t6KdIJiBggVdZ
	 EqjgiOV+K/mubUvrAjLPTM8DDhXIhwyjCiVAeCLwQxTcg8tdBButAehchl22RNzPrb5f9dopYkuh
	 adAzUwCoN6NIAtLok5wuGKQHFnBsw7MuTUovt/txSw8phzgc0qRQhTwS3iqXfunR1fUjsOPNPDV1
	 gcvW0C+ji812P+g0qA3Zi6MBqsWHsO8Uchl0JHoVw3lUnOYT6j4W6ZxXRcwwZLshzo0ipInKn6xq
	 7VH+onF9QMjgPIS/WODTe4tCs6d+537e3Y9eRM1Q1K5ehlew+0VClFDOyUqQCRofwAXIDY1UDwNU
	 jcXxW4dPA8yfhRYXrAqp1mmKke/3WZiOxkgTz61Mp55GdB81bQqs5RlI7OT48MWMerWJIScDHO7R
	 sHU9wr0LPmkD5+D3WiD4Znl5P78tAyjPrWtML/rVwdKDmydj5ElK2bq6vPCmE38Q5+sqwjFgdaNp
	 nmWlXjVRJFpeaw9oYcXSdWGsWC+G/1g73wyyXVdMexQKIObxLNfTif4DIftHPkSzZ9XCAzeIhRuf
	 mz0ETCoTObcXwPuA+EN+u395eCVzIsYgDXrtchx8wlNhaw3BDGjkH4aQb0uwUKzhasdHlaf2DjkK
	 jGzT/X8tHxSJMpMJoUeIpMsf5YboBxYmbGZu7/XOPvMsKAzL5tTjfQk87AJrY27Enf6oYJRsh8W/
	 GOSNkFIIypH1C9YHfA96ihIhdakVtM0hrYZajtK57c8qz5heSYxQVVnjx85LcSctAYE99uwtuTtJ
	 z6zmi0dPgKtCiQw7MkDPAz5DVZB30btFOLU7N5v0UwzqXx5P3XEHpnxw6CElefES7drZOpJD73Xv
	 QMydlWupZbcSvsXDDu4jQW80aRFJCBE+JzcC0IovI2+844fHkRRkt9Qn/IHGpBaNZFW4FJocgKB7
	 6LK0CIfItw/z1OU8CYDN17T8eBNNuqejOn9mvFYkppR7aL89eOUozZEriB2cWRpYhlao0XggdVfN
	 6izzuMp13qJjPkSIgmyI0EZHXQbVjJm8ZMYc4m
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Oleh Kravchenko <oleg@kaa.org.ua>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	linux-leds@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH] leds: cr0014114: Fix premature mutex destruction on remove
Date: Sat, 12 Dec 2026 10:05:15 +0000
X-OQ-MSGID: <20261212100515.1562257-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

cr0014114_remove() destroys priv->lock before devres unregisters the LED
class devices.

During unregistration, led_classdev_unregister() normally sets the
brightness to LED_OFF and flushes the pending brightness work. The work
item calls cr0014114_set_sync(), which attempts to acquire the already
destroyed mutex, triggering a warning with CONFIG_DEBUG_MUTEXES enabled.

Use devm_mutex_init() so that devres destroys the mutex after all LED
class devices have been unregistered and before freeing the driver data.
This also ensures proper cleanup if probe fails after registering some
of the LEDs.

Fixes: 9e50d5fb0d18 ("leds: add LED driver for CR0014114 board")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_DEBUG_MUTEXES using a
synthetic SPI device and software-node LEDs in QEMU, as root.

With kretprobe instrumentation, the unpatched driver triggered the mutex
warning. The patched driver completed unbind and partial-probe failure
cleanup without the warning or leaked LED nodes.

Physical hardware was not tested. A reproducer is available privately on 
request.

 drivers/leds/leds-cr0014114.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/leds-cr0014114.c b/drivers/leds/leds-cr0014114.c
--- a/drivers/leds/leds-cr0014114.c
+++ b/drivers/leds/leds-cr0014114.c
@@ -228,7 +228,9 @@ static int cr0014114_probe(struct spi_device *spi)
 		return -ENOMEM;
 
-	mutex_init(&priv->lock);
+	ret = devm_mutex_init(&spi->dev, &priv->lock);
+	if (ret)
+		return ret;
 	INIT_DELAYED_WORK(&priv->work, cr0014114_recount_work);
 	priv->count	= count;
 	priv->dev	= &spi->dev;
 	priv->spi	= spi;
@@ -267,7 +269,6 @@ static void cr0014114_remove(struct spi_device *spi)
 	struct cr0014114 *priv = spi_get_drvdata(spi);
 
 	cancel_delayed_work_sync(&priv->work);
-	mutex_destroy(&priv->lock);
 }
 
 static const struct of_device_id cr0014114_dt_ids[] = {

