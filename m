Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798043161;
	b=Kz3MoU2aU8ZedZzt3h7akWn8fFD3Qa01dUDBouYC6vMUCFRxWexGStkwLPDgi0GZmHbK
	 MTOtqGLRyERvEPBFwi4j05rehsSy+kDsmkLHxKVp0/xQbbXK6hVzKdLjtJQ7GhayiMfA9
	 QG2f1OkGfRFAWaODlv9VL+chCaJHhAk8il6go91YqeBwXeF+ozKS9Rq95i6NuIH3Jd1Ko
	 ZPChjvqZSVq+c3cyJQCEtRsMJaqAIqi59BCyvi+S/Hep/Ai/y8tUWzMtCiDZaFnGXTSlH
	 Us0llroMEQ8FVLeaNuUrb2mx67Sk6yI2easva7EVc/o3Xz7uviYyxlwDqg44d94ISRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7kAFc/lVAghkfMjtss8y2PgrEfUNke1IJ1vavi4Yr+k=;
	b=sjW2PValC3Co0x9VdH+ILwlpIGQqrShplLBwNpGQSdCjYJRy6RTcYhDLkzgjEIw5sG3O
	 8gMAuRHuiyyyn5vFKHa9aGbBdxQjDSrwB7eT9/LZ1iUNNqmzV85BaFKECgLeXOSgXtJon
	 6a54rvWZJ000qQZuWXlDBQoWfSv7MxDanfZfWcpHKOfSmRsIvAprsV61bfdINDMx8RWe5
	 SDe8asLUbnYRh2oMgX9VjvzR5dd08fT+hM5KOLicYPTFIg4JTej+4h9xHbZJCBY55W0PZ
	 Ra4u85Wt3vgBVUQl3Xe7d60m6qRIlP7DAkcHcUrpjrkCBZMznURlj6Ivm93+2gUbHIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aXYxGQH/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB8A606A31A
	for <linux-leds@vger.kernel.org>; Wed, 23 Dec 2026 16:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB8A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aXYxGQH/
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-924bb787515so16264526d6.1
        for <linux-leds@vger.kernel.org>; Wed, 23 Dec 2026 08:26:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798043160; cv=none;
        d=google.com; s=arc-20260327;
        b=L65S57Opy14TTbBlIf+FiVTTy4ylS+oj+JME2AFgxVwGQew4Au3s6X1mCrMD0Ys1pn
         C/kfZuzpcrlkN89EGjqw/Vo2hqI4/LGdrAg/HVMHj69dTiuk6NhomFrIxX6MzlFwqThg
         r7zUxzKNZ8iIkJYnMgRHcKBwASw8axDyaUYghJWoDThTMkEVK/Pl6FAtEuL5ByoIZhzJ
         yBbfkUQhZClcOukCFL9SwSGgMICfuBn5H0fByxsE9J81qce5dCJ2ooyGheMy0eZSqyLU
         TKMX+q7phNW8+qba2nR/zI4TlIVO1UjSfKUQBDSCrBkgULdsScmm9GLAuprQ3saNwTt3
         gDeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=7kAFc/lVAghkfMjtss8y2PgrEfUNke1IJ1vavi4Yr+k=;
        fh=4TfMTsWpEU/Q5c9mt19pY+LUNqg/hSEOcBHf9C2kMbE=;
        b=XHea1TeNI8hkAvOHQkqaH9hF0UblT2zsJm85K3OmnY0xWdrlzZaPAf655cNBkmI30k
         T8u91rXwYlVOoq8lgkwZsn72oeq/Wd37rj0Nq4DZlOVFD8phm0LWxEzDJCm4l9RFnoH6
         J/+cq7Ndc4ukklod73DhlE+vGNgBtyhAZPdDZVQrUnt3qgGSr7bXuxMMdw2grSvZU+iH
         7rsNH+PNvuQBizTY70QYgEnbEwFTh60/bZA2agAKmPTupa/jeCt/AewOC7AqbVkMm7dG
         R/j7dpjLLdxywjuYsSAkRtszyzslk5Bk3gqZ23ADt0/pxqW8HXU7Xu8O6EPxTW1MVs98
         0PWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043160; x=1798647960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7kAFc/lVAghkfMjtss8y2PgrEfUNke1IJ1vavi4Yr+k=;
        b=aXYxGQH/6ZyT9sFlM1POfjyRn+KwoHVQV814lmF8GSeobCkNZucuPkh3sThDZrMZy9
         Rv47ziXhGH6Xu6KBN6hiWd2VpNO286wfFjN/SKa0V/DI7J5keJtO+dx8ZtrdkQYzcLba
         zPIz1MYHKeQgVcxz1FkrO5bsDdV6fqsgfnffBbLjOaePJXCJEwTSA5fmvNrdx//g5OSa
         3bx4qbvwAxp24klVlChcee/GNMPolEEXEPN6WZLUyqB2s4QSw0AqAhOsMDBIsgF7ba8i
         qITtGtW0LMKOtXY+llCuzjKBPkhz4k1Ht6a5PHXFwEgZGzVqzkMRe1nMBLRp/J8UTInY
         AS0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043160; x=1798647960;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7kAFc/lVAghkfMjtss8y2PgrEfUNke1IJ1vavi4Yr+k=;
        b=gkg2nGGtpVxNpeOkERNPUkgoPfhOEzxXrVofw7nH0FhyhWJ0N2+Bc/F8UkQTWppp7g
         +LnrLsaey99ttSJR9EVN2Yxxlk/q53P2rW5IRoQhxbRODwcDmf82PCNYeZ+9Jns8JN8p
         e29wN6Fw+XcnKsU67ll5O6kJoFRWhVA+2t5W0KSVqTGVuETcKQpKCoyLQUun2K1ZwC7a
         ZxrBzSbP8RWSpB60XJCG/G/jT6fl4e8aIAcloED/g4PI6QXr+t78V6T5hc5KPZVjrhkI
         Z+BHPM8jbgL4I4C0KAxPa6W8EqqZ0W77aiozP7YoJcanosP1UA0ZW4i9yZBhDgftVBSZ
         qfmw==
X-Forwarded-Encrypted: i=1; AL+hErEuIY4yTgdGSGstbqBseM/XNZDw3bGi2hWwlGg8xnjjFPPNuKZjLgDE41h+qv5sGJOf/cnk088G98kP@vger.kernel.org
X-Gm-Message-State: AB4q+uEMj+pr7AHR6cKRKrqSsxZfwKZpp2vN1CPKd80D7hkzpJQNKqyJ
	CP22FIsLdw5j6SFyAJt3TmSbTJDb928KYegC8NHRtx/ODLMdcsI9iQaOlDM1c838gpl3MN1tTs9
	A0DR1u4tqjNkw1dvNGUdm8Q0j3zDEZQ8=
X-Gm-Gg: AZFdTZeTt9wdDxqFASGUxKBG8D+kOzo7VoveHayIxKEY3lSph+OJezpuJkcZX877iJ2
	nmqMKV+veYhRWbeIb80m7lhjHNUPPOfYtAHV7L4tW5NDZAHpNSngA47k9L33MxWk92OVKjfepA0
	ie5Xs/CgzeWqs0WOuPxXiJ9Bq0+/S7fQQwVSqCgeOQGS2TDv3p2suuo3mmIZUUNjxy/45SYghCm
	YdgNh1ZsbxSm/TLo0hmwqGGKqSqBOY87d6Ol01oqJJN/oe/ojdr97bXByO+M7dU581lhMmHXrdK
	ZXRU817VVCO1kr0PZDcHy/F+6euMVYejyIjLx5pI9/F6QgPgk1X0WeoQTk6/zY5K5qMB9ZwRmpu
	s9/6FIulwMiRUXu8w5SrnzAehDOu1+bvJbN5CJChE/cIyk57EA9dyJiV1x+D8iSj3BCWNHKSv7o
	7Gfsp4Ow8U3qAC8AfwsAIXnIR75y+RFDu0l5vAQQ4sh61BJR0=
X-Received: by 2002:a05:6214:2023:b0:924:9cfe:a0c0 with SMTP id
 6a1803df08f44-9249f9a8c6amr110377786d6.0.1798043159871; Wed, 23 Dec 2026
 08:25:59 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Joao Emanuel <joaoemanuelslima@gmail.com>
Date: Wed, 23 Dec 2026 13:25:50 -0300
X-Gm-Features: Aa3M54o4ZBLLgeHyELXhRekn971WQvXVk_4UB1TTmgkV9x_tdnI_HnaGYp5GOk0
Message-ID: <CANAhv_BQwkfcFScwsrqoqvif3joLWRWATq9-ocnq1=STGocXJA@mail.gmail.com>
Subject: [PATCH] leds: uleds: Wake poll waiters on registration
To: lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, david@lechnology.com, j.anaszewski@samsung.com, 
	linux-leds@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: Jo=C3=A3o Lima <joaoemanuel.slima@gmail.com>

An application can add /dev/uleds to epoll before it writes the LED
description. At that point uleds_poll() installs a wait queue entry
and returns no events.

Registration makes the initial brightness readable, but does not wake
the queue. A fresh poll() sees POLLIN and read() returns the brightness,
while the existing epoll instance can wait until the next change.

Wake the waiters once registration has succeeded, as for subsequent
brightness updates.

Fixes: e381322b0190 ("leds: Introduce userspace LED class driver")
Signed-off-by: Jo=C3=A3o Lima <joaoemanuel.slima@gmail.com>
---
I identified the missed wakeup in uleds,
also drafted the fix and the regression test.

Tested on x86_64 in QEMU with Linux 204d9a62039b. With the watch
installed before registration, epoll_wait() returned no events even
though poll() reported POLLIN and read() returned 0 as the brightness.
With this patch, epoll reported the initial value in both registration
orders. After the first read, a nonblocking read returned EAGAIN.

Reproducer: https://github.com/jeslxdev/linux-uleds/blob/5485ea4/leds/uleds=
.c
Test log: https://github.com/jeslxdev/linux-uleds/actions/runs/51375991919

 drivers/leds/uleds.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/uleds.c b/drivers/leds/uleds.c
--- a/drivers/leds/uleds.c
+++ b/drivers/leds/uleds.c
@@ -121,6 +121,7 @@ static ssize_t uleds_write(struct file *file,
const char __user *buffer,

        udev->new_data =3D true;
        udev->state =3D ULEDS_STATE_REGISTERED;
+       wake_up_interruptible(&udev->waitq);
        ret =3D count;

 out:
