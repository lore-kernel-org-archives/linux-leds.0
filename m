Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432355;
	b=lV+E9Dhy0TVCWKO0rrjhbLtSq7gOZLJbQmNbOGm8KXDQQpSfQprfnfrptMsE31yUmCAe
	 ijkfgrcOpipEmqHGaNZrQ1Q09Oo/50qR63symI8p71u2zRYfDoDldOfux3UfzObuFUFok
	 2V2RQEvrc2VcO4V3B8wk3Sf+N5+WjqLYoxEsMEiTLHvSMrplSJkdhnk6+GxwnhAQhPqV+
	 mA8wpBmVYEr6KZU5SJcuXszMyvXxHY8COWqJTa3uacvUoREbOhbEJkcgfJCA5bzQtjAsY
	 UFEuZXDOnpBaA6HL2OFztiHvHL7CbThrI5C9EVQSO/FUuV5lq6C4R3OnKYp9XNWtaxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WwwH8qk8FEzPyTaQ5zod72Az+t8ruBNtTR/Alv4BYyc=;
	b=wcHO/2WE2hzgGnvu64j4ebXilFabUIEd11cgrrVYiNJ0G64wZQ9SzL0tQw0gg88zjRoH
	 ZFeplVKAV8xkR8qEbq9AC/Pc8RonCLShFCFT66Lhkr48qA47PHj5ssiyhp7wXK1I0z6m2
	 DzTiwiHqvl9lAjWAyMycq5GxHguPnaa1uSayKBmRXnRB5u0/XfiM+RdFEfygxEamJUD4X
	 XL0UE5oFUtqHQex8nQWRWEXbbJRwdCIE+AOFSLg1+qDCih82sp7oJN+i+v5i6w8IFDec6
	 nqG/54NzSWf9repSWcKrCI/Lyf/jUczQcc2nIFu/q1DczVEvBV4JnR1ZkncCSA8iWJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU5kCKBo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426CF606A322;
	Sat,  5 Dec 2026 00:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU5kCKBo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6483A1F0092B;
	Sat,  5 Dec 2026 00:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796432354;
	bh=WwwH8qk8FEzPyTaQ5zod72Az+t8ruBNtTR/Alv4BYyc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aU5kCKBo0E3hZEMKuLM9AHM6/GbO1i4MQU9GA7Hd89eZqCOfEiwCLP91pnL20udFd
	 K3CQVxL9/zMRVRdRyfSk7dkyZN56Y4yhaqRj1FbTQlp1tmrbCOw4LPIoOIkw9wd/Sd
	 stmFfq5Sz4vn9Usr0/IBc+0wo4o6hjaCS+gFxPeFfnNX/ogk+CDAJluf/wvOH3DQq5
	 kz+FXXl5ZAvzx1+3Vba1t+bjzu+2Hk9nO+BCIwdoaP0MUUtDyvBwRbaTqpWN0JdvO8
	 ZPP3IzXOhff8fFoyE8yr8L7agHuLXHdchPsPdol2pNC2sYxchyh1rvW7QNLjXq4gMH
	 wrPeBvLYoqlbA==
Message-ID: <sashiko-outbox-250864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] backlight: aw99706: Support the led-max-microamp
 property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luka Panio" <lukapanio@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261205005118.884885-6-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-6-lukapanio@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 00:59:13 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] backlight: aw99706: empty commit message body omits rationale
  and fallback
- [Low] backlight: aw99706: aw99706_dt_parse() warns with wrong name for
  legacy prop
--

commit 145a6dabcb5680c7062435715038e4c7b53fef01
Author: Luka Panio <lukapanio@gmail.com>

> backlight: aw99706: Support the led-max-microamp property
>
> Signed-off-by: Luka Panio <lukapanio@gmail.com>

[Severity: Low]
The commit message has no body explaining why the driver switches to
led-max-microamp or noting that awinic,iled-max-microamp is retained as a
fallback when led-max-microamp is absent.  A short description of the
rationale and fallback precedence would help future readers of git history.

> diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/=
aw99706.c
> index db12ee1c979da..5e0f8ccd3c88e 100644
> --- a/drivers/video/backlight/aw99706.c
> +++ b/drivers/video/backlight/aw99706.c

[ ... ]

> @@ -291,6 +293,10 @@ static void aw99706_dt_parse(struct aw99706_device *=
aw,
>  	for (i =3D 0; i < chip->num_dt_props; i++) {
>  		prop =3D &chip->dt_props[i];
>  		ret =3D device_property_read_u32(aw->dev, prop->name, &dt_val);
> +		if (ret < 0 && prop->legacy_name)
> +			ret =3D device_property_read_u32(aw->dev,
> +						       prop->legacy_name,
> +						       &dt_val);
>  		if (ret < 0)
>  			dt_val =3D prop->def_val;

[Severity: Low]
When a legacy device tree omits led-max-microamp and provides an invalid
awinic,iled-max-microamp value, does the dev_warn() right below log
prop->name (led-max-microamp) instead of the legacy property that supplied
dt_val?

Tracking the matched property name in a local variable and passing it to
dev_warn() would ensure the warning identifies the offending property.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205005118.8848=
85-1-lukapanio@gmail.com?part=3D5
