Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662984;
	b=DCHNgvNJZAZ8hnTwEA3akWQoJYsplWwhv8nt0GIGYcEn5/7JogUw0WTagaQPFDTg7ZZs
	 5Robmq60RI8KuSf/vs2TB3q9E8qr6Nw1F9mHlhIZInVh3EN52s4oUczd14AnX2hqJKjCu
	 GLfRGTm+++KstIHtgqQZio93VcDsM2RQYeTuVzooqh7EpZOWO4NSYBd2IfTg6aE7TzS+m
	 Pj53pTUj1nNivXWvLSJ3D16BHozaT8vkAlSlfFeKcAp+mWjF0w1XXpUZxD08cBCI0dLUV
	 DIMB1mvMUaojm2iI/BulQsOM46nyXDsy5Jn+Pyop16TkDeBfz87q/jumjaY9fPHnwPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662984;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=1iQVsLdK5sPcmwgDDPd81gndumTPytrrbR713hp3czI=;
	b=AdAHHjKW+0uK8dhgXXTtukb4I/+lYpx8uCRXLBkr1DFT6qSAf6nn8Y61/MypPPyqKek8
	 I6vECPHt9ECuo2e4AN6lrdxk4YGVfcTE0Htfxf99bCQPbeXah/Sy0Q24Air4GXLDdgjZN
	 8K8SwqeIpJqBo/0DRfaELJ5IRnnyInE4nzji4PA85Sux3MLyZjCPioivN7xEHS/PvQ3Qs
	 IEWGiTuqreSkadYWqgYsHk4jyfomYhg800entzNkVFQxrJHgfbhiMC5/74Rwv8CuE0z4o
	 GJVEvN+hTIAnVbFDI1PxrI5UOulXiot5Foez7gQCVh1NCYRrUB/mNKERZKIGEmJiYdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=MUEiHlaf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.10
Received: from sender5-op-o10.zoho.com (sender5-op-o10.zoho.com [165.173.182.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58153606A31D
	for <linux-leds@vger.kernel.org>; Mon,  7 Dec 2026 17:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58153606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=MUEiHlaf
ARC-Seal: i=1; a=rsa-sha256; t=1796662965; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NNZALBE41ms648CEFRADIeBwA9nC3oSv22yR10s0uXq/lqqqzGMWIG4Q6YditZiB7vPK+wqmcFAejX0M139FIDKyZTSVIQz9cPOzhmzX9Gi/7tYkOUkwGG4sGZQpYxCg+gvrjaWJrhFIQJVs3v2gEx1IZPoEu0gWr2mWqsM/Qew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796662965; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1iQVsLdK5sPcmwgDDPd81gndumTPytrrbR713hp3czI=; 
	b=FbLs+YMWVxX6HX21DIgvo3bVgxFYtHaIuGIduF0hiDp143E2FzZFufpNZXIAEf7KajljSicWEgWV9yrHdGkohtJ3mRYtW/RalC0qrIrjfzaPjnIRO3a2+h1RIGpngGz7EFv3DFh/oxMmlgoEpnWnYUu5LqwfBezMgKzTdsmAVGE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=MUEiHlaffasIowxrqisE1Qf50fRhKYlly/dHuewmLjZQavbZkij91jIwwp6EDwGKx4++U942ZLmyV+XT7n41btCAs+lM2Oa74ZQRqWK0zfNFhhE5T0sqQS6IMwqofd9fd51Z9tbs8wYY/7PG+SmT02G+CV42HNo4DYK7Cw3SObXldspneBz/sKzeeBR75hJbMox0DA3+M+K5TbHzdSmjKs3ucooYPQErz8Nsz2KNIPDL/qC9ZO7GPZ1LkiDWIWBA4KzKeLRucC0rKneDmKIUTkNpD7pxX/Cyp9PlsEvyQpjqeywP5XcNXW+2ml+m+8qZIBaR5VcToyhSAwAaw5wI6w==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=1iQVsLdK5sPcmwgDDPd81gndumTPytrrbR713hp3czI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796662960629440.4197374911096;
	Mon, 7 Dec 2026 09:02:40 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Tue, 08 Dec 2026 01:01:16 +0800
Subject: [PATCH 1/3] leds: multicolor: Adopt sysfs_emit_at() everywhere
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
Message-Id: <20261208-mcled-brightness-get-v1-1-d21cdff48269@rong.moe>
References: <20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe>
In-Reply-To: <20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Dan Murphy <dmurphy@ti.com>, 
 Jacek Anaszewski <jacek.anaszewski@gmail.com>
Cc: Adrian Ambrozewicz <aambrozewicz@nvidia.com>, 
 linux-leds@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Most multicolor LED attribute's show callbacks use sprintf(), which is
not aware of PAGE_SIZE. It also assembles the string in an quite
inefficient way, where the whitespace separator is appended by another
conditional call to sprintf().

Adopt sysfs_emit_at() in every show callback, which emits the content
and whitespace separator at once. Once finished, the last whitespace
separator will be replaced with a line break, eliminating the said
conditional branch.

Note that mcled_cdev->num_colors <= 0 has been rejected during
registration, and a !CONFIG_SYSFS cannot reach the relevant callbacks,
so rewinding the buffer after the loop is always safe.

Also add the missing #include <linux/sysfs.h>.

Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/leds/led-class-multicolor.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
index 59d46f8a90d5..89836c2922d6 100644
--- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -10,6 +10,7 @@
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/slab.h>
+#include <linux/sysfs.h>
 #include <linux/uaccess.h>
 
 static unsigned int led_mc_get_max_intensity(struct led_classdev_mc *mcled_cdev, size_t index)
@@ -56,12 +57,10 @@ static ssize_t multi_max_intensity_show(struct device *dev,
 
 	for (int i = 0; i < mcled_cdev->num_colors; i++) {
 		max_intensity = led_mc_get_max_intensity(mcled_cdev, i);
-		len += sysfs_emit_at(buf, len, "%u", max_intensity);
-		if (i < mcled_cdev->num_colors - 1)
-			len += sprintf(buf + len, " ");
+		len += sysfs_emit_at(buf, len, "%u ", max_intensity);
 	}
 
-	buf[len++] = '\n';
+	buf[len - 1] = '\n';
 	return len;
 }
 static DEVICE_ATTR_RO(multi_max_intensity);
@@ -118,14 +117,10 @@ static ssize_t multi_intensity_show(struct device *dev,
 	int len = 0;
 	int i;
 
-	for (i = 0; i < mcled_cdev->num_colors; i++) {
-		len += sprintf(buf + len, "%d",
-			       mcled_cdev->subled_info[i].intensity);
-		if (i < mcled_cdev->num_colors - 1)
-			len += sprintf(buf + len, " ");
-	}
+	for (i = 0; i < mcled_cdev->num_colors; i++)
+		len += sysfs_emit_at(buf, len, "%u ", mcled_cdev->subled_info[i].intensity);
 
-	buf[len++] = '\n';
+	buf[len - 1] = '\n';
 	return len;
 }
 static DEVICE_ATTR_RW(multi_intensity);
@@ -142,12 +137,10 @@ static ssize_t multi_index_show(struct device *dev,
 
 	for (i = 0; i < mcled_cdev->num_colors; i++) {
 		index = mcled_cdev->subled_info[i].color_index;
-		len += sprintf(buf + len, "%s", led_get_color_name(index));
-		if (i < mcled_cdev->num_colors - 1)
-			len += sprintf(buf + len, " ");
+		len += sysfs_emit_at(buf, len, "%s ", led_get_color_name(index));
 	}
 
-	buf[len++] = '\n';
+	buf[len - 1] = '\n';
 	return len;
 }
 static DEVICE_ATTR_RO(multi_index);

-- 
2.55.0

