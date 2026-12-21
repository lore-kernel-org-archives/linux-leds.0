Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814316;
	b=UEHpx1vuZbnig0v11p9WIy5vP/TqTccznQRYO6kUE+olRfgLFLfZZ/dTtEUxqUEdU7u+
	 uJT+rjdZjZ8MKtQ/zrkqNRseLGMbfCwDfkSHH7T4dQqBGkuXJH0ud9vJuwsMQwfEsmFDl
	 I22Phb89sHtxFyCgYLgnCe1PQdBA+ujaq77/Dw0go2qjFeiyBB7lX95jmDeEek+QcO1za
	 NH3w/QRjcJA6YyaJSDhLCqDJZlmd2EYO3Te+FUGyqRKKF5QYDTw7cxZPCb5VRgmW3aaB8
	 QX2zVj63lqIBDn2JedJRbV6gvaFQCy0nUc3Rqv7CNTy+8di/Fs90NDphqRsQZpksg9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814316;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XFZeu0ip3cfw3ci7asgsyqKLJ4M/MjC+IPToKyQC8vY=;
	b=Qm/rakUzQcktLOIsK1FYKX717BBGw7nzwRQ6lyk4O3Hux/xpvpbYBIv7X1tUKbQsB5Pg
	 02QeeZeKdRfp0V3dSZmt9M0fvBe5igHYYzd9dobF9SzuuP4yOQnkkhRF6E94jaquJbPeY
	 MOF+dmF3AuNP5sMFlZdi1SAa2cHArK55wDX7LoSOoHDp6Uq0wpfQ+qQfCE1kvMraauLB9
	 iyLqaBZHDNpIDRNvhJckMd6cO43wKLJT5qKf7qaU2hVhnqTf8ZQZgtNPDrDR43tbpM9Vt
	 Jw2pkRcvbEA4mk6dYe4nLfr3/8VYhmjfH1GSCqtXBvVK3IeNu+lKowcqFC/ZfI0Q86A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yl64pj5i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70457606A31A;
	Mon, 21 Dec 2026 00:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yl64pj5i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 074861F000D9;
	Mon, 21 Dec 2026 00:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814316;
	bh=XFZeu0ip3cfw3ci7asgsyqKLJ4M/MjC+IPToKyQC8vY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yl64pj5i4EDQhpZCVhySrUWcDmRbDHBtzbnIYXGNjZcCUIZyn9GpjQTYpj/NcHSC4
	 BB93X6y2gZEUIzP1v6ZObFzyUUF19/g7CdWkhh3l5dRCJOLQpwM0cerCPFgz3gSDIx
	 8XopZjx5p045+guWFfY7ffpoufOZG7WgLLVR7HA3NGoYj7RVS8A+rZDD2DreY9rcZs
	 bknJsDC3deU3a2SmHKfI1WK0QDxqzmHyf66DQVgZvojgVc8U6DeySyf3r1gGWQ7Vpd
	 qVqmbC3RQXZL37INZTyiJ6tU/i6EYUddSxBAMNny2uRKEyj5hSr8CjXkeiChS/W9n8
	 KbnelJCWELsIQ==
Message-ID: <sashiko-outbox-280792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 00:51:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: sec: sec_pmic_dump_rev() reads INT1 instead of ID for
  S2MPB02
--

commit ec94f447330e4ac176e84a848ca7f273fcfebfa9
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

mfd: sec: Add support for Samsung S2MPB02

This commit adds MFD support for the Samsung S2MPB02 companion PMIC to
the Samsung I2C PMIC driver, registering the s2mpb02-regulator child
device without an IRQ chip.

> diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
> index 81d8ea86c5f2c..96f6f49c8133b 100644
> --- a/drivers/mfd/sec-common.c
> +++ b/drivers/mfd/sec-common.c

[ ... ]

> @@ -241,6 +245,10 @@ int sec_pmic_probe(struct device *dev, int device_ty=
pe, unsigned int irq,
>  		sec_devs =3D s2mpa01_devs;
>  		num_sec_devs =3D ARRAY_SIZE(s2mpa01_devs);
>  		break;
> +	case S2MPB02:
> +		sec_devs =3D s2mpb02_devs;
> +		num_sec_devs =3D ARRAY_SIZE(s2mpb02_devs);
> +		break;
>  	case S2MPG10:
>  		sec_devs =3D s2mpg10_devs;
>  		num_sec_devs =3D ARRAY_SIZE(s2mpg10_devs);

[Severity: Low]
Does sec_pmic_dump_rev() read the wrong register for S2MPB02?

sec_pmic_probe() unconditionally calls sec_pmic_dump_rev(), where S2MPB02
falls into the default branch and reads register 0x00 (S2MPS11_REG_ID).
On S2MPB02, offset 0x00 is INT1 rather than the chip revision register, so
probe logs interrupt status bits as the revision and reads INT1.

Once flash/IRQ support is added, that read after devm_mfd_add_devices()
would also clear latched INT1 flags during probe.  Should S2MPB02 return
early in sec_pmic_dump_rev() or read its actual revision register instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-regulator-=
s2mpb02-v3-0-98160fd7eabf@gmail.com?part=3D3
