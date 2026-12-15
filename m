Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333924;
	b=qTOOAGZeAFcDXqcjxs3qrNVxprBMPEpL1UmZewrh/XmspJ0hHcXN18LY1G0wk2x/Tx8L
	 VoToRFOSUvIeMKLwBbI5cKCHQhbvcgPBAIcX6r40RcBcUv10aIEheObXX6QgS8eE16oHZ
	 fTZpS6NPSgP2uymP83C7vTuIolIM8tzOh+jAtblP6/VMCkh2EBj20trJ5AZ7NjzsY1Bhi
	 Mz3GEJdtrr7vn693Nx31neSQwFuSC0SlVKyrz60HLX2sJQlJxIwYg28tYZ6WvCaH+UIdI
	 gIapYV+mpHAxqPFYQtDD/SzyIsL9zuasFr5iv/xQo1wuzAnuFrJ0dCk5zpbnGDJgQog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333924;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=WJTXkNfetjId/nyyZ5ZevYoXi7mBCfDnXN9tFncZYeg=;
	b=SFFlZ9o8DKaqg6ibZRaw2YU7LVICLWlrESZ+1HhnF51BRhErgNdxvaNB4VbOByV+B6LR
	 /No2ljO2nCuttktmzFGfb8lsAvQOtrq0KEz2miENGnryH3PvfgviyRe7HBTajFicALAxy
	 upTcawB4iFB4g9xt3TfJkDJw94NLQFr2V+VyiY8lfoo3dkumPF7J/8V2skgJcrpgQqWVJ
	 Yxl94zx68yXiawbxgf5kvqA+VWhRX5PQ+upReocRL4VdL/RVjW9BliUr7oe1P5h0ERyGH
	 gEeHBgNw9k/ZYlfKObyUXDh+QKoZWlkgFJf4q9GAqlTBv5I42Z8hDa1rrO2XDC7hiMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="L56q6/WE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8B2606A31D
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 11:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=L56q6/WE
ARC-Seal: i=1; a=rsa-sha256; t=1797333910; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=nFrZVjX+nu0qQ/Wae12Ed2oq8VHzQF6Ak09Ea/h8eHxG9sT9o2jJbvvsRGt4t0COMVNc+0gHLJE5Rj0UcOw9JFgaAaDccS/czFCFhYff+0hB+DSEeraaUF8derR4ekzt+Wh7thgNI6k/iBoQYr8jonFWqgz8EWt8BTigXCrmScA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797333910; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WJTXkNfetjId/nyyZ5ZevYoXi7mBCfDnXN9tFncZYeg=; 
	b=DCnADgM2QbQXiNwlf2awhH/TDntxUGSAcLK7rHHN0zTtyo40zAmI7Ohj+3OlZyYRD96Bmj/47V+AdBvmlfo41dynMJOePT3h8+shRj6vv/qvUmB/rMQF7StvErGuUPO9lSpEAZpZAE4COBVDJR9/cHTAdlWpDFofH23f9FYWq0A=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=L56q6/WEbq61AztE9p59HOu1rLDXhO+WVN5QB5T8cUiBCHnCPuL6r+kTfjdOMclymbV54WmVgeqmavGIU8n6VbQ5jSnAljMdsDkosPFpRAuJ04RNwibcQr4epEvzD52vrviCdfmCpNQJfguve1SBQTrUz+nfanmWnGjob8E51JY=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=WJTXkNfetjId/nyyZ5ZevYoXi7mBCfDnXN9tFncZYeg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797333908165611.4563831505734;
	Tue, 15 Dec 2026 03:25:08 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 9CB91DBA309; Tue, 15 Dec 2026 12:25:04 +0100 (CET)
Date: Tue, 15 Dec 2026 12:25:04 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Francesco Lavra <flavra@baylibre.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Tony Lindgren <tony@atomide.com>, Bryan Wu <cooloney@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, linux-leds@vger.kernel.org
Subject: Re: [PATCH v2] leds: lp55xx: Use gpiod_set_value_cansleep() in
 deinit function
Message-ID: <ayEjMdrKoV3HPg4o@saturn>
References: <20261215103029.1884905-1-flavra@baylibre.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="kj474aktnb5maoww"
Content-Disposition: inline
In-Reply-To: <20261215103029.1884905-1-flavra@baylibre.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.314.5
X-ZohoMailClient: External


--kj474aktnb5maoww
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2] leds: lp55xx: Use gpiod_set_value_cansleep() in
 deinit function
MIME-Version: 1.0

Hi,

On Tue, Dec 15, 2026 at 11:30:29AM +0100, Francesco Lavra wrote:
> Commit 7c977019c53e ("leds: lp55xx: Use gpiod_set_value_cansleep()")
> changed the lp55xx_init_device() function to avoid WARNs during LP55xx
> initialization when the enable pin is connected to a GPIO chip which can
> sleep (e.g. a GPIO expander). Likewise, the lp55xx_deinit_device() functi=
on
> should be changed to avoid a WARN during LP55xx deinitialization.
>=20
> Fixes: 30dae2f98612 ("leds: lp55xx: handle enable pin in driver")
> Signed-off-by: Francesco Lavra <flavra@baylibre.com>
> ---

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

> Changes from v1 (https://lore.kernel.org/linux-leds/20261210192712.154914=
9-1-flavra@baylibre.com/T/):
> - added Fixes tag (Sashiko)
>=20
>  drivers/leds/leds-lp55xx-common.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/leds/leds-lp55xx-common.c b/drivers/leds/leds-lp55xx=
-common.c
> index 8fbd7a846cbf..d8013dc2ebdc 100644
> --- a/drivers/leds/leds-lp55xx-common.c
> +++ b/drivers/leds/leds-lp55xx-common.c
> @@ -987,7 +987,7 @@ static void lp55xx_deinit_device(struct lp55xx_chip *=
chip)
>  	struct lp55xx_platform_data *pdata =3D chip->pdata;
> =20
>  	if (pdata->enable_gpiod)
> -		gpiod_set_value(pdata->enable_gpiod, 0);
> +		gpiod_set_value_cansleep(pdata->enable_gpiod, 0);
>  }
> =20
>  static int lp55xx_init_device(struct lp55xx_chip *chip)
> --=20
> 2.39.5
>=20

--kj474aktnb5maoww
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmshI4wACgkQ2O7X88g7
+prvEA/9Ez0hqqDh4sqMn7xZxySUhforUkg4yRq6QHSb495BEwCqDGR9OskFMign
k6CgBwfIftEHPthgpVTzxeoRx33OAzljPx7naTZhwRlRqjj0TjxZjEbPH7tpB08x
bhKlaLdiRUhhnVnTlOHY1Wr6kv0GKdWBDElFyli/27EFRCw9aF7417tXB0+J9ylg
vJyryiv7IMXT2TeMEzYF+Zfw2T3dTUKrPrVCg+TOIecO8CE+VY5qYP4EugeXjBf2
jRIyTIKNgMsBeRz8tC6SCRreZ1ORObjAouJep+PQpqaD4UeNmUzba5yxvf1uJyru
8T93Xk4BbBUwXLMEOK4rr+LGM0Rspb7TFKX/ATsTdTtzXrOt9eVwARlLD+uwVGN3
l/mkWiU8Y6wzcqhR2RHFGfRLuFf8BZ5Ew4HicPmBe1RD6kIV2yjSQpcJl83hMRFZ
Akuc5E+b4J05rOQWcZBjh5Ei1U84rltfwx/LzCAmbMDxaaF4FsI/kP+D+TaSeMgl
bLKd9E0Rvy65X1RJLG4fZcoXUP1kuCGzzq+Eyi/neDRUmz/eHY43m9Y+ibaOa1Uy
bxlWEHMOC8lcO6rtyNMjWcSAZm6e9emrnGBMmzKud7IcvZJ8hKmycyJhQECcpiyL
nrSne1UTo+UTRr3KfR5hCZbSvDx5R9cGhA9cKKf1N4XYcw8VIEM=
=qZlP
-----END PGP SIGNATURE-----

--kj474aktnb5maoww--
