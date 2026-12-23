Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045388;
	b=Jno9Kup5h5Qcvb5JksVtau/T79reSNMZ2CZ+Uj53idlKqc31AI/g4yNrM2GR84rrLSjD
	 wq34ExY+4Qpqt+IGGDf7K8KBYFPDTqRx7VVyCgmod6J8XqJKAg+FEp3jg/L+I6voNZ1jO
	 4VuzTfoh3unDdKm5WwQ9cWEMLaC75ZmaIqrGx/q36Kl1Oyh56hy5uMfd1ZF4ullqWgeCC
	 3GeK5kLBWO9rYvcwvIbWERLMaDnN4qXK9Ueb09ZBRkRmGYcNvT/ae57vMKN5wgJNlr3Ww
	 qqdZm78X5UcRkHUDPlyp90GSVVO9x2PH1ImX3AiJatPhWeNaUlllBkYsEd/ClcIJOsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=7kAFc/lVAghkfMjtss8y2PgrEfUNke1IJ1vavi4Yr+k=;
	b=2TTppbKX1MwsQEMHuj3ou8dWEvcfK1N1Ja1TTYxZiSuK5QgZ+2vYyH5CmZF53twdBpVf
	 I3e16dDwdWycf4QWJaSCUo7O4R96IG9B6eI5V4WIneYw9VC4gUozvnAFIsE8NAFeVACbS
	 dU+HSfIX8p/KxMsWKSZBI/3UmBychZWnBAU/9wRm/kqWiAmjFewIAVDc7LdBmZtFZ3JxE
	 r2RnlCWtNuoaFs+v83Pmt7Zr6sJn1sxAmbjKZJKht8RrEyMKyaHgn9pZuGgxq/TYm4xR/
	 ePyiVvJGhcFumzU7C2aLcy1L+/wGfLhBG7OkBkzaVvZrtQLjuAhrDfyvZKGrhhDq8vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNigQfgz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63B2606A31A
	for <linux-leds@vger.kernel.org>; Wed, 23 Dec 2026 17:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C63B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNigQfgz
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-923e1902276so15891236d6.1
        for <linux-leds@vger.kernel.org>; Wed, 23 Dec 2026 09:03:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045387; cv=none;
        d=google.com; s=arc-20260327;
        b=lAEtB4Dju+6y6eQg3jyR3PyB43p9cQFI5xzoYFb6IFiHU54CMQJOy5w/vxS2J9HwbV
         1WmMnS5z8FNaDz+5GE5YmjsDNwbWMsubScGf/YSpl/3yzC/EBArmQrn3av24wjA52Y+m
         x8knLIDhXcXs8N7QhDcJzFgVomaZycR+j6I2T1614tUwj5VQSqn1Eq5BjWxseaTMBdW3
         dmOKt7de3a+eNvFkKn+Rm/ycTZPxjOvFfNrhwcs0rs3wYpDocwUlband1PDUxa3FRvMs
         4y6V5AmniC0shjW2lQHNMbp40un4XoM59VT2BAZ0UIN4kxm3bcZSxkFKjiQqDziHIQNG
         LzIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=7kAFc/lVAghkfMjtss8y2PgrEfUNke1IJ1vavi4Yr+k=;
        fh=9qhhJnMBSOypaFzfrfGObHoG8qU1avqn3SZLYziOFJU=;
        b=JcHHKkDrzFbxLVGhif4DAlUaoGko0aoke/Ay/oRWyADCBgadNGvKrIXZx6f35Dzgpa
         Nuk6lkE2KhTYPT39Ck7OTSQoQzvs09pKSi5u4wTO0W75OiXoH8BBpGe/+dMFFMSUt9AE
         NiTsrlbgCj6E9tt9SolpdQ75ChazHnLr1dcZjrF1beEWPHTLaxCWlmxUhawh+zL0r+X2
         zcqdrh+PtART9mcXzWUaalm2xeLErLnj2PdhmV/AGV8xHLqL2BzJPAg0gwh8Hu/MlpD/
         M5JGNbRdY5TEnogmIrwcmwC++NcCbKhKV2OjikQ2cmaPauIe2fYzWfI+SCusSUWyr0RP
         khsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045387; x=1798650187; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7kAFc/lVAghkfMjtss8y2PgrEfUNke1IJ1vavi4Yr+k=;
        b=jNigQfgz9g4HuYVPW+cu9qd+f2cR09O7P/3ByNYHUDEjrgLdM5O6bOlItX9JXqCuXN
         BpmsPJ/cczuQTejHWTof+73jL/tMuaESGdOYrdQmvcHrpnxrMm05nxClD8/OJgeP6H+0
         LC/LhMcwhgt+1UU1cuLf0JJhzTuurSA1lJlGodjUOjHhGOVEI8ShCyti3TQW23+P4uiW
         tB/GyIcBd5dGC2hWa9Eq4pi91KVbI0qycaCG4hFuZad1ZGfxLIVbHpN0QFDrAs50k0W0
         qt6GGCX2bQ5pK7RR244vf0PfToFIjxX22HeeR8Snm3svT8/QPZyzeL8ciUDXEJZM6q6I
         wExg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045387; x=1798650187;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7kAFc/lVAghkfMjtss8y2PgrEfUNke1IJ1vavi4Yr+k=;
        b=uJXxVOTi+yeYo1FWAQliHO0JhwHloAUeRSWRvmfBF6EZKnvfz/2kXSMyIRdzlCdG4Z
         wR7CpzX1B92BZUKBJBBn1fPmsZX5lSRpFdv55N4pz97s2rBf5ZNEyfliDcB/FkH4I/8b
         fAsxU7Iep9n74n25FxwCzJZNO3au4Fj9CjbCkoIuFaO0MUxqBDNe+2ruy9QnEVrsuLTZ
         6czqpB1tk4DjTySn7lnKoxvJPqkuJ8/6FFeIuC4DimZNYV03OIwR5eCsJCg6buV16FqL
         GGXo3Zm4yY/9yyvYPp1njWe+s5KXMqgS8sHz/KniPMWkgFMN4pzHiwVOLaHE0u7FF77y
         BY4g==
X-Forwarded-Encrypted: i=1; AL+hErEkfV5o+neKhkXV0PB6HEV9nLXhXbWQtB0vqkqPPTtWQuNUc4FcOBpUZcE/eFsaT8bS/DVcFhGKgZ6i@vger.kernel.org
X-Gm-Message-State: AB4q+uFY2IYXd8Ja8OM1vZKkYBsrUBTxv5Bg6aNFxIxc9C+ur8trR6UA
	jKlTrKz6aXFVpC8Y4NZpbdr0lOPuKYFQy3ogZ5SjUCdBw/51dX9rpaC4BemQZHdbN8004MSqaKj
	ONqfM11/ZT5VB8sgIJnDSQpCUKvCFltU=
X-Gm-Gg: AZFdTZfH1zVyhGLIphpzL29pe3FVAD7+Io+bLhag5BKKH/w4k2rJEL3dWYlu3phWDv1
	3mHbpYMEdYw9PbjfdZq2L/TXKz38G+xhYVskwHmKLOIkCfR967kaHTxWIVmhLbjP+e+Ri2UNjKt
	dRqGMytJY39YW3RlIB9jzR4e40COG83xtFQ43kdcssOPrwM7VxH3BxTTIUUqk5urn65JCh9lnBi
	bhAA/c++eHTEw8+r9mpe1Og2Q8pCiOHtOn73u5uLsNDWj0WviUIpvWIjtP9l5VmkfOWamRcv3wG
	ziMpTtM8+P0abEMkbhQ7w9gjYTTYIyMdDQBJZsI7nvzb/akub+VIXSnMQcXsdUigJCpYFsPp/gN
	DAFmZCYfUQOS5E2WLvrqYSYmZkD98/lLfncqzUMofDIQ2SuZvp/51W5egwddWxCgedFeCNJ8BGR
	OnsjBGck6Bzj3M
X-Received: by 2002:a05:6214:3d9f:b0:924:5242:2b58 with SMTP id
 6a1803df08f44-9249fd4f1e2mr117559196d6.58.1798045386744; Wed, 23 Dec 2026
 09:03:06 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 12:03:06 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 11:59:48 -0500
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
Date: Wed, 23 Dec 2026 12:03:06 -0500
X-Gm-Features: Aa3M54r-BZ0lLTBuwWnz6slShQd-SWG5-gd0pcm1ZqMzUxWx09M9zWVrYnxUq8M
Message-ID: <CANAhv_DWpSQFT3wVEdECo6RwFASZLex_r+-oznHU=hCQQKjC+Q@mail.gmail.com>
Subject: [PATCH v2] leds: uleds: Wake poll waiters on registration
To: lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, david@lechnology.com, linux-leds@vger.kernel.org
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
+	wake_up_interruptible(&udev->waitq);
 	ret =3D count;

 out:
