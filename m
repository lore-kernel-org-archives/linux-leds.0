Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497572;
	b=mJ6cQI7bDoYg+SMb+kGUDEGXT07KzSkYPw53PfR73hzSyCPk3zrtIdUZwuzKv4RVVD+o
	 NorPUDbKCzs4ckhCmHYgDqSmFaF+KmUoh38YCBQE82nHlPFvRWP5ymucKUw/0ACO+mYIK
	 xq5zg5Fz3KGG2jg4AjjzwMRjYnhNeEewqQoibmPpMSPc5tPiMBk3tyBG3I4KKOFpW2doO
	 eC4DoxdKYjLUYqup2C2rMagPA3W3xVD7ZDmN+b/OntpERpYl3TVCviB7uvMGCMFYoqphJ
	 50qkIu+9lQ+kmO050DxykmxPAkoHmhS7Q5Ih/ZkYdjmS5MUHzOQ5UT2M1igrh4SNFCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497572;
	h=DMARC-Filter:DKIM-Signature:Date:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=dk9NeWYp9FmmBsb5sCpzlwLfL6v9rpdFgXoY539VRTg=;
	b=Fm3k96acy/yE57T1Fxq8aai6j9h/J8p1Ts+lCtsXmXEcPp/MvRp3xRAo2/2msSrSzASb
	 pkDkaZgsQ//q8++rotr4H/+EYCvQjD7UQeivrUzu3qkjR8b24m9U+WWyRUwqQ4Xy2901Z
	 SIc6s5CMOA1fznPybVdCNmRKV8ObAdO93J+zXTwhLM/QWAQ2M29ArNBhK9J+541ecsjLF
	 IAUrKjoij9J/zbfzZlwLNt9MhCrlY5V999618+u1jngZB9cpiVu5fd/+3ETraV6J7jUJ8
	 d7H5G3bHk3dB64zBP0bwWg5bvxswHBfbj+d3vppiWOVtl7aa5BBrXGqT8mxVQcuZVtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sfritz.at;
	spf=pass smtp.mailfrom=sfritz.at;
	dkim=pass header.d=sfritz.at header.i=@sfritz.at header.a=rsa-sha256 header.s=protonmail2 header.b=yrZqqS3N;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2240A606A31F
	for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 22:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2240A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sfritz.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sfritz.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sfritz.at header.i=@sfritz.at header.a=rsa-sha256 header.s=protonmail2 header.b=yrZqqS3N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sfritz.at;
	s=protonmail2; t=1798497568; x=1798756768;
	bh=dk9NeWYp9FmmBsb5sCpzlwLfL6v9rpdFgXoY539VRTg=;
	h=Date:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=yrZqqS3NwTUKhdUtaoPivN6f3QC6wm9FJJRpOHZVE52ZMXtWldbUb0LlufgOfqgmh
	 u5KzETEoolgz8x5hPCPHRm/+xTbapQz9TGNHC9uZ1mAvz53EoX5+AqLG3Fjn+tijAO
	 16N8VlHha1EyA+lzcfLpInXTWVNjYmfs6Agt95HMki2J1dt3yMXM2DI8qfXEduoR+S
	 ysSN7+V9G37vj5AD+VYgClfMaR96VGaXeM+WWKkHzgesntuUK9Ws6gp0LyMe3I7qPa
	 7SqKEuv5lp7ojgkm2XsGWcty67Vp7q3zA/nEUGSecFJ5llNsszeO+kgQkku982JnEn
	 +BhiVn1HSuPDg==
Date: Mon, 28 Dec 2026 22:39:26 +0000
From: Samuel Fritz <samuel@sfritz.at>
Cc: linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org, Samuel Fritz <samuel@sfritz.at>
Subject: [PATCH] leds: mlxreg: Return LED_ON from brightness get callback
Message-ID: <20261228-mlxreg-max-brightness-v1-1-57da77cc886d@sfritz.at>
Feedback-ID: 20455666:user:proton
X-Pm-Message-ID: 828a4328b4c30c423c14e41cbaea234aba02a60c
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------ebaeae3ceedd7f5706d15b21c3542e37fe2fadf104dad9e863a9979b53126f7d"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------ebaeae3ceedd7f5706d15b21c3542e37fe2fadf104dad9e863a9979b53126f7d
Content-Type: multipart/mixed;
 boundary=a6196fa63efa003be473044dd5a97761257990380e6bd98fbd3ed1993e30
From: Samuel Fritz <samuel@sfritz.at>
Date: Mon, 28 Dec 2026 23:38:59 +0100
Subject: [PATCH] leds: mlxreg: Return LED_ON from brightness get callback
MIME-Version: 1.0
Message-Id: <20261228-mlxreg-max-brightness-v1-1-57da77cc886d@sfritz.at>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQrCMAwG4KuE/3mBperAXkV8qC52AVclESmM3
 V3wO8C3IdRNA5k2uH4t7NWQSQbCfSmtKtuMTEhjmiSlE6/P7lp5LZ1vbnX5NI1gmQ7lqPMo5yI
 YCG/Xh/X/e7nu+w+WtS3gZwAAAA==
X-Change-ID: 20261225-mlxreg-max-brightness-163a4ed019a1
To: Vadim Pasternak <vadimp@nvidia.com>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Jacek Anaszewski <jacek.anaszewski@gmail.com>
Cc: linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Samuel Fritz <samuel@sfritz.at>
X-Mailer: b4 0.14.3

--a6196fa63efa003be473044dd5a97761257990380e6bd98fbd3ed1993e30
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The driver sets max_brightness to LED_ON, but mlxreg_led_get_hw()
returns LED_FULL when the LED is lit. Reading the brightness therefore
reports 255, which exceeds max_brightness.

Return LED_ON instead.

Fixes: 386570d76f2f ("leds: add driver for support Mellanox regmap LEDs for BMC and x86 platform")
Signed-off-by: Samuel Fritz <samuel@sfritz.at>
---
Tested in a VM with a test module providing a fake platform device
(register kept in RAM): without the patch brightness reads back 255
while max_brightness is 1, with the patch it reads 1.
---
 drivers/leds/leds-mlxreg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/leds/leds-mlxreg.c b/drivers/leds/leds-mlxreg.c
index e428531f4ac5..665f11e3deb8 100644
--- a/drivers/leds/leds-mlxreg.c
+++ b/drivers/leds/leds-mlxreg.c
@@ -125,7 +125,7 @@ mlxreg_led_get_hw(struct mlxreg_led_data *led_data)
 		 data->bit) : ror32(regval, data->bit + 4);
 	if (regval >= led_data->base_color &&
 	    regval
 <= (led_data->base_color + MLXREG_LED_OFFSET_BLINK_6HZ))
-		return LED_FULL;
+		return LED_ON;
 
 	return LED_OFF;
 }

---
base-commit: 811324a0480318c72c662f66b2f895998ded4be7
change-id: 20261225-mlxreg-max-brightness-163a4ed019a1

Best regards,
-- 
Samuel Fritz <samuel@sfritz.at>


--a6196fa63efa003be473044dd5a97761257990380e6bd98fbd3ed1993e30
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey - samuel@sfritz.at -
 0xE91C12B8.asc"; name="publickey - samuel@sfritz.at - 0xE91C12B8.asc"
Content-Type: application/pgp-keys; filename="publickey - samuel@sfritz.at -
 0xE91C12B8.asc"; name="publickey - samuel@sfritz.at - 0xE91C12B8.asc"

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCkNvbW1lbnQ6IGh0dHBzOi8vZ29w
ZW5wZ3Aub3JnClZlcnNpb246IEdvcGVuUEdQIDIuMTAuMAoKeGpNRVhvMjBEQllKS3dZQkJBSGFS
dzhCQVFkQWd5MzYrS21qWGh0SVFmYXA2YUxOM1RGWHBxeVdNQVJNWnBtYwpYV3ZHazQ3TkkzTmhi
WFZsYkVCelpuSnBkSG91WVhRZ1BITmhiWFZsYkVCelpuSnBkSG91WVhRK3duZ0VFQllLCkFDQUZB
bDZOdEF3R0N3a0hDQU1DQkJVSUNnSUVGZ0lCQUFJWkFRSWJBd0llQVFBS0NSQjlPbE0xWXVnb2xQ
aXkKQVA0N1hxYVhzQzNBNFFUT1gyRTNmWUFQSXE4Z2dTYzdjYjhEdUwwSVNJTkQrZ0VBdEhTWmJZ
clVWQk9Ia3VVeQo3eW5BZ28vcWcyN2FuMmdYZzdiWDdPMHFEQW5PT0FSZWpiUU1FZ29yQmdFRUFa
ZFZBUVVCQVFkQVkvWllNZEExCjRuMmJmdkRNWlphSys4MDdqTWZFVTZvazQwWE9UWHFhMkdrREFR
Z0h3bUVFR0JZSUFBa0ZBbDZOdEF3Q0d3d0EKQ2drUWZUcFROV0xvS0pSTDRnRDlFbUs3RjNRalJH
aGErMDRKbUd6c2NCcnFKVlQrNHQvcHF6c0s4WStTdHhvQgpBTXpYNjA0TVJjSXFFTTVjdjNOaE01
Mm5FQkdQQ2xseWhuc3ZwOHdtTTRRUAo9OGdwbwotLS0tLUVORCBQR1AgUFVCTElDIEtFWSBCTE9D
Sy0tLS0t
--a6196fa63efa003be473044dd5a97761257990380e6bd98fbd3ed1993e30--

--------ebaeae3ceedd7f5706d15b21c3542e37fe2fadf104dad9e863a9979b53126f7d
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wqsEARYIAF0Fgmsy5R4JEH06UzVi6CiUNRQAAAAAABwAEHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmc8c2B7wr1n4uarLmx1XHtJFiEE6RwSuPO4i9IJ
ZCNsfTpTNWLoKJQAAJXCAQC/2YGyCvFdkhpVhm6BVQ0iciV+0sPY9iy7C7Fk
UlfaCAD+Oo2N6N0aC/1FcWjHQvyvr1c6ApO1UAj1l9b2KIl51gQ=
=XFZs
-----END PGP SIGNATURE-----


--------ebaeae3ceedd7f5706d15b21c3542e37fe2fadf104dad9e863a9979b53126f7d--

