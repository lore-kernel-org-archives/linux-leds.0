Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302522;
	b=t2CgCw6rOKsLVWPp7K91abm9uxh1fU+zsYlna39t0vzQfCLRXw6k5pM54///+G/b3fV1
	 6KnbUmAo/hXJBi3yGVbH1OI+ZgF11cjI3IfD8TFzJi4V7UhlIN1KMM5hWrTh+s2v0qpU+
	 dkU4MyTiAqTzQHxG1Sxdi4V8YhVpSazonbY3rMPDlXZw1GlH8/nUJnGoSWs0jm7Mx4HT6
	 iZzp9pYd6jnzwBdBgCSCE5VYUHeRyUdbFFThh/+hW+GASHlV5WVc69DO2pdzTh1X7wY1/
	 zJdJ+ubV0AhyZ17vPS/IPH8wi5uRXyyQTqJbda9dUj0xL1OfYaGatwcKGFGCokYpn5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3d6AegPDiUw+3Kl1OVQIYupNFj5QRkM8GBD1+BagvCQ=;
	b=GRHG+NdrX8ek8P12x+h/SzbF4GqXINboyBpVcOGBs7T8PPNL/xw9PRx7AK76jWjdPkHP
	 8Znw3yZW4LKaPxXyt639qEqGRaxQGR8CzGSUWWLjGDqIWJFMcey1oQOxFuJy9spmIuptm
	 0zTH6dd7DsDoDpjPb7WRGdBUYOhoPNdjA5eHeXh1mHdAbtCIJkJyGxy/MpDxRkkB+qoJR
	 B4PxPoG8UJ6xbx0VywrBYCYlLdpVUKD7jMdw9LJbnUYzIiwqEtiKvrqDf9gbo0y4/o9ka
	 ozDQL86EmuxIOP1EDPQFo5JYmCUGXE7PulBuy8y55q9CQl9+UaMcTUdeGIgXPpaJxAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFCupHCC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E62606A31D
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 02:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFCupHCC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041CA1F00936;
	Tue, 15 Dec 2026 02:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302522;
	bh=3d6AegPDiUw+3Kl1OVQIYupNFj5QRkM8GBD1+BagvCQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JFCupHCCvOesuIuyL4Kai5dkMZvitrn6i14Naf+6wyeSKOcWPJ+zjlX9cUwFuTtxA
	 lL9ROEf9lPyPwuvoJvv1ZCJkdrTFyDSgMfTSDNuy3RDe+0pqk13j1YRxELDoxtHKd/
	 Smg6OU14TbEz8PlDDNuaBW2NvN9yowqqirlMz41oHsxjG/7b6ETCbIq79Dz2JnCGrh
	 lFx/At0vVeBoRJ6rF+5n3g2CGKiojlTRbKIjhAY83oTge3lRbjijv18Pwf1cpQh/6q
	 5m97UTarViLCNffspVYflTDYJGpMllTQjJiH0rRYD2qXXAj9CMR1qi+QLrnYDmjEJO
	 O88ZIDhcTCfAw==
Message-ID: <sashiko-outbox-269841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] leds: lp55xx: NUL-terminate the firmware before parsing
 it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zijie Zhao" <zzjas98@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214-kbug-l2421-v1-1-5f129dda9bdc@gmail.com>
References: <20261214-kbug-l2421-v1-1-5f129dda9bdc@gmail.com>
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
Date: Tue, 15 Dec 2026 02:42:01 +0000

> From: Zijie Zhao <zzjas98@gmail.com>
>=20
> lp55xx_firmware_loaded_cb() passes fw->data to
> lp55xx_update_program_memory(), which parses it with sscanf(). The
> firmware buffer is fw->size bytes with no terminating NUL, so parsing
> the last byte of the program reads past the end of the buffer.
>=20
> Parse a NUL-terminated copy of the firmware instead.
>=20
> Found by a static analysis tool.
>=20
> Fixes: 9ce7cb170f97 ("leds-lp5521: use generic firmware interface")
> Fixes: db6eaf8388a4 ("leds-lp5523: use generic firmware interface")
> Fixes: ff45262a85db ("leds: add new LP5562 LED driver")
> Fixes: 33b3a561f417 ("leds: support new LP8501 device - another LP55xx co=
mmon")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-kbug-l2421=
-v1-1-5f129dda9bdc@gmail.com?part=3D1
