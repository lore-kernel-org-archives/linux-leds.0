Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391771;
	b=IAHQStbJkDjxjRlaaNF56kpE+p5HFHTbyhWQ8fvgboaO8TG4N9AxUIxL1cKr04rGTkcl
	 NkkiJeVCpEXiKv2TMRt4qedjU2IlrOLMUvsrHtGy6x/17FOOZJpA87LhOaGyIzPOuTEHl
	 MHxKmVFhkHgca4z+4gmyweRQ0rh/NDSR1tcEcFrbXKd6Dw+pWG0/VrVYiCmDr40WUH4ik
	 r3zZrsvbx8bvEogrnRxoYCWQ1aG7gPhjVj02ZOWmycwUd9RAC634uwQwMtwa3o2Souo3N
	 7ZBie2i2Hn7HvkrRcC2ArztI/cb67u4zmjFnKcpnluKNBRG0mnE3KUCOXaqw5mTjCbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=g3qFtlKMe/QqsvJSMTDSD5ocr/qpK4AMJO2zoY68RMY=;
	b=31eFv2jWf1llKSS7LlRmPvpik3pg0Dz4piy5urtOJot6lv526uc6QFtpAzTJMQIW3ttL
	 ntzLmyWR8ZmJ3a2wa03tZDEICkaDQdIkc0lwR/d/XvRArVgh9CndzoJf2rmyt4iHgptU6
	 P1N81sClW6JAUtXuTsg2CejnBtYDYkS9nx0jAx+ZGHFUuXVLX2uqzx6e9ILRDvxiBTleB
	 NMoqp+uQTvcCYYOoFipyDkR1S8AnBy16d613MLG/AaEbkp6ElMjHihxbo+PmzgMz3U1bU
	 Kv7Jxsnojwm21Vpsn+qzCRapTDI/EnLEg/jEkyUXh6RnqbaVhoqFz/qdlpMr2qjRjJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=C3C8UMAF;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6084A606A32C
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 13:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6084A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=C3C8UMAF
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 9415B240103
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 14:42:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796391768;
	bh=g3qFtlKMe/QqsvJSMTDSD5ocr/qpK4AMJO2zoY68RMY=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=C3C8UMAF4IAqt6aqDT+kDbpTRWFRjHr09dj7gF7WoKOWHBSBT9Z9QuMlcbpAU4vBz
	 oV+26tZd/NvPXliYHzZd30TK80Y9wqQoJs13y9ZJHEWkGsR2Hx5RD+pbmyo73F5PPy
	 7iVFedk98XaBkp1VGvWJkjcghkIq+Ak11XUjTBtmojVnzWL1uMnPTaZqf5XI4oBWty
	 xaIVd4eWhJCs/tGOr3sPMh1IJNrteIXp1WiAhgE2C7RHRzG1tiCxV1WS5CQRpTqOFK
	 OfositKQlzu5NQHI7eO0SnjSBzKWU/ROlxycKO86vOOfzcDYPlVNFrVehPMYMYozNX
	 6cNghCK7+w7aA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgt3T1Xvbz6twP;
	Fri,  4 Dec 2026 14:42:45 +0100 (CET)
Message-ID: <f5071a8c84dc809d69f40de9d89aa53bc1b62982.camel@posteo.de>
Subject: Re: [PATCH v2 3/4] rust: io: Implement Copy for RegisterArrayLoc
From: Markus Probst <markus.probst@posteo.de>
To: Gary Guo <gary@garyguo.net>, Lee Jones <lee@kernel.org>, Pavel Machek	
 <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng	
 <boqun@kernel.org>, =?ISO-8859-1?Q?Bj=F6rn?= Roy Baron	
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas
 Hindborg	 <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross	 <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida	 <daniel.almeida@collabora.com>, Tamir Duberstein
 <tamird@kernel.org>,  Alexandre Courbot <acourbot@nvidia.com>, Onur
 =?ISO-8859-1?Q?=D6zkan?= <work@onurozkan.dev>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev
Date: Fri, 04 Dec 2026 13:42:47 +0000
In-Reply-To: <DNBZNA8SMG01.238PO153HCTZ6@garyguo.net>
References: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
	 <20261204-synology_disk_leds-v2-3-12815785ff8b@posteo.de>
	 <DNBZNA8SMG01.238PO153HCTZ6@garyguo.net>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-WVlb4opRq7kJnddc2PNU"
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt


--=-WVlb4opRq7kJnddc2PNU
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2026-12-04 at 13:38 +0000, Gary Guo wrote:
> On Fri Dec 4, 2026 at 12:21 PM GMT, Markus Probst wrote:
> > This allows storing `RegisterArrayLoc` and using it multiple times.
> >=20
> > Derive is not possible, as it would introduce the unnecessary `T: Copy`
> > bound.
> >=20
> > Signed-off-by: Markus Probst <markus.probst@posteo.de>
>=20
> It's already in linux-next but I think it's via drm-rust-next tree.
>=20
> Best,
> Gary
Thanks for the info.
I will drop the patch.

Thanks
- Markus Probst

--=-WVlb4opRq7kJnddc2PNU
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsSw1QbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPSKgQP/3Jt3goC4o/MBYVWOmuF
jJrZRurhdYCcafo4fzDr6DbnkqQ0xGf9JIuFMlFwsBocW4CgFFMw5+MRdhLmbOQH
hsVLVneO6n3M6GT/mWeX1F6z78X7I0A+VDCoWDtpVgnmIjCyfyNYpvxQ2hfnxnor
TYIyDZ06kzRCdm/eoSM2KuWR28MyeowE/Bf7xdQo6EXzUfsLu5gs1Em/JLNyDVfD
ZNI3rM9WUeP9MsRHhvxGawKHy/kFETudsazqg7mQP8w4wH2+6sTW2WFFVSPNrLkG
9VZHB4mhUC9ScQxJaqQrPjcQYTK/d7RLmd7wKraszGFMDdO8yLWpP0l9XrzVugJw
ELNf1TZrxXY8Llqp7ilhLWQeW2ABzoYRBp/HbfSR+7TjHD9KRUXle0kJE7Z8CFtG
mMQxlJc2+iGepEYvJ6QsYQ7myoc+CkfZ2rN/X58aj3R/QVpOrF3zvlvzkYxSxUOD
ri+QI4Rcj9Y5yo+vy6jCxEYlyIJG/S0Gp358qGnrwLOEn1xlk6X53L1tyLLB3A+S
uthlonYMbcaWw20elzF5GcOMxDS5JrJJAgTVLo9ZIfR8uZHiNuVew6Umbjw8m7IE
xuK5mdX/b4HwurHro8Dnb8+PaSNSYIjC3I5lsBbMSEsNgeJo5NL7l1nwPvoYK+cv
QDIorlNMi7t2FFvV6VWd7tmF
=s1WB
-----END PGP SIGNATURE-----

--=-WVlb4opRq7kJnddc2PNU--
