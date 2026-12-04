Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372928;
	b=jQI2Jnewye7WdYj8XrZaNGyLFxYTMq4TNkrXOFChBxst23k6g03m8MtI9zol1Wyp00EJ
	 sSuKUZ42M9141tkzhWays2GPe2QIRpqGeK0nFIJJSc+ahZlgcWIQYRLCk/3aeIE/xzsyk
	 R8O0YsIaiMWnNlfhOtATfZ/8srwuFeU1LHEN6BCOUNIjwjr+6aWZ7nWOxSnoHtE2+o/7i
	 XV1DwQjy/JDOWTwV2FoI1cWc+VlXF0mKgEBPEab5ys0IyUWVFq6yLKEFm60jjj1mqFcEd
	 Xb/Fynyz5ssj1PvdNhTymSjg/bEmL7pK7rX5Qjtf827FpICWaL9A1VRuaME99rVjhuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Cy3j4N3d8UZNHbEXor0hEaz3Mjd33LXMOUmSCcqLQ/U=;
	b=JXhmrCN4KP8qYL4CkGWsSSzfz0W0ec8DXJizaAdoN5izhYqJ5XQX/inpyRMWkyF9tN1k
	 JGQzX+HNLooGbBi3BvENv7TnKhrNBixBUWKlCisOfzbmv9Cb9xMO3zHn/LNHxqHr87hvV
	 Kike/qoQSih9X94QlelTeeUZCvJod4MrxVvu1mcpC4iSVRf8HKM5LoxDMKw0xMVPa2zIp
	 vYCsO8w1WQm3e70yFyvBe413GGdRMlqb4QHIAENmeuhqSuToHke0ou8VSPUXaRLOldMO2
	 I3Tt1hl1Wy0/JAEsCN4VAbhDKJSDLJQS5sJ1cGLKzkhtVZZheDm/zpddYg8/m1hOHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XiPEUWLW;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025C8606A32F
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 08:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 025C8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XiPEUWLW
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so377175f8f.2
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 00:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796372926; x=1796977726; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cy3j4N3d8UZNHbEXor0hEaz3Mjd33LXMOUmSCcqLQ/U=;
        b=XiPEUWLWsmTGvkaxU/5ybtkwgW2Ml/SVOy3CZHqwXTA6m6g+AeOq4GK9GlQr08Vqri
         xTvaQkScrQnx0IMNhflZyY5WNmTKI2uthuaml7OfuV2ERfbS6ReqWGWTHhKsMMacnXlv
         G41TPHOMH2eOynh12CH71SH1em9PUf08Tcdzdf9Nxc144lIqOct+zvL3sGEhwXC69pp3
         i4eikEzjN6JnFU2AMVGy2PQ31YwbzWTS5gq1UuxvskwuI8ldR1ibTinHQpVW3rVxyaly
         0A5rvkH+TXJaIHCJruENyqPaGfElhM0ZoQupY5k8QOpnmOhYeTnQg2ZcMqwswjoSRCF0
         kKjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372926; x=1796977726;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cy3j4N3d8UZNHbEXor0hEaz3Mjd33LXMOUmSCcqLQ/U=;
        b=rzOcEpLVHPEiFH/dFA6mFfKs24k09b6HtR0GuzLsdRhv0VpvWGo0TcSAj8xJLkv0hu
         ays6h/rekkJitZSn3U2g4TF1o8LgUBIcweQVJoXwbjoO9g+YKpCia+zbh6OYYwAUkV9a
         QWnQNCA9IRIeitNkaQjMQ+ILbuTg6b4c+Ct270sn+l5sovqVaYtgkeZfFl99vOfJ8diH
         YVwoVzjKIEon5Hu8/hdil2J4e8LILXxZEzGBoO0E7s6sZH8XZ9TNA9nZKEez9flLSMj1
         arz75FQbjJjgfLsOsmzpEafx28lASze0J7cESEGPkjShIVlk10YFU9NRIVHsmYq/2+n/
         /+4w==
X-Forwarded-Encrypted: i=1; AL+hErGrmOQ5r/PMNwp/8FoitFcZxP7QTLV90fyXygHNxzrdQO/AEaJZRLo3wM7V7EoZn8CmjZHaEg1EcAQs@vger.kernel.org
X-Gm-Message-State: APuU4Z9li+12KmldnJG629MyMqhu5sDeRNaxAF1TrfhPIHl4/7rfY3DX
	m0fMmiNvB8mv1PB+nx17RV22Y3jz1vl4wBPUd75tsOkCb0mpI+8b2IlGu0sLVyeUq4A=
X-Gm-Gg: AZFdTZfWunik+waIQmCe+gF9nL4Ok5jcsIUCnUbj3q5yWD0crQJwjb21RrANbmiK37Y
	VgWwJ0V6Ca44T+ERNdxmTM8Xf68bj059Tq/LjJxpzpQrYYMtoXRbnbVUOCdM9cnLc1USbhVvQtF
	1y9tOB8au6zDnJ2eusPr3FRwPJ45Qo9/HQ7bZIrgTQees/Pv4FEVBmZzb0d+T1mr6EeL3SgDZzV
	ewLhyEUfmGT9wW59Cr1kBK3hkptOWlk/KV4pJOR9t8+0PVZP8hKV49QUfxZajuD1IyWZkiyyWei
	U0W8hWgCWR/vomJki0/1gOAf7pq1d8a/+u41wfBe5bIGw+MbBIAwXEBBwsgeBYs3U0AEYN5CE9U
	kN/iwM6mZN4em0t69wUlCafCTPZ55dyb3HMVMdfieL/jwHkj9IdShLPlmiDt8Opm7H9dL/JnhoW
	oQOJgTZ3xij3WbVtB8KrGTTc+S4D65ICuR0NUVH3VzE4zMs15arhBTGLmnKaZVKuI8H+xHCW5oG
	odNdrLB4fGDCVPphKynl4lxWE7aLxGx5C76A3bwNpgzQlJXYECftiZOp1jkBKdmKldkm4pi/uFV
	OXNR5E1myIda/lfNWr1qePXSAn8dpk9wWM61xpTTvvKjlk0R0zuQ1GUoX/qg6fVDGQ5IpVvNfNA
	w4qf7TFOsRFedfMM=
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr19733765e9.11.1796372926388;
        Fri, 04 Dec 2026 00:28:46 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbeb6c765csm23827755e9.3.2026.12.04.00.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:28:45 -0800 (PST)
Date: Fri, 4 Dec 2026 09:28:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] leds: Add StarFive JHB100 heartbeat LED driver
Message-ID: <axJ5gq7-PglzWdlc@monoceros>
References: <20261204020702.3787-1-lianfeng.ouyang@starfivetech.com>
 <20261204020702.3787-3-lianfeng.ouyang@starfivetech.com>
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
	protocol="application/pgp-signature"; boundary="a5m2uo5dmo6ilssu"
Content-Disposition: inline
In-Reply-To: <20261204020702.3787-3-lianfeng.ouyang@starfivetech.com>


--a5m2uo5dmo6ilssu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] leds: Add StarFive JHB100 heartbeat LED driver
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 10:07:02AM +0800, lianfeng.ouyang wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> that I work on to delete.
<linux/platform_device.h> already gives you of_device_id, so you should
be able to just drop the former.

Best regards
Uwe

--a5m2uo5dmo6ilssu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSebkACgkQj4D7WH0S
/k5e9Qf8CUkhAsl5soaPWc8L5vwYZYVHjEliSZ2aGAL1gI8IIdThP4ZTjIpBf4/3
meEPaMytCiedFO4F8+bb8WLx8+Iu5YZBnnA1mhdehudXY0Wgy49f6xX0ALoJSMGv
JbMPny4XJNaisH9g1wYH4xLGKg33+YSfxCaEO13XhnfIzwO8rNzrXqOLuUfflmBv
s32AdONjXzKyBi6leanpdl8raV/ovXqlF6u42brLnBFuF3O2THWvwGosUXATGMwK
JZ6Z2Bzkw+KVzOsx/eoHULXb5Uj3VR8pV9My3Hu4GskZKRT4IBVIjHYbRt4YaoYY
0626rRccVC7fqUi0fldU2QtpPebDyA==
=BUh2
-----END PGP SIGNATURE-----

--a5m2uo5dmo6ilssu--
