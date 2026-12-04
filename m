Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396627;
	b=J/WO+iuWx57xlbjW/sDOLy0ITICteej2xXA8J9CnGlD7LHq2VYhlmS/6WXDTDSFF1/vO
	 1okEXOvYLt4X7WKbPtUPrTAZ9icXDntWDBRX+CEzXLUSj36puOcNbSgl+9ej6Q38zRUOc
	 Hb3KSclkAvw8VOBdu5k6eHt+zGNfB9qy0XBYiwH+A8xeP6Um1sR4w+GkZksEzayTgJeG3
	 tHDRhW7WBatHfqxnLlN91cgMq0BB6GBmgd6xSijbZRGz0z2dK6HxK2C0uHZyGLSoOXTVD
	 /R1+8xeoyEeJU7QREi1g+fxI+BINeJCXJ6w3mMGf40+6okD+We6JOm7rVo6OVCKSUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CutPAQypwDBKkzBMZZ3H7ZIZJOe/t4m1vDYLnEm0ACY=;
	b=B9F/Yfa7tv3T/445KJlO/WCRp10Eal6PcASjrbddD9tm+iGsfg95pRciYctaHGMuBXUC
	 mPZTAiTT3UyYIkjyDeNZk3uEz6VwVlq/IQPqEbU7sYCR8AfEJfdsYOH29rJam64/5Kd+B
	 uGSHXQaNxloXvpYs/IbQg+LtK/6ibj8BI6K1wpZgyANCBrADt0cwLCCI0Y2N2cV46GPC4
	 taiDy9RET0ygi42zW2SQd37L/KWyHrpcHRxh4F+4RtQgvv/as5BKIaDtKDdWOFtjC2t5i
	 NDAEGcFZB4ltnUA7O5vkm2oIWG9MmDM68mNX1zalDdbtWn3aTrYNxAWn8Go4MR1FjrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTyXVKxN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB88606A322;
	Fri,  4 Dec 2026 15:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTyXVKxN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 493DE1F000C2;
	Fri,  4 Dec 2026 15:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796396626;
	bh=CutPAQypwDBKkzBMZZ3H7ZIZJOe/t4m1vDYLnEm0ACY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTyXVKxNgiIcj83YIpupwCl/2mmZdLU5B+qA0rlkon0x4R8Rb9VB+0FKhBid4TKLP
	 XA+NnZG7ys4+KYgOt5LU6/pA2Qr9wcowsFaIrYsLvbvNQMD/cTS4qkM1eZ4Bja45KS
	 5KSD40dYqxuVHvZrMFHesSYfEPdov4jqgi52DUri1Q32aP/1WfyINrph5hX+CWtnzc
	 5NPEWbh/CYSr9fr+b2jE4+eNnTys2BnWkctNRE6tKPx/1Z/vHBrBulxdgg1ig6fAHG
	 vO9zei0WnYNnbdYyi/ZbhTg2iSF3NKSL/RXYzb4pfqRtZQJu/G49cIbsb6PqvPOajh
	 UlKu90rXT4OeQ==
Message-ID: <sashiko-outbox-250053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/4] dt-bindings: leds: ti,lp5860: Document I2C
 interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter LaDow" <pladow@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v5-2-4cba58fe3c5b@gmail.com>
References: <20261204-add-i2c-support-for-lp5860-v5-0-4cba58fe3c5b@gmail.com>
 <20261204-add-i2c-support-for-lp5860-v5-2-4cba58fe3c5b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:03:45 +0000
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
- [Low] dt-bindings: leds: ti,lp5860: undocumented SPI example update
--

commit 07e1e2060c281c00a9bc455d1a5564c470539da9
Author: Peter LaDow <pladow@gmail.com>

dt-bindings: leds: ti,lp5860: Document I2C interface

This commit documents the I2C 7-bit base address convention for the TI
LP5860 binding and adds an I2C example node.

> diff --git a/Documentation/devicetree/bindings/leds/leds-lp5860.yaml b/Do=
cumentation/devicetree/bindings/leds/leds-lp5860.yaml
> index 710fec3738edb..8a204c4717af5 100644
> --- a/Documentation/devicetree/bindings/leds/leds-lp5860.yaml
> +++ b/Documentation/devicetree/bindings/leds/leds-lp5860.yaml

[ ... ]

> @@ -89,6 +94,46 @@ examples:
>          led-controller@0 {
>              compatible =3D "ti,lp5860";
>              reg =3D <0x0>;
> +            spi-max-frequency =3D <12000000>;

[Severity: Low]
This adds spi-max-frequency to the existing SPI example node, which is
not mentioned in the commit message describing only I2C documentation
changes.  Should this addition be noted in the commit message or dropped
from this patch?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-add-i2c-su=
pport-for-lp5860-v5-0-4cba58fe3c5b@gmail.com?part=3D2
