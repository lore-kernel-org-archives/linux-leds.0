Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902181;
	b=2q1QdenAuRZ3ZSf4qNdL2BPjaXo0xA1pPx78D0pe+lePr0CRJNnqJIQkRcp6cBaZGQts
	 QaLbghCDZfg11SJC8do65wsDupeaV3eGF4jWhqEdo8q/UC+uDYWd2Bqtoxr5JwB5GfLLc
	 dRIxSXif4PdFbVFJmQHiTPfOxIRAGDHiZBebvWFce0tHUmk8oiZdH/ochQDmyHkE/VOV4
	 Fe0bxOJIYrqieAuVUMiwA9lN/pwyx6FVwai3WH4V15Pg8Cx+7yBjC6QvCGXTCHtWZ7puc
	 8XKp3le62p0qUyCYdtpmEAi72loez336jtsUghT1FdyMF+Lvq8TeP63dTVUrS4oBhfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:Cc:To:From:X-Mailer:References:In-Reply-To;
	bh=9th1s1EvCf7U9titr4qSfp2ms4C0bRjcviZT4ojwbOI=;
	b=cRJpnezLXZefEfeUk12ISEDpqaAo7CesBI0PyArO/JM6m5urfhdy/NFJjG15XcwdHOow
	 d4yf7RwsQv6gwUbetslL+Desi66Pt4uEfb6PZ+CqKttGXds1axgEzSvlBl8QxYktP5Bud
	 Yf2Hvbqj//WhPWsOAMzHAXk2OXhLdDEQJwQDTBR4bv7oVwf4UFmY1U7KZA7u5Z/lxFgqf
	 LWjJ+kUNjS2pKtXrciw8cnLoUrA4j6cpGy2E15YGXFiOrQZ1lYjTnJsMVhk0VTC1tOYap
	 Rfrg62C5+lkVFWaj4wdVbztL3hcIS4B1+jliutaOdqUyJU4/lQbs7doH5AySUg0c33w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bndlkAMv;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15C7606A692
	for <linux-leds@vger.kernel.org>; Sat,  2 Jan 2027 15:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F15C7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bndlkAMv
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso11684955e9.1
        for <linux-leds@vger.kernel.org>; Sat, 02 Jan 2027 07:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798902179; x=1799506979; darn=vger.kernel.org;
        h=in-reply-to:references:from:to:cc:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9th1s1EvCf7U9titr4qSfp2ms4C0bRjcviZT4ojwbOI=;
        b=bndlkAMvZOR3EGIYh/1QSbvX8hp2jXU93l8svLHtb5zDR0ME4I4riXcKM2USiJ2wPb
         ScQFuHb507tl4RHu83fs3B0vBXHwJlD71kmjhgbZPXTEU8/a6aSCO/8CetU06mttvlt5
         OvYIWh5NsvHUtOQmFUrKs8Hp7homHNS30XuhTN+krRQI1rb5vY8Lc+mLT5h8AHTtHOq3
         mgYsO4NGT64+Y0VmCswV6NZy48NoZyt9DHY/A1+rwjBR7Hj/gj+2zuWRo/zamSeQqWfN
         EC1ci7uS4B7fH2OjL/DaddztKo4V8AvU7lNq20CeHTpXcmhQe4YM48t/Fje6YSbW2atn
         CS0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798902179; x=1799506979;
        h=in-reply-to:references:from:to:cc:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9th1s1EvCf7U9titr4qSfp2ms4C0bRjcviZT4ojwbOI=;
        b=uI+/DKVQEjNk8ZufZ6ftIBUWbubewJWmrI6oJ1ArKdrZFgSZkiBi5FEuxB2mP9iUFw
         CSweT3VxmSVKeXGG96S9T1t3ar0HlaRcoTrEVVOLcyMsCqHAdERBTL5X6DU4ck1K+ING
         9stHLCvHqeYzL+6mD/q3jHBOjFL/WNqz7shm34Ip5gPFidxHt9YdeGUzyPVYGbqU6V/n
         l0umdpVDdHrzd2rZdoEw5ivi03AxCp0BvM3i4rAnPX1/dT6mf7SHOoOljzQqk/9dC6kj
         Av17VA3jzVgzc6NKXqL8X9PLOaLPVRAa2G23ypx8zXqzkHGEKKFI81kaJJ/5lL9vVJV4
         UQvg==
X-Forwarded-Encrypted: i=1; AL+hErHfoLEiboof1L0xzK01lsxFbVM7dMgFCEiBIUMobq5DIGD/aaKF1Tw5aC6HElIw6hnfSKGBCrpoSBAJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEmXSddV+81pLIj6gkHFWsjiD51z1Q7tk2tbprubtIz2mLTLGXW
	SQdCAAkYHZuMpdSTK2jiJZnf/no2aHj1hBCMzned5IMecSQpRrFOHUVz
X-Gm-Gg: AZFdTZd8JhfqK2P2D6at9dxzy/et5MsxQDrkgHHXtzKZyZHRF3E3nx2MplQn2jrCINS
	xbkZ/wOOnRtpdPZOiQnhiHfNiazFjlUa6SyWVTqP+vjtODaIk/zLxL3cEshCWo4P9KV2xvGAHu6
	Uv92nyzElDQ1uC1d8ihsGrYNeb6OCrVKRRVWuSVOuP80p0eiAgV/Eh//6hjpE0Bv/pOtyzofK4a
	Hm1wVYGpSr0jOiVXzO/MylWaaQh7Od2ZUPwRpWHzyGUGPAYbPT1vq87xVdQ9rT1ZdG8ou9gYAPQ
	PnBTYGgqdUpoAmCqawNEZcUJnbv69MDctJSqCWmEmydOELM5zFk7uu/f2il3G0dc0ymcBRsqEqK
	359D6aGwMV98lIpM5Cx3c7TQLeTjbz62xdpeUlNelU9em5fRn+cIQwgHv2/a5xu+kXR1QhhbkKO
	qV6mQjFFB67tWVJwMibwrcuMez+Q8RKB4dq7yVm/hvn/y764vejx2atTM2Cw2Y+UdOJzT3KJ6mp
	vv2x2j11rmANvUA2VFJf1Pjb6y92MlCamAzu6fnrcEFyAeY4yCqKamA+IzSyB5pORI5aT7jVoHp
	3wfzyiD59uiHkdeSrn0IKqEdfrUFjTv5pQGYU50jfpUJRO0JKuSz9IU3JvTenfSyNHaRpWHc1Mg
	Tn50wJx63dMPBJTeZ+83hEN1o6ubWs3RzsPIgy8BNOqNwKVLwXfglry0Zb3RI4hMpMNhvf4M82F
	u0XQ1n/ZFWP96iP4xYWAqbkj8=
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr497388125e9.31.1798902179052;
        Sat, 02 Jan 2027 07:02:59 -0800 (PST)
Received: from localhost ([2001:4bb8:149:ddfa:747f:ea51:98bb:23d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm1069828705e9.15.2027.01.02.07.02.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 07:02:58 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 02 Jan 2027 16:02:57 +0100
Message-Id: <DO0PLNJ9OUTA.2WQMF21TEPR75@gmail.com>
Subject: Re: [PATCH] leds: bd2606mvv: fix fwnode reference leaks in
 bd2606mvv_probe()
Cc: <griffin@kroah.com>, <javier.carrasco.cruz@gmail.com>,
 <linux-leds@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
To: "Ziheng Wei" <zihengw03@163.com>, <lee@kernel.org>, <pavel@kernel.org>
From: "Javier Carrasco" <javier.carrasco.cruz@gmail.com>
X-Mailer: aerc 0.21.0
References: <20270101131929.3169430-1-zihengw03@163.com>
In-Reply-To: <20270101131929.3169430-1-zihengw03@163.com>

On Fri Jan 1, 2027 at 2:19 PM CET, Ziheng Wei wrote:
> bd2606mvv_probe() stores child fwnode references obtained via
> fwnode_handle_get() in led_fwnodes[]. If a later child node is missing
> "reg" or has an invalid or duplicate "reg", the loop returns directly
> and leaks all previously stored references. On the registration loop,
> references are also only released on failure, leaking them on success.
>
> Jump to a shared err_put_fwnodes cleanup path on early child-node
> errors, and put and clear each led_fwnodes[i] entry immediately after
> devm_led_classdev_register_ext() returns. This mirrors drivers such as
> leds-lt3593 and leds-lm3692x.
>
> Found by LLM-assisted static analysis.
> Compile-tested with W=3D1 and probe-tested in ARM64 QEMU (xlnx-zcu102
> cdns-i2c, Linux 7.4-rc3) with valid and missing-reg DT child nodes
> (zero warnings); not tested on real hardware.
>
> Fixes: ffbf1fcb4214 ("leds: bd2606mvv: Fix device child node usage in bd2=
606mvv_probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>  drivers/leds/leds-bd2606mvv.c | 27 ++++++++++++++++++---------
>  1 file changed, 18 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/leds/leds-bd2606mvv.c b/drivers/leds/leds-bd2606mvv.=
c
> index d43fd363d..0bcb83b71 100644
> --- a/drivers/leds/leds-bd2606mvv.c
> +++ b/drivers/leds/leds-bd2606mvv.c
> @@ -73,7 +73,7 @@ static int bd2606mvv_probe(struct i2c_client *client)
>  	struct fwnode_handle *led_fwnodes[BD2606_MAX_LEDS] =3D { 0 };
>  	int active_pairs[BD2606_MAX_LEDS / 2] =3D { 0 };
>  	int err, reg;
> -	int i, j;
> +	int i;
>
>  	if (!dev_fwnode(dev))
>  		return -ENODEV;
> @@ -96,10 +96,12 @@ static int bd2606mvv_probe(struct i2c_client *client)
>
>  		err =3D fwnode_property_read_u32(child, "reg", &reg);
>  		if (err)
> -			return err;
> +			goto err_put_fwnodes;
>
> -		if (reg < 0 || reg >=3D BD2606_MAX_LEDS || led_fwnodes[reg])
> -			return -EINVAL;
> +		if (reg < 0 || reg >=3D BD2606_MAX_LEDS || led_fwnodes[reg]) {
> +			err =3D -EINVAL;
> +			goto err_put_fwnodes;
> +		}
>
>  		led =3D &priv->leds[reg];
>  		led_fwnodes[reg] =3D fwnode_handle_get(child);
> @@ -124,15 +126,22 @@ static int bd2606mvv_probe(struct i2c_client *clien=
t)
>  		err =3D devm_led_classdev_register_ext(dev,
>  						     &priv->leds[i].ldev,
>  						     &init_data);
> +		fwnode_handle_put(led_fwnodes[i]);
> +		led_fwnodes[i] =3D NULL;
>  		if (err < 0) {
> -			for (j =3D i; j < BD2606_MAX_LEDS; j++)
> -				fwnode_handle_put(led_fwnodes[j]);
> -			return dev_err_probe(dev, err,
> -					     "couldn't register LED %s\n",
> -					     priv->leds[i].ldev.name);
> +			err =3D dev_err_probe(dev, err,
> +					    "couldn't register LED %s\n",
> +					    priv->leds[i].ldev.name);
> +			goto err_put_fwnodes;
>  		}
>  	}
>  	return 0;
> +
> +err_put_fwnodes:
> +	for (i =3D 0; i < BD2606_MAX_LEDS; i++)
> +		fwnode_handle_put(led_fwnodes[i]);
> +
> +	return err;
>  }
>
>  static const struct of_device_id __maybe_unused of_bd2606mvv_leds_match[=
] =3D {
>
> base-commit: f69035c81d74357401522b7e4275fa6d7f482a85

Thank you for your fix.

Reviewed-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
