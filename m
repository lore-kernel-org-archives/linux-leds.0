Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840658;
	b=Vq6+7HonPu2nc3FUAg0ixzOtudwITWuKWAzAcHxYDkQ3+GG67baCnWhrV4+cpsTt5UFv
	 xgyzSS2nu5BYW5iVjtNQKtU2d4Um3WIZDSVY6sD8o54IiEZ4Qhv4gAmMr/JKiU0r3wnxQ
	 hoapJf6o1c5p/x83Q/PcdBmoA5d80Zv57xSekMITgYNImiZuQVwr91Caa4cBAyxX9mrff
	 saoKWLy+P5l8Zjb1Sm/AD1GF6sOEF3xbAhK5/luJLpG5kEavg2csZVdqkC/eWvwp4B8c7
	 9W6QTF73cy74W7LQKLX2ThsWdwmTwkSjUEbCo9SEpUPn38tfZzd4JUYmEUaEfpWjJiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
	b=Qqy0L61ucbNx42O3d67Y7jSz9RSml+IbzeyzdbjEr5vwO9/JdfOWA8xNrOMsYQLGjEHc
	 zOQx93avk6+RNwm+jDxPMXr4taYm/2uhqQFflIl72ShdbU/G9pSgO9+WINDfK+BooV/kO
	 Xf/+T6EFR1AdyRnSgcRicnRa66g/9iZh/V09Hb+WD1OSjozN5B31tWIfeo4FwvMYURkUA
	 jDGm16+OKET1hMS4aMkfwgfnLtycowK01PdHlVJ3pZ5RebVZ+iZyw2QWcffYq7D0rLGbq
	 bjvPrlkOBqqBudptbzMqO3R8axgWyXkuYhNF/Ja1pSs5te7qhuxEt+k6oRQhSvLTcjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gf4RGJAv;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB78606A33F
	for <linux-leds@vger.kernel.org>; Mon, 21 Dec 2026 08:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB78606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gf4RGJAv
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1787440f8f.1
        for <linux-leds@vger.kernel.org>; Mon, 21 Dec 2026 00:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797840656; x=1798445456; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
        b=gf4RGJAv9C9NRXssSaNSLr8BtT0fVgcbzhDXNJ76FIZYR5N22f2F7QZBL+MiOAFQyZ
         TExdqOHiaIn3udSto8SXO44T1KSf44fNVOUpRnpctMZVVsfnXceOtQbn2H6TxV8E9fin
         d89/eA7+bSuQBj1jPs8QORCP2KZM7pNJ+RYkdcmvJshq8Uzzu7DdHmu255gLay/zpXbZ
         63LukmkhKG8le+7b08cc73rHRQV6w1c/uW7aTXPe3ln1qZjr11ni5pUFgVQuBISLlJvd
         0P+AykEogl8cPzxKniWY65hgWAbBUevxycLKHveRF55IG1H5a9f6GL8Xm4m3ann/x4yF
         Qhbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840656; x=1798445456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aX4dxmtk5ChjeH+fyGn7NZbcQSCJLyFA4U9WpOYLw0I=;
        b=YMVaCU7jEt0zUwMnUTyMnbgpKA66M4HsbDmPgGrPDn7jKKD6apZA5/aCXYS+7wF7db
         KRUtYOf5HiA2Wz8c5rUWfR7nd9BemXWXJg10eyDtSTDRvJw5VGovOyxDpkROIb3lHDsf
         JHPRkzg41iifK2QUyj5Z7p/z/jGDIVdkuPuq6J4gGsN3Thn8+MMQw7p106ELgbpWEQoi
         qxoo4gKlug8Qb/0f1HT9thh3pZaU1/Mc4iCzDoMgMr6Ng82aIpfpGvxLW1HgSoN6TeOe
         lMgjujhCRTvp2KGf1GQGZdwF0bGmUF8h6XwcdvaKCqlwxw2iDvy1EMIcZMPJ2Wanb3H/
         1YAg==
X-Forwarded-Encrypted: i=1; AL+hErFRiRY3Q941uonT6tbrbuwchcNtoDX7k9WVCEPZDkXhpanvTQqoNv8e1sd5ONOkiknl86aJBuift6Cr@vger.kernel.org
X-Gm-Message-State: AB4q+uGPEVxOsxcR/j1GgQWsvAvpOAAy9Pg/0PiHLzCWf+aTzMC7Nlsw
	GjWshQLUG8okQuyz3EuwzS6wqQ1OncgqvENeTlzrK7afH8R6svsoGmdA6hvUeRTLL1E=
X-Gm-Gg: AZFdTZd3gMRV0tyMk7smxZm380bDWQMfJAT95y3TEsmjZDmhhLQxbYgv0WEWnP5tRrH
	jVzDi2+4zmga0cZ9B9DH5mm9QnXNVcMbOUj8MBL8nn+zUZBxhCMA08TFg9BAwu8nHxdh+oRPlEj
	zXzfK9wNQWLjl4BOwAJ/l7L85Y4ZJRyIcRKX+lx5q9jMDor5yYV757XYYJ8B5o+MC240sCqy4GJ
	IbPzgPYM+9CMFjGSAXFwi7x4Rwb/aYzp9tSrHirBhJxVOTZY3OpJ3AG97AcZyv/PJUdcn2X8GhG
	bXIKLTQIURTFv5uPaIvrRZn/yFudNPo0PsQzx1DHGBi/HuAEIh0QpR8ZhvVbNdPiuNrpsftR2NY
	7mkMLtiC9gmTNq+vGUg1BCWxVGOxfJzPwQQZ6a+gXOtG7h3SPOF7pMth6AMyR9KMD4C7EHtCfhe
	hmxpVR2oITh27FlXolmGC1m9fNJ0jX4S2idtF+9y6C1XHTsA52F/w8LSKRZ52FzblPucVwDri1c
	H1mVIIlG9r9IzpFD+aN9MeqrRWdPw4QCFH2HFmIXJ5Qwb1YueyW2/F9XbWGnG7QahWM9cB2bBxN
	tjhicRHyiRWpmQvRaa3E1OiZfSgRaUe0uQWLyaK2fNrJbqDSBXi04pflsP/fuo+ztKa/OzlN67G
	rfS+5dGv2V/ZCX5t6rOQ1cIXSDq01FiG6VUas6tNyMkJX74/EgOjpfqm63JU=
X-Received: by 2002:adf:e011:0:10b0:4ee:6878:e2de with SMTP id ffacd0b85a97d-4eef349f648mr7277556f8f.5.1797840656115;
        Mon, 21 Dec 2026 00:10:56 -0800 (PST)
Received: from localhost (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:249d:da7e:d557:4628])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm15887079f8f.17.2026.12.21.00.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:10:55 -0800 (PST)
Date: Mon, 21 Dec 2026 09:10:53 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: lgirdwood@gmail.com, krzk+dt@kernel.org, lee@kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, broonie@kernel.org, 
	andre.draszik@linaro.org, linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
Message-ID: <ayjeziTgMdfidFoG@monoceros>
References: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
 <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>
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
	protocol="application/pgp-signature"; boundary="72ochaaup7okub2b"
Content-Disposition: inline
In-Reply-To: <20261220-regulator-s2mpb02-v2-2-cc370e902cb4@gmail.com>


--72ochaaup7okub2b
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/2] regulator: Add support for Samsung S2MPB02
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 02:54:31PM +0000, Jiang Tianyou wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> is good enough to give you of_device_id and i2c_device_id
without all the build dependencies that <linux/mod_devicetable.h> gives
you. So please drop the latter.

Best regards
Uwe


--72ochaaup7okub2b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3wgACgkQj4D7WH0S
/k4aUQf+ICjWrqWIP4hbv/a6QwIUcWGbgfhlyWc9YjfFSI/zuN/7xc/obX8cJADQ
kOiHfrJBgstYpsotZC51rGjMPKyTi4XYozs/czO9sHVpVIPni6LxhQmQE9oA8v/4
gyiSgsI6QWGjaTSmK88/E/pavoZx0qGXp9vfmO6EofYcKNcmiG8Z3+b00cJQ1eva
dI7+lMb1jIQhajEBPpADdKyd9sNmSIY5JQj7vxgJ/6FQIHZuFgRJK9tWp8W6Cmus
909rewUmuBzMy9tVrmcAGPOpV8X796DVL6Jhdl5295EuapqLHywOhHmlOwyEe3Th
nblb0b49tMO+k/jWkjiq3dWYNrhuGg==
=wj7/
-----END PGP SIGNATURE-----

--72ochaaup7okub2b--
