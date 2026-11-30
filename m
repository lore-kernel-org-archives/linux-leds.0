Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025631;
	b=5Zt16YjaXVGwobCb/qsiRPkgYI3rNlxP52wHHagd5rZHSwhsm9NqQNQIv905DHQUKn8y
	 2mQolul7PqYwT2fA+2L1WMz6sD5H407KGtaqIiGgygrHm9/P3hnImKQWFsFIxI1lL/9Sj
	 LLb6Pp100TfSqvVp+BSRjd0LiypiyIfDtKw0eahu2Vf4gZgZBjPFw6o6RxJfOyQ/3wR1N
	 meq7OCyrovoTClouC/JmoOMRXfsZacqP7kYDNGfwhEQoTgrLVynOgq4KBqxyL2vkP+ZOh
	 AVIF905cvhOyhDVOzylmEe8z4xvkCIRxRWiXPRDYtO5MQlYHHgWH9l33NYZLkXKC8sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4urTcdtMIlMsCOEBZjPw6E7COHMS1IU0sTF+y4S9z0Q=;
	b=D0+nUmVaEcOz7W+qW4+N9yJvR6fHiggFsnFJXwNMs4zmepLc+sLq0u6Uh3AmUcVEtPNv
	 vzBopXifc159WJodp7Evq+QKP+b87+fMwpr3FERbrVw1OrzGwmd2eBdLb+nihwoZeNq4A
	 fl/bWQebvh4a4Jz84+Y4IGqLw4NxYtH5MKmTORtExhuWbd2usn/b0DRU3MDXbfv4axapH
	 nJ5VfHVoI8ulM6WN9BDIKqzDc272L4jFbythnOnz855sTp/ugXziFjWfrKtJYyKjgLfIu
	 UuiDFsJ5WA5P4J7llkk3uiEdKeh3Oex8Gogiz9pixeOOYnkzLzaC3Ym/MC48ZcHeFxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqKHQCGZ;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B9B606A32A
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 08:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B9B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JqKHQCGZ
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1977601c88.1
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 00:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025631; x=1796630431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4urTcdtMIlMsCOEBZjPw6E7COHMS1IU0sTF+y4S9z0Q=;
        b=JqKHQCGZzc/4dtX5Z362uDUWxyo5Q23siFKYLVsPWY9a09YLnyJg9z1go2jbIyyArH
         B8IhOk4dZo5V9Ad0HYCr5xprXkf/PKJFItAUYbXSAqhgNKzPO17f/7o4mymt524xtChy
         tE6EPMyg1m+Mw6/vr1rMwdYRz8rj9+7eW5dzGlftVz7WU+r53TCY1KnOjNhBwFwSq9YZ
         BeKT2+vrglEZGKBKLtwCoSTLJZtgFOrqwMpjDUIMyWQDRR9ZIQjN4Q9zGPvig3WOVNqf
         KY4PwgLdj0JwPbfDyY/jbh2OXntitY9IW073h0BMHGGtwBeVU6CyHSZifUDEkulpHCuc
         OYPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025631; x=1796630431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4urTcdtMIlMsCOEBZjPw6E7COHMS1IU0sTF+y4S9z0Q=;
        b=WEkguEy7IEieIdiOXt5jCuRe8VcyCZYFkYButvE6oYscWdS4XMrHS5KKSNg8FhY0cv
         3eiSZuA6LQInyyFQxl33fH8zUhALsFmo/cuTKNMgrnXhsBkoi/DHU2kHrd6SRsccXRpx
         YSRjsr1DIRjfC+YNJBjYtCJ+rwTB2sALmVChvpOuNx9mP5WNG0wmZyifr39ZwGWD+Syj
         lY/PThwBJXrqxUNTouXlFogFqs2i21iBncViesoTCopTcsBI5EToUZgNZDGB26pms3Lt
         fsmsrXXept0diL54DN2MN0Rp6/fqiu3vy69IpX9FAfD8IerRbE22qITcEd6QDiZNdmQg
         7C9g==
X-Forwarded-Encrypted: i=1; AL+hErGM8rn1dGBQbHOyPP5RGWpgkiN5mTeH6jeVD+i9jd1TZIPx2OU9zDuRtaQnQRULzSEBD0rWiHssisGi@vger.kernel.org
X-Gm-Message-State: APuU4Z/V+fl5+2ZSKz1x/FK+VaLNY1rczngQ1xB/sFncSiSUsEa76QxH
	rP9GTyy5wEETVW3hDf61a5J+A6sT5cjFqSf7d1quYvUmzSPPvYkO+/WeGUSxaQ==
X-Gm-Gg: AZFdTZc/y3WJRKENPm1BJ6IuNvr0k9oQVq0E1EcnoRYZPZmYmgX86pihPZorFOzzC8a
	UTwIVWfneFeO0PaYxXSh+xLq38xPs/g9JhyD+5ixC9WpDOyUJX7jG8s9ATW3Nf2SMCSnqPzTLz/
	SpEqw1TjfEzWvxtUl9t9TcxXS40QlgjHrp8J7YhTuJfm7Ev9dSoDgYKgfblugqg+xsf3JNIvaxQ
	rFMJYs40peRt2IX2NsiJUZ4q94Y7e9vONIURL2ywNrqwMXMdx1JkLWJCSrPNQvyJPbEF3SM4afc
	SvXdRcv1KHQAFKVzRN2pAONCPDBCysOcfc1OzW+tYRngZglOmZXYpsxGqI65ORtvYkVL0EcmErq
	3ng3TW40xtbPbsPIPrr+/i1AQDx44ckpsqHIOBWDAyqcGE4o7iPKsfvyZL0XN5/mkMa4P0fOJHI
	0F17B17uUm/2P6eBBZrrYLcbkrpMcoUKF+iO1d9c6N0kFaro6k6ljtbJf0mML5OE70X6Csof3oO
	rrm9qTk6SVH5kCS3FSbcfotVpzT4Hfl5Xo7IgMptNUYw0S1maUsV0nxO+yIkUgrGv2DM0tugi3t
	UVk+MADqr6Ej0Rdsp7J4IPiXNHGk9pf5v0MoGWs=
X-Received: by 2002:a05:693c:41c3:10b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-386acf5b7c7mr22813339eec.23.1796025630645;
        Mon, 30 Nov 2026 00:00:30 -0800 (PST)
Received: from amd.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm57568534eec.17.2026.11.30.00.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:00:30 -0800 (PST)
From: Priyanka Mani <priyankamani2100@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Florian Eckert <fe@dev.tdt.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanka Mani <priyankamani2100@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] leds: ledtrig-tty: Fix memory leak in ttyname_store() on timeout
Date: Mon, 30 Nov 2026 07:59:50 +0000
Message-ID: <ee85f4614c5e030d7636ad60502249478d3c6469.1796024108.git.priyankamani2100@gmail.com>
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

ttyname_store() duplicates the user supplied name with kmemdup_nul()
before waiting for the trigger work to complete. If the wait times out,
the function returns -ETIMEDOUT without freeing the duplicated name, so
every timed out write to the ttyname attribute leaks that buffer.

Free the buffer before returning on the error path.

Fixes: 76675f69bed5 ("leds: ledtrig-tty: Replace mutex with completion")
Cc: stable@vger.kernel.org
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
---
 drivers/leds/trigger/ledtrig-tty.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/trigger/ledtrig-tty.c b/drivers/leds/trigger/ledtrig-tty.c
index 3725571144d9..dde0d4172301 100644
--- a/drivers/leds/trigger/ledtrig-tty.c
+++ b/drivers/leds/trigger/ledtrig-tty.c
@@ -94,8 +94,10 @@ static ssize_t ttyname_store(struct device *dev,
 
 	reinit_completion(&trigger_data->sysfs);
 	completion = ledtrig_tty_wait_for_completion(dev);
-	if (completion < 0)
+	if (completion < 0) {
+		kfree(ttyname);
 		return completion;
+	}
 
 	kfree(trigger_data->ttyname);
 	tty_kref_put(trigger_data->tty);
-- 
2.43.0

