Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896714;
	b=esypd07DU897cIXUlnFqbNR25dY/yp6TUooF7zSruKkQ9Yg8c5lbsMd7zYXy2wLK/LUn
	 NpPCUejuC+0to0C0hXBbWC7lhd0LPI/R3SbQw+tKnIhhUhtckHL5kg//hq+mPDYdSZJWx
	 FcaBPHvJi+4UEDeEU8OL5cIQolCrXoB19xPMuD8S94TnvsFFf1EJbJr+v10bfSw8OJvfd
	 QRwtkHDeyB0S4Sd2TNg5B7k8nTCRfrl6U+xf8muT0c44oxG8OIZRiDJbF8ra+hkohUVhD
	 PPmJJSnpGQroAM9JGRpHCK4esklwdlO41RGMRojyQwy/Zf1sQgOo2kgzIPpz0BOPmyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896714;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=DuAlx1QJdPYhasq9ALzZrddBKEgHj03b1AAfPcGZH7o=;
	b=bC3Rp4UQkCNs+B98afKNav20ubZ+NXTuzTApfzvWwCZxTpY0ISCO8zmgLLgOdlh/sXpx
	 o5VU9PF4VGPns7r/4i2mHHbxXjuDYpvzemEIp301TUl+Iny/YCYaLbQIhEFBFIth9pYXc
	 67cm00GxpxYG1c0Kl7zeudwHEyStPvRNctqUqSav5u816aDP8JGvFiHJKNOMpKCdOKwGP
	 q1P0leFvvYsnN3AoUjWWAAfYDdotZcYbyjpRE2izc7RmV3vJTRDiPZ+B7xUSW4cl1cwNG
	 INacEEGhk0/AaeYl0zVp0Diu4fzRxSEvZpst7XGWVatASiL1EORrPmwnEJc3edxHQNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=lKNrKzkb;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b="m/yYXCiB";
	arc=none smtp.remote-ip=23.251.234.52
Received: from e234-52.smtp-out.ap-northeast-1.amazonses.com (e234-52.smtp-out.ap-northeast-1.amazonses.com [23.251.234.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CC9606A687;
	Sat,  2 Jan 2027 13:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CC9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=lKNrKzkb;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=m/yYXCiB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798896713;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=uehB4df41zs0+AgC3vC73ODvE4mQejQ8bcY7c/iPq2M=;
	b=lKNrKzkbD2AqTnFO/qWXORbgMpY71vYyTNZlbafr+i6X+o96zOy8PUOFV/jFdSnR
	Cnf15rZ1JkDthegG8aYlrQJY7aUdaVCnic+N1YTI5fxEHT2PjhK4BJoy1hyZqFj5wdO
	P+ISodr6pDnJm16+AZobUqWd5rgBbpGJtmMt16X0=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798896713;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=uehB4df41zs0+AgC3vC73ODvE4mQejQ8bcY7c/iPq2M=;
	b=m/yYXCiBAu1QkKX+WRoETNgeXCMO8e/fVx9vS7e0GBJEAUX5F4OB65rjCn1qElIB
	MyZtp41HVX9J/Bhd4iNByrPmg9MrXpqhA86KfvOO0vse3Hz0KwacArrl7cz8mQgrhr2
	MFHEAYuA590sLoRHcerl2AEXQOeVmimNO3qTJfoE=
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org, andersson@kernel.org, 
	abelvesa@kernel.org, fenglin.wu@oss.qualcomm.com, 
	ukleinek@kernel.org, linux-pwm@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] leds: rgb: qcom-lpg: Keep glitch removal enabled on
 active channels
Message-ID: <010601a2d6997c6a-4dd761a4-cc9e-4b52-a247-a9ac5e2f1d39-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 2 Jan 2027 13:31:52 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2027.01.02-23.251.234.52

The backlight on the Surface Laptop 7 can briefly flash brighter when
dimming, even as the duty cycle written to the PMK8550 decreases.

lpg_apply() sets LPG_ENABLE_GLITCH_REMOVAL before programming the
channel but clears it again after requesting a sync. The PWM period
may still be in progress at that point.

Leave glitch removal enabled while=
 the output is active so that the
new settings take effect at a period =
boundary. Only clear the bit
when disabling the output. This also covers =
channels used by RGB LEDs.

Fixes: 24e2d05d1b68 ("leds: Add driver for =
Qualcomm LPG")
Suggested-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Link: https://lore.kernel.org/all/6ba496d8-d255-4f02-92d3-16f13f6dcd6b@oss.=
qualcomm.com/
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
Changes since the RFC:
- Drop the subtype and ownership checks as Fenglin =
suggested.
- Add a Fixes tag for the original driver, which already cleared=
 the
  bit after sync, before high-resolution PWM support was added.

RFC: https://lore.kernel.org/all/010601a2c1566d76-b22f768c-0750-4a5a-a57f-6=
ac1cca2bd57-000000@ap-northeast-1.amazonses.com/

On my 13.8-inch Surface =
Laptop 7 the high-resolution PWM change in
the RFC appeared to reduce =
flashing. I did not capture the waveform
or test other channel types on =
hardware.

Built leds-qcom-lpg.o with ARCH=3Darm64 W=3D1. A mock regmap =
test swept
4096 brightness levels up and down on standard and =
high-resolution
PWMs and checked disable and re-enable. It also exercised =
RGB brightness,
blink and pattern transitions with register and SDAM lookup=
 tables.

I used OpenAI Codex to revise the patch and message and run the =
tests.

 drivers/leds/rgb/leds-qcom-lpg.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git =
a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 98e39e03b9a15160d9fa2dcb0aa3600526e81d12..10c3b86aea86f2df8ac3f12334f=
849db20b9444d 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -796,7 +796,10 @@ static void =
lpg_apply(struct lpg_channel *chan)
 		lpg_sdam_apply_lut_control(chan);
 	else
 		lpg_apply_lut_control(chan);
-	lpg_enable_glitch(chan);
+
+	/* Keep updates aligned to period boundaries while the output is on. */
+	if (!chan->enabled)
+		lpg_enable_glitch(chan);
 }
=20
 static void lpg_brightness_set(struct lpg_led *led, struct led_classdev =
*cdev,

base-commit: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
