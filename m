Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959887;
	b=RwiHGLW6vNRA4KoHl6b3AKeSIAl80pwpwdGwR4TxjmpDe6rHnDVvoI81wzGbolSNabrm
	 1DZPyh4nD4hSY368VlY0D/fjyanKIxAXbawzAJTxcSb2mRL9iY441aToNQ+g8rj6Kk8cM
	 kxFp2QptKEc1V/Cn+BHeiDw9PGW+96fwmfjbdSdknHNhmYrjihPnfIC0uGwfimxlRoABW
	 NuCXHc8PdZ3F+C80e5COOn3doQ6ffwa81YSmqpGe2W4FKpqnVfwGwdiai0I+xNeqj6I0/
	 xqI8yj0YBYGtWDfDEfYHx7G2Jd0fJYR4l845VH+z1yI0fy9Yu5YYtCVpBwNkd435Riw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959887;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JP23ySfpzw6VFK5bduG3fK0ztU/fMKD+mX0XF9dgL6Y=;
	b=nsyAS0ao2cvDmUjed3it8ZWR1FBm6koHNUdifxn/dZJoIPrbApsL74PHRk33Z7dFSgiE
	 VsWT88iqlQzVd801d8AjmqO/3jIGqkT96Bt32A2vo4Gt6XkIdgww8jnBgxadbpaCQlRjy
	 Xvyd7v7i4dtoHaGiAWOpyJkmJe8wZBNr/6W8DMRUacIlbNxVGAozeLl81SVTi+e9ozQWX
	 JNmWU1dWQk4mb9oQneVGK2+exTQVBEjiv7FLjdnVoHHlYEVUBmK85pbYehG4FRKy7kb6a
	 Re7DdEM7Ih+t04dp/rHKy6iXq0L1En2VUDD5nnjg5cCUimNFkrVB8j4x3UwgWyY+15Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SlPQS7a9;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61058606A325;
	Sun, 29 Nov 2026 13:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61058606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SlPQS7a9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959881; bh=JP23ySfpzw6VFK5bduG3fK0ztU/fMKD+mX0XF9dgL6Y=;
	h=From:To:Cc:Subject:Date;
	b=SlPQS7a9ti35eafAD+L6ux1bPtuSri8ejh7AmuoTFKzEQClVTV/a8e78FbQE+7Fic
	 hx82DqbSJXblzINSchjDgxFHwDl/7Hjkz9x/63phkJOpSWHGtl/i5Re7SoQkRAbYGq
	 EDM30Mv07fGtzTyPAJvl4pclmKf+j36FstEa+QQE=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id B2727206; Sun, 29 Nov 2026 21:44:39 +0800
X-QQ-mid: xmsmtpt1795959879tv9pwzcch
Message-ID: <tencent_492089751D9C72019D7FB92B87EAA98B5209@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3Ju2dxYZCvPmbOA+C46Fj6Lzg5kxe1MFXVIoHitdn2aPqzekwBFjt
	 zKIp0Vn8wsR5TsQ5B0tJZZ5MKxY9EiFCHag/LeihtWVZYjTWDbY0wsrkOcdTpipahvmAjRu/4yPw
	 aO09z848LZfYxn1SQLAbWoKGi06BEXuu9Tyh8wiJJVPV+zZOjpq1qrtUmlR0roMMHqO59WLwP+Gi
	 F9nFLxGT7Aw7ZhFLTLDg2AJaAZrbsSH08V54RqPYiAfWRgIbUsIEahwUhzhauJj0hRtEyqgbnHRc
	 PIadV4LhbQ/h8uTUaURlVXRxbCulEyJTfXrewOrcy50r6BpHPOLclgTxTrJik+3evXWLzleRAiR5
	 IkPvf/JvkmZswW5BjY+CAfsN6X1PgzMcN8Ylap64Id3lOuxQvl/WRD9gn6qS/lVvttXqLlsnWO26
	 ticQW/ywtQcr3PeuKOPEkroFymhKIeFzN/WAMX6ElkRqCuFisaJMcAxsotxIBlDCxKtjSEWncIWJ
	 vl4Brcs7g1gM3J6c7cnnv7hHfBeXXOyhgtLNw03h9qpBLPla4UOUu68vpXWaBXaJuiR0+tJg+rfb
	 D9bgn5MZ5eO+IlQHf2/wnZoO5y7CG8E0evSs2TNUXPMZorFeFYP/Ho9xJRnqBnLe0CM3QjccSRkp
	 TfdiCHnoI2cDiWcoNuQ3MIRnwvh8aFFhf6XTEaPiqjBQnzfrJ4wvo0LaDcNU9p/Xzr3Qo+KpUew8
	 McS/tCVNNxHNTti5DjR2uURcF4X54Ds2x3iff9RNesL9oB8f/H5S1tRcA4WEyCz+SWF9t+6DoD1i
	 KkdM0BQ1Yj8agJr68VeCYr4rOylgcOoTXywdfZYy/GJzT43/waYi+gwynQrXNLvYOcZG2hnfQa9z
	 X3VdFOItr8U+aTCgjHPBgdKQj+Vd4yUAD9YSYy1SU5D85ZIsDVC0fb/YcufrF+akFDi+VZwH/Qmk
	 ogdbghtIcRvJ+RLgm0sAF+7xZO8crjjJYSvbakL01C6hndnKpHAJwcrlFR9LMw2iP6zDaiOy9nT7
	 YCN5rRlyjJmwJZYPrI3Kzev4+OvXY=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Jiawen Liu <1298662399@qq.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] leds: rgb: fail grouped LED probe if cleanup cannot be registered
Date: Sun, 29 Nov 2026 17:44:38 +0400
X-OQ-MSGID: <20261129134438.1592939-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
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

The grouped multicolor LED driver disables sysfs write access for each
member LED, then registers a devres action that restores access when the
group is destroyed. If registering a restore action fails, the reset
helper immediately re-enables writes for that member, but the probe
ignores the error and successfully binds the group.

Propagate the registration failure so the group cannot become available
with a writable member LED.

Fixes: 37d0849ed392 ("leds: rgb: Add a multicolor LED driver to group monochromatic LEDs")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/leds/rgb/leds-group-multicolor.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/rgb/leds-group-multicolor.c b/drivers/leds/rgb/leds-group-multicolor.c
index 34c5ec2ea91f6..e548176d6abe6 100644
--- a/drivers/leds/rgb/leds-group-multicolor.c
+++ b/drivers/leds/rgb/leds-group-multicolor.c
@@ -145,7 +145,12 @@ static int leds_gmc_probe(struct platform_device *pdev)
 		mutex_unlock(&led_cdev->led_access);
 
 		/* Restore the write access to the LED sysfs when the group is destroyed */
-		devm_add_action_or_reset(dev, restore_sysfs_write_access, led_cdev);
+		ret = devm_add_action_or_reset(dev, restore_sysfs_write_access,
+					       led_cdev);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to install cleanup for %s.\n",
+					     led_cdev->name);
 	}
 
 	return 0;
-- 
2.34.1

