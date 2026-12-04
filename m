Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395989;
	b=l6kgb1ju/lj9LvGC4bOnhOPsb32BK3doCXrw+WvWqhIx4YRybe1cXt1RRuKrEg7EjIkz
	 LQUy+PEI3k1RJi0sZ5yH2VM4R2+kz/4w/J0+GQ08pnHrIP9TEGrA5YWSQZf078ys0iISu
	 73TWkSikBAFInzhAAQ7WT9JDEdiWOryqtnNLpxa5EjtbH0mMmt0VqsE73ZWs+kXArEuHo
	 hyn9k/kADr3IME01+AQvZL/v14NC9Yc+y8XScAWBMeinR8FHn3XY98q28cZR0c+3rBYyo
	 XZ02HBrnoq3bieSy9qIRJkJ4n2M0GZThpeqUwnfQmdKGpy49vbytLPZGPZaLl4nK9yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZNX50rBZetas5BmrDPtuHVtf9fCBm7gBM45+Ea0DKh0=;
	b=giMZP3/WpF7lZFlf5lh5DDyMqAUSmCesUZNlMDgMqh1HpNkd+rEoRmXEYsd558chYTX3
	 psznlnHGlv9uSbJnwdHe8bmmrBJQXTx/IQPyCqrMBZkVHyF8Lh/JDueeM/4xx7vwWKFXO
	 DMm+8Lc/ivll8eKH3DrGRz8ZZ6aRlMHKFOmqipF7yRpt3p+X8/UFoCDCs6r3icJsyTEWc
	 PwIL9PbJ9OPmJiZzpI20lXg63kY263Pwt6QUC6dIxuMCHsqgh38IcwDVFQwO2LelbFj9A
	 O3w7lO2f+n6je/Al69tin4Bhr3AdHkz9Js6DKMH08zva5yX0vlW7WbfA5zpWn7AN9Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hszTF4v4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43A6606A322;
	Fri,  4 Dec 2026 14:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hszTF4v4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3CA51F0092C;
	Fri,  4 Dec 2026 14:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395988;
	bh=ZNX50rBZetas5BmrDPtuHVtf9fCBm7gBM45+Ea0DKh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hszTF4v4zpxTr5LICaFCVXBUHHw1X0IaXxc4ng2KczXo/Z5vJj+bqMpoBKkoSk+CQ
	 eiOCBk17JdmaziAeuJiqBCjg7WVAS2/9GXN11uK2aQwS9/pSgyDnnFweBh3y4QxKJN
	 f9lB1F1gYcYMLPAt6xm43UkLex3QluSvKPYrOEMAGL2+mFypfgWQj5d/p3jlLgqSA3
	 BKqOIdEW6fPajSn8JIXYDpn7ttyB5hClXTp2UizqsiehRR5EyhLZAF9HDsoyGuMYdf
	 jGybDl2vqOVjKLX731uTW5zIXXj3XNss2dYL8D0p5jDKBjMOHcCT6qG7V2C3sQZPKF
	 68XRE5RwanMIQ==
Message-ID: <sashiko-outbox-250026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] leds: rgb: lp5860: Fix off-by-one bounds checks
 for LED channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter LaDow" <pladow@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v5-1-4cba58fe3c5b@gmail.com>
References: <20261204-add-i2c-support-for-lp5860-v5-0-4cba58fe3c5b@gmail.com>
 <20261204-add-i2c-support-for-lp5860-v5-1-4cba58fe3c5b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:53:07 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] leds: lp5860: use-after-put of led_node in
  lp5860_iterate_subleds()
--

commit 696d051ec392f261597165c340e7a4ddf246af4e
Author: Peter LaDow <pladow@gmail.com>

leds: rgb: lp5860: Fix off-by-one bounds checks for LED channels

This commit fixes off-by-one bounds checks for LP5860 dot indices and LED
channel numbers, and separates the out-of-range channel check in
lp5860_iterate_subleds() so it returns -EINVAL.

> diff --git a/drivers/leds/rgb/leds-lp5860-core.c b/drivers/leds/rgb/leds-=
lp5860-core.c
> index e21d5f2302be0..0ad99d11dfdf2 100644
> --- a/drivers/leds/rgb/leds-lp5860-core.c
> +++ b/drivers/leds/rgb/leds-lp5860-core.c

[ ... ]

> @@ -114,11 +114,18 @@ static int lp5860_iterate_subleds(struct lp5860_led=
 *led, struct led_init_data *
>  		}
> =20
>  		ret =3D fwnode_property_read_u32(led_node, "reg", &channel);
> -		if (ret < 0 || channel > LP5860_MAX_LED) {
> -			dev_err_probe(led->chip->dev, ret,
> -				      "%pfwP: 'reg' property is missing. Skipping.\n", led_node);
> +		if (ret < 0) {
>  			fwnode_handle_put(led_node);
> -			return ret;
> +			return dev_err_probe(led->chip->dev, ret,
> +					     "%pfwP: 'reg' property is missing. Skipping.\n",
> +					     led_node);
> +		}
> +
> +		if (channel >=3D LP5860_MAX_LED) {
> +			fwnode_handle_put(led_node);
> +			return dev_err_probe(led->chip->dev, -EINVAL,
> +					     "%pfwP: invalid 'reg' channel %u\n",
> +					     led_node, channel);
>  		}

[Severity: Medium]
Can both error paths pass a freed led_node to dev_err_probe()?

fwnode_handle_put(led_node) drops the loop reference before dev_err_probe()
formats %pfwP, which dereferences led_node via fwnode_get_name().  If
led_node is dynamically refcounted (such as under CONFIG_OF_DYNAMIC or
software nodes), freeing it before formatting causes a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-add-i2c-su=
pport-for-lp5860-v5-0-4cba58fe3c5b@gmail.com?part=3D1
