Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063699;
	b=vHmKpHfEr3e8+5AZDqQjYDSDrU0kRJZ1FxMuwn5MHzya1HxP7/tHYV4hN/ziWnlbYcDg
	 bNPHmTUy3JHhyEAZCpv3jB4OOl44upzToZy34Dmitz8swRzjmAbHr4EjMGXdYERZOBKz7
	 i/BqfT8JHFdGz0V72TDcdXhJgoN0Nlh8q2U9rdOM5sM1iYLl2yBaL4KHii8A7mA66zjOv
	 sHPljiJQvMUirRLIcfSSFVW20qRaB5Ewl0r9KyMASLTx5Qi/DRqlEa2vTW9REEtuo8G7/
	 nvn3o+R2BfJqz4LnGp/7Q8uM0r8PuJsxXOWJpCr7BPj1eeuyC/9L0m3JVXBVtVdkQSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063699;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=X5in8L0KwEcoy59eDYy8F4uMF8XIfu6n2L1YSD6pEI4=;
	b=AT5mF88W365ZgXY2zhOQAUDvJizBAW5xWr3l/4i+WVIEKm8bkKd/8yIXH0CStW0It1mr
	 7tMnMV6EgQ6h7DPFhLqMMYvwN2AOCw9AolvuHYWORfI/+6lgWgxhDkjMqrp3h/UHPIlQs
	 d/Pznfsggxbmfy5ul/Dl2zYONBeCtjX2zol5GcDLAvqAbFsMFRNY8PBNRl8EZiR7GUDmb
	 c3EaSMbHhY1K9LP2yap3CA3zwfYk2q8EqTR/nP8Y5IrHZoDNjCr5deHLYOjP+Xz09TuZ7
	 EPHy5ohh1xxsI8JtZPLfe9hhHTw8lapG4MRyEVupr+AMX9a37KPA3Wl1JuY14WZK02Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=ySpcZW3+;
	arc=none smtp.remote-ip=203.205.221.233
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com [203.205.221.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9A6606A31D
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 08:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF9A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=ySpcZW3+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797063689;
	bh=X5in8L0KwEcoy59eDYy8F4uMF8XIfu6n2L1YSD6pEI4=;
	h=From:To:Cc:Subject:Date;
	b=ySpcZW3+FR5jzEfkqIS8/+Oed2530seyCGpwA5DiuAwS4yTp9dzpnwOtwFm8Knjls
	 i7Vc33TB2FEBTzZkeIegJv6qYuTwE3ms/llxkclRFEdnIQDHsAwxKsh2vsP0AK0HXM
	 LpE8W7zEkLpLrMNanN58Q4VBOHGOqU64l2P8/yhY=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 55AABA9B; Sat, 12 Dec 2026 16:21:26 +0800
X-QQ-mid: xmsmtpt1797063686thka7vizr
Message-ID: <tencent_335AA233D84A3C3371563F039007608E3A08@qq.com>
X-QQ-XMAILINFO: MnyA3vAndR/VXJBwtyAGFChGpqJzubGe4fZO3wJKH3t3/qHJNJKVN8H86sHQrH
	 zFpmXvLpd2PFi+Aswx4qbnz9UiLkZctV/UA6Lm52MxdUWF/asYQ7ceqQtEtSkr0g9wRqPVcxjYyh
	 7wGOiiEBpGce4jr/hxbYBKuKlU9QMmnQiXsCjSpF23pKOTcgvSdQe9bYKZiRXByrHHyMOyrD/QU9
	 RUvd78zFzjz/Vb52FD3x01L10EwwBXEI3MKBFtZw4A5M1bAglkUM942HaDt7JCoCg8nP0XiUXYpr
	 ZCYgcgvZiz2S9RLB4x6DW9oewDzuBOId8mjob9hKETq7zJQ7RcIdLzSq4v6vo0EwsO5XZIyvbWfc
	 z234pVTfhFabB+SOkSp7NAA8bigcsuOI2g/FMxD/502iH3XW3oZFl2Z3FSNCoW7Bux7xOqndvOA8
	 EgD8455KWeDYDxp5srFSY2KYDXVBC/2GSDg66mTKCMWYac3DM+nDXhEj+kQDBmhr5rnju9fjrvJM
	 /NaYw3gbkxkXNRCcdXwplTCwR51a6YrEKqLTuu4RSrdz8OBnCAyzomDAOFfImfA7ucUY3E3MrUoO
	 aWIpjFP+VkiRH7ye2DgVPrOUdbvpKuMyAh+ThLFLDoCd4pUFi9LRTi+tzAEVcXSWuNLAtkcgMxMp
	 Ra+nZeTbhJz4wpNtUiMNyjiheWjV9fYbeuae7jizQ+FeQaJqaKc0Yv934/fh68ND2fBccAehkBOc
	 scotBITyNqButFZBSfcDlbCJGCQVXSpJFkzxem3UDRoZIxg/2HbKD17XbUyoukJUiEZgo8vlJccO
	 tzmPyulF/c42DPTodumm5Di9uszdZ/JEMXAl2W0cB4NAe2zvUeIBtmO7Is/BpJq2ShkLd9rr6RLw
	 KzE68OQIL+jjx/FRerS+AG69XMvuk5AdHxGmlheM2fElne35XIbV4/YNuA32innZ66ZWtACRL1mG
	 eBfN+QXMbgzvhDtMdW4A6P0cYttOi4CjgMyQFuWaybHwjCh+rXuQ6iVCSwfd9QM/ZSxsbUZvqxzi
	 F8cFlhajhBNF/PcAI3M6FXUVNlSRXl79VViKXx4coMHOE2h2pZOmZQwrwykVSKK38PSllJKG6rFt
	 +qJ7qstPx7qwpNSJ2b8U9yUg3bOBQ9GOBjES3GySTdvehKbB4ZRKhae+/78Q==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-leds@vger.kernel.org
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] leds: sc27xx: use managed mutex initialization
Date: Sat, 12 Dec 2026 08:21:24 +0000
X-OQ-MSGID: <20261212082125.1033236-1-chenglingfei@foxmail.com>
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

sc27xx_led_probe() initializes priv->lock with mutex_init(), but
sc27xx_led_remove() destroys it before the managed LED class devices are
unregistered.  LED unregister queues a blocking brightness update and
waits for it, so the worker can lock the destroyed mutex.  The probe error
path destroys the mutex after partial registration with the same ordering
problem.

Use devm_mutex_init() so devres destroys the mutex after the managed LED
registrations have been released, including on partially completed probes.
Remove both manual mutex_destroy() calls and the now-unnecessary remove
callback.  Resources are released in reverse order: LED unregister, mutex
destroy, then private state free.

Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Fixes: e081c49e30ec ("leds: Add Spreadtrum SC27xx breathing light controller driver")
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux 7.4-rc6 with DEBUG_TEST_DRIVER_REMOVE, DEBUG_MUTEXES and
KASAN.  The unpatched driver reports DEBUG_LOCKS_WARN_ON in sc27xx_led_set
during automatic test-remove.  The patched driver completes normal remove
and an injected second-LED registration failure without KASAN, Oops, or
lockdep warnings.

 drivers/leds/leds-sc27xx-bltc.c | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/drivers/leds/leds-sc27xx-bltc.c b/drivers/leds/leds-sc27xx-bltc.c
index 9a5977b..e520410 100644
--- a/drivers/leds/leds-sc27xx-bltc.c
+++ b/drivers/leds/leds-sc27xx-bltc.c
@@ -316,22 +316,15 @@ static int sc27xx_led_probe(struct platform_device *pdev)
 		priv->leds[reg].active = true;
 	}
 
-	mutex_init(&priv->lock);
+	err = devm_mutex_init(dev, &priv->lock);
+	if (err)
+		return err;
 
 	err = sc27xx_led_register(dev, priv);
-	if (err)
-		mutex_destroy(&priv->lock);
 
 	return err;
 }
 
-static void sc27xx_led_remove(struct platform_device *pdev)
-{
-	struct sc27xx_led_priv *priv = platform_get_drvdata(pdev);
-
-	mutex_destroy(&priv->lock);
-}
-
 static const struct of_device_id sc27xx_led_of_match[] = {
 	{ .compatible = "sprd,sc2731-bltc", },
 	{ }
@@ -344,7 +337,6 @@ static struct platform_driver sc27xx_led_driver = {
 		.of_match_table = sc27xx_led_of_match,
 	},
 	.probe = sc27xx_led_probe,
-	.remove = sc27xx_led_remove,
 };
 
 module_platform_driver(sc27xx_led_driver);

