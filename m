Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106041;
	b=DLFWU1TZgSGWR7//Fjca7lodRg3nUjDwM3RxCeenalB5CmFxQ/9ooVs53rKXJVBIBSv4
	 UzR1gEITl0mMngnGwVg/+KBCmhOeHjfPoBdTktlPu+0QS1U4DsowueCLMyS7LYrxqiaqz
	 OgxiZd12WnlnwpizxYNWnzUpizj1ea2ho/zTj3tmc1IVcZFLKlKb0sl02y/Zn5SaT0MXd
	 rNUHEPrD2lXQWRjdfPALQUyJbnB2qXdVkM7gj3L5FdsU+tYna0+BH2Q2nKsIpYiXangrz
	 DmGBoKc+iOtc2L7qCh7a/hwvKfTH0xMqxJEeMuDKtJHCyp6LWMNOxWpbPcyEgFA9JcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6zPJe9+bmRjMOmMs4Mj0KGDqJ0Rvtuzuognr9OtCzoE=;
	b=l87Yxd8tkRs+ky1hp/PX3ZbPNHv+GAYsAdua1awgRv1KajqfmlZN90P6+QK6rHUI9eE1
	 hEAbwKZsYTKBS8RI6BQ4LfrQaQnCY5p+Qik8x+GtOCHbJDk/uTHFv8lwo0sIYtabxdAUC
	 4+nAQCTWsC5SpND2lfKpLSk36i8Dyt9Tlj5FdRsVSiaw3+gcbkzOJAW854anGugn+4mcV
	 VV3JmHAg5O2jC1ej+ey0bkVoJoxdwbHANxE8YsDZuGnnLXNGBlAwB/LqAncJeuUUV3GYk
	 UXF7OmC1UpR+Zz8HWYndeI84O1jdGMyZaCzO5CTL4Wf8Wr41EyZ4aI3+mqolMZSjZmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DepwLGY7;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A88606A325
	for <linux-leds@vger.kernel.org>; Tue,  1 Dec 2026 06:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A88606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DepwLGY7
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ccca948203aso7732042a12.3
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 22:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796106041; x=1796710841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6zPJe9+bmRjMOmMs4Mj0KGDqJ0Rvtuzuognr9OtCzoE=;
        b=DepwLGY7oXraZrauCc4GGd7akpox+OWQGqBEXdkZ+MOUDpy3shWeDdAFGPPGXcZjOt
         4K+st6EWWlsgI4SqVDm4E93//aVM+AxgPxqeWnoqxCkNNXftbkvTgTgKJ7qiJ1g1+BBK
         nxNbqaXjRsR5gIsUvedblO/wBSjNv5ZLt8do6NcN+sy7Hk3C38rmBiQvJxkNKfJAFS3r
         EOfGtHRF1GmDVpY8oqaRMbCr9cooi1MiauzqJRTCECesOFE1xd2+xyLVeB7zJ/pENK1t
         UMoY5y17ocpSM7F8LbfzizV1MFe7vQF+TR3VciHc8xTPId4zUIYV2rmcSwS7t4eOA7Cx
         43zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796106041; x=1796710841;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zPJe9+bmRjMOmMs4Mj0KGDqJ0Rvtuzuognr9OtCzoE=;
        b=fyYGkCV6qX8KVUXnPgfbTIE742tXgeFkGlyZs3wBStggq8fi9/9LqowsdAQ7jBdPVY
         tVmZI/3rIt0N3rmOh2HgqIEpBIJRkiaYhKycGyFQO47ERf8JUJhqiu41muhwjGdW6wFT
         eTOZoJDUuvOCju3njRyDJ1/pYHGpOa1ULeA5d+IVwG+npnBE8uenJX3DaEsqDczEHcDB
         SqIx9aBRzqaFHuXpzvD8RjuLrrfoSX/FwQbYs7QVHhJDD+3FxsuiLyDCKOoNI1KfzDr8
         Jgb1jPVnVw2YoFUN0DN4Pl+lmGvoreoLFVEr7i1qgCSSMxm7lUJOan/ExF0mFQDKYBM4
         +LpA==
X-Forwarded-Encrypted: i=1; AL+hErHwZ0v4QiNARt+u9ooMkLDTJsdECOVYqjoZ7xNwEkEyquoPdDaIZiiYz+7QpTpBi+hMh04kEZfEv2/W@vger.kernel.org
X-Gm-Message-State: APuU4Z9X8BPlNy1DHB1MTjq0IelLYmnKYtJUoZowDpsrQfNQOjNyqske
	0RSrVfeJZzvY6hiroLPqvbheAc0lv6WmH/z8sPk8C0/jvDsi9Fn23rx9
X-Gm-Gg: AZFdTZc68qLpJEb7qq9IMomX6isxxJ9de3XvWWHHZ8Ml7YWmyf9ZCgoFE8ySEtjrsgG
	rQhbBIk8R0snWroOLXQUy7IybeO9lY7lVREjDh6a21q1IgdJn/q3G15D2/tpNhiOObeACR0jSce
	AGjKgSrVH62T4EKNnJAXyqj1rKHiWFS2ZznJnHzDrkUmXuhYWVfPxbuJE8PXDL8MxKbTELP7BO/
	eY/7HSmv8X+9lxd4hnaUjmR3szw1BFHUe+C5g3HEDLkpj/AJV6R4Vaf7/BAiUAfONERs5iDPJ6r
	swGUogFLs1fY+enkAnV1udDj2/lczVG/wOt8FOC8GsKCUEYuH1u1Zx+vcw+cdRFHJB8hQHGdr8n
	Uqjg5FApIINu2TItbUXknx3wAGs7Pk/yEux/b9HPWg9wh1FWFEoInDx2TEwWHApZofEqNviLHaV
	99xII0ofgnuwCwrOhAr8EmikRqXyNZXSy14bKBO5Da25hCAvUkWmFt/IkXW+oQ9fIThsUTrREHr
	frF5biAnzVBRI3TIaIJQEdiIjpmwIMUkKVxECAfvl8a+NSiUOgTW/ShE50VX6kZqQuD2WSs4Jrb
	IlIqziK+jkhmlIOhH1Fe1SlARk/NrMKs1rqdv/tAj90B8fm4FI8fPvjRUoIdDWHtaVQb/8A+FgC
	UgKJiCmRa0ntXGeZ3If/jqfglIwDc
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b41c7b6809mr32464038a91.4.1796106040780;
        Mon, 30 Nov 2026 22:20:40 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm57913883a91.3.2026.11.30.22.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:20:40 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] leds: trigger: tty: fix overflow in ttyname show
Date: Tue,  1 Dec 2026 14:20:37 +0800
Message-ID: <20261201062037.880601-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

ttyname_store() keeps whatever the user writes, without a length
limit. sysfs passes up to PAGE_SIZE bytes to a store callback, so the
stored name can be 4096 characters long.

ttyname_show() prints it back with sprintf(buf, "%s\n", ...). With a
4095-byte name that is 4097 bytes, with 4096 bytes it is 4098, both
past the PAGE_SIZE sysfs buffer. Reading the attribute after writing
a 4095-byte name gives:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff00001281f000 by task cat/114
  ...
   sprintf+0xb0/0xec
   ttyname_show+0xec/0x140
   dev_attr_show+0x48/0xbc
   sysfs_kf_seq_show+0x160/0x314

followed by the "OOB write or bad count" warning
from sysfs_kf_seq_show().

Use sysfs_emit(), which never writes past PAGE_SIZE. The other show
callbacks in this file already use it.

Fixes: fd4a641ac88f ("leds: trigger: implement a tty trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
The bug was found with a small fuzzing script and the fix was
written with AI assistance (Claude); I reviewed and tested it.
The patch is against leds-next; it was tested in QEMU (arm64, KASAN)
on configfs-next (2e0fad9d2eae), where this file is identical, using
a uleds device with the tty trigger. Before: KASAN reports and the
sysfs warning on reading back a 4095- or 4096-byte ttyname. After:
no reports, the read returns 4095 bytes.

 drivers/leds/trigger/ledtrig-tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/leds/trigger/ledtrig-tty.c b/drivers/leds/trigger/ledtrig-tty.c
index 3725571144..3b8b269891 100644
--- a/drivers/leds/trigger/ledtrig-tty.c
+++ b/drivers/leds/trigger/ledtrig-tty.c
@@ -67,7 +67,7 @@ static ssize_t ttyname_show(struct device *dev,
 		return completion;
 
 	if (trigger_data->ttyname)
-		len = sprintf(buf, "%s\n", trigger_data->ttyname);
+		len = sysfs_emit(buf, "%s\n", trigger_data->ttyname);
 
 	return len;
 }
-- 
2.47.3

