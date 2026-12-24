Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798124193;
	b=GrzKPjcu+pMIYGkHPRbi9dqeLF5fOwAYvZ0JlOpb1DEhxnDMayrgOGEdgZJyl6rYoqWf
	 58nqPNOEf02a+fhNIa6WC0u2zbwl3WfOs+0Pd/NkvDk8JVwHZ5d9B6uMRuGvTHCQnXx8i
	 b1CuLvEPYqGAop50+DlCxdM2uzjRWny0R6FJRWbOAsBHA7SziJ5MX5w94PJB1cXXvhtc4
	 W3Scpo6xZYC6ZlqhPJZUHR+8MoeT6inKQ1rnyLHEdoYZgh4UfDM4/fX4huqrheP57NTd4
	 FtznP1P2xDoYE/BV2zSI62ixR3Gup5j9ApsZVt1yztQgy6QWBKsGTVJ5sLlAxcveiRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
	b=bn4zERPb8lrNJLG/D3tSSW64jgyRebH/jdjnhDy/fTdFvQ+r8w2oVQ9J5c0aG0DRDnJC
	 gGlDaBK70IdaRZ6iCohwAIWIEuksU/m6ug2eb3upeTm9m/2siaE2N8qS92g+3H7QC7RqX
	 l1SeiP0klYwpTVJeL1wf2HWvIBIHEXFw0rtu0xMH6v1qpjR67ploGKpnS3tp6OqvolA7D
	 lKRvvXlskYk7AMIcu1UVIdzyXZ+LJYi8oyFEDTAF45Yw+Fc+Uhb4piMTPGIpSIRhtcRtv
	 5HBCxR3fJv6T0iANRubDmQt2rTbNlubpsLLQTcYfWBr07izAGy9dhQRVeDbK8GCPnBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQ8Zq6ZV;
	arc=fail smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAA3606A31A
	for <linux-leds@vger.kernel.org>; Thu, 24 Dec 2026 14:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQ8Zq6ZV
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c29300ebadso21773541fa.3
        for <linux-leds@vger.kernel.org>; Thu, 24 Dec 2026 06:56:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798124191; cv=none;
        d=google.com; s=arc-20260327;
        b=Vv3Or6tIBlCNIVjO0RWDdOMTX0zlCsLRJ1Xl01E35w3qFIXbvUvybbj/9cErrOxGHF
         sOPbyivlPwJg/1+yZqz35KO4TsQ0sShaSRMRVZsmurcrTE1k214UybL6r+DB2wJI4S0x
         KS6Iky8FEnz8cZI8+3D5kp4NPALUYiP8eNR87imGbef0r8YNVwsZgjObcVMd5WzW2uHk
         bX7M1kM9W3U3Xvg0MfGSzg/3Ym/5S8MoXzr1VW5dyretC3aa1iqF4P5bORRrXWYmrRvH
         cl9LEgTmOOXkDxfkhdf1w982YTg19DVVfC78NTvLX5IXTH9TQr/THuVLWRDH9TlkAesy
         5GfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
        fh=NHVRXPyQcLiz2xDQ1sFTxTK0I0tiXLGhl4eYMzmT/iA=;
        b=qcaQSVOdDl8+0WnqCS18G6KxUi1n7dJy4PBbl9BvDVSI1kJX1t11AjgCbESO9kJN1o
         3KfxbEI/R6yKSMk9cl7IWK289I3WjeCYap/gZbf4dzkdm7mD6mr3KzfFdLZl+rnLyyBN
         EQXLATDwSygAb0S+0S7GX+99Kdyeo4k6dM2aLZHpqLX1xbfN3ZbjyG4M+hQLvty5dbiU
         cxsvNgHAZ3pM+hNVvI2hlGt32HE7au6JAxR9F6ELl8HEf36fL7HEFuGJK0LhE6Ewjbjn
         1L4T3Atn32L9zAPiVo7a2GWMhi/lYpKo0dj6rQrTf5fNA7jz33vC/yxqiy3vmBrNjSpP
         Sq5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124191; x=1798728991; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
        b=JQ8Zq6ZVq0SdII0TrGiFskG4bGz+wZpfecSxTow3pZe99PLMCX4cc5pDhLuV04pIEk
         rzjBCTdBUv/LhXPit12tsP/kbGsX0ORKPSq9x3Jbo7RlHWX15x9fWAv48wZ2IqZeI1tj
         UZTFPDXgihZpFnj2TOmKXufQxrc/9Lj94kNZmLzfvmHIJsmUQUH09+0bjzlveF+7wv2g
         /Vcms05PhrLnWPCTbApkwYCf7p8YW2FiSMaveYigi63pwj1biGpPjkIFF7jnVI0faN+s
         ELWTEYFuLw+J7PTjwA/AukfLvZAkpto1f4GfbyjOG9+Lp5olCglqxZBf2VGTt4L3AOpZ
         6iqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124191; x=1798728991;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NRYzr5gxrXTskK/sHeje9xb9fR10fNihNUknH6QlGZo=;
        b=UzfH0qoNeW3OB2iHOyvcleOAcBbmZquCu7A725vvmLhNdb0Zr40S+qOIyo32vvCqu6
         jlVlUFjBWuN+bGEGOwBmPK/dOBTs8mUwRTXVwJ580ndJVcWERIH8YPJzK4pCTz3eT9lJ
         HBUzOuqXFq1Be1Z5PYJ1aC1ZzdMvFwFAxaNkQUTEUjX9guxb+PPbFuFE1DghKlVkJPlf
         fCFJNVoCXkbTItnHxWsp54YYDeMjsLpUoy/fVq9PfVzWyNHioi/YsgODSOToOj7p7SzL
         LnMxisRS4L4lUcI78gCZ0uOngAvpOzMks8C8ewrche71CEjEXWn1YGBnKxLtlsgdW0Sb
         MHqQ==
X-Forwarded-Encrypted: i=1; AL+hErGlnUHucFHn/H5KFXZ3Uq092CzwicixCfk1KZoM0czU2P6Zk+3jahaeANFhzTIV0AvBIlYy87bz779L@vger.kernel.org
X-Gm-Message-State: AB4q+uEvUCtBDpMeNEWUG8ocoMwI1PAkf/LCwYGSz7dxUept8H3oqJuj
	mZyy1QWx+jGpAsIMfsye3jBbKlKYTfZz9hrdQ6iLBkOxP+4laLDQhYIwUz4jEjQEF3/oeOymJUk
	r2No7xkwWMCi6Ed09Gw7xFX8XMaPEydE=
X-Gm-Gg: AZFdTZdPaNuV7tZubNvn7hMMt9JH7LTIvyiY/vfKHIStaYXzb29AqclN8sbNi5fvXxo
	wXnkplAHqi9AoXjYs9wcs0Pu5LIf8W1Kb77X3M0C4Ze9u966ZQhg4cXhppV6DjQrmi5ga90XCsv
	zS/DPJJW6RnoqhCLbBiMQhDRaAFSdvTNTnFMxOyeTeFfzpF+eDkKo/b+qAgERf/MtdLTFjHad5l
	4vU6rizkyP9Rh+4vmbI8kkyqDlYeNJmVN/WrJlG6HDoVkoFZkG0T9ibtP4UVC61Y9ZbuAO5xibC
	z4yhHdEbrrySpXIGf73ph3rDLht1YuMVyIhuq28XExnebDuSC/1VTa2k560kSXznTFX1vNAOOj9
	uQmrK5gu+gdBR60C+Ue8cV/1UwsP4EyqVAb/bHyiZ74Pb/NAdVDWDc0d5Xw==
X-Received: by 2002:a05:651c:2106:b0:3bc:cff7:2e8f with SMTP id
 38308e7fff4ca-3c25367e384mr23119851fa.9.1798124190811; Thu, 24 Dec 2026
 06:56:30 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 09:56:30 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 14:56:05 +0000
From: "#" <andrey.vd@gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:56:30 -0500
X-Gm-Features: Aa3M54ojbqp_i1lMrpIzQ9d7j0oa9M7KZraUQjy1SOQvVxc0rNThgozbQgJQyps
Message-ID: <CAH5G9bCRmYMA0jY1VQhjWw=K5yW33NRJkvViuZyJ0feXJqO7SA@mail.gmail.com>
Subject: [PATCH] leds: trigger: netdev: restrict notifier to init_net
To: lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, linux-leds@vger.kernel.org, netdev@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Andrey Vdovicenko <andrey.vd@gmail.com>

set_device_name() resolves the monitored interface exclusively in
&init_net via dev_get_by_name(&init_net, device_name), but
netdev_trig_activate() registers a global netdevice notifier that
receives events from all network namespaces.

When a container runtime (e.g. Podman, Docker, LXC) or `ip netns`
creates a virtual interface inside a non-init namespace whose name
matches a monitored host interface (commonly "eth0"), the NETDEV_REGISTER
or NETDEV_CHANGENAME event matches trigger_data->device_name and
replaces trigger_data->net_dev with the container's interface.

This breaks hardware-offloaded LED validation (validate_net_dev()),
overwrites supported_link_modes so link speed sysfs attributes
disappear, and when the container stops, NETDEV_UNREGISTER clears
trigger_data->net_dev to NULL, leaving the host LED permanently off
until device_name is rewritten.

Use register_netdevice_notifier_net(&init_net, ...) and
unregister_netdevice_notifier_net(&init_net, ...) so the trigger only
receives events for devices in init_net, matching the existing
dev_get_by_name(&init_net, ...) lookup and avoiding unnecessary
notifier callbacks for container namespaces.

When a monitored device is moved out of init_net into another
namespace via dev_change_net_namespace(), the kernel emits
NETDEV_UNREGISTER in the old namespace (init_net) before moving it, so
trigger_data->net_dev is still released cleanly.

Cc: stable@vger.kernel.org
Fixes: 06f502f57d0d ("leds: trigger: Introduce a NETDEV trigger")
Signed-off-by: Andrey Vdovicenko <andrey.vd@gmail.com>
---
 drivers/leds/trigger/ledtrig-netdev.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/trigger/ledtrig-netdev.c
b/drivers/leds/trigger/ledtrig-netdev.c
index 5b01324..e93acf7 100644
--- a/drivers/leds/trigger/ledtrig-netdev.c
+++ b/drivers/leds/trigger/ledtrig-netdev.c
@@ -775,7 +775,7 @@ static int netdev_trig_activate(struct
led_classdev *led_cdev)

 	led_set_trigger_data(led_cdev, trigger_data);

-	rc = register_netdevice_notifier(&trigger_data->notifier);
+	rc = register_netdevice_notifier_net(&init_net, &trigger_data->notifier);
 	if (rc)
 		kfree(trigger_data);

@@ -786,7 +786,7 @@ static void netdev_trig_deactivate(struct
led_classdev *led_cdev)
 {
 	struct led_netdev_data *trigger_data = led_get_trigger_data(led_cdev);

-	unregister_netdevice_notifier(&trigger_data->notifier);
+	unregister_netdevice_notifier_net(&init_net, &trigger_data->notifier);

 	cancel_delayed_work_sync(&trigger_data->work);

-- 
2.56.1.windows.2
