Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224094;
	b=TCdxjGZMmotinDiMdetIyXR/ScI99qxpXuqwCB+sYMCdpWmzu/dCC5P6NVzLJjK7UUlq
	 FNv/55f2kKWQnQFB16HBAvrvKwSnOQsU1U2iS45U1YH1J5rbLEgXntVo2k2EGRxaBw/61
	 fIzd2UA5C1BZU3xz8E7wOGuASOO4VjputFkdIbgkvnUXo3FRevZJ/YWHJRl9TnA/pNLc5
	 tu/XKoh22hdTZ3y9KTbznwLblNBUbWv8eHcNX0y/JgEqWYiUOCYSS43M+KEex7A4Ujd/c
	 iakSFDsIe2Zc6cETENSwoxiRzgwV4aLCSZP/izziFk0G8eiY2ygOgYqIH6JBRdbDe9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WFBb1sWTX9ltyhO5bJU/u5iWrD/JrRUdxDdD/19BCWE=;
	b=RX/Km/mBB8lW5k9hi8EGMQZNSL4badmRUB1H1Q6xkVDORRc+FLFQgOdSrqT/Z1oRv45D
	 4lz9YR2i567MR8PI4VTM4bPb8+m7FwlX03Nf8Ikz1+fQUmzFLqFVNY8IuTxremHaGok98
	 lJARg+EcSud1DXh0Vhd4wqpZewUtpgyBqGLGDnrEuM4RQ5MbLUYSQpJgT0KoRnOvCnBhD
	 fdiHBMqeaD+wV4kioo2zxS0x+JOo0C1gsF5UGOJdDLuPcwb+6gE7EspIPOuI4WeUsUO4w
	 5N51aT30weGCFD0yQvrhAqDC5to6dZfZvfUjSGGoN1Tk9mvBQ2VfMemD3DSGc96c2jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lqc2Ew1v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C65606A323
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 15:08:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lqc2Ew1v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274171F00893;
	Wed,  2 Dec 2026 15:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224094;
	bh=WFBb1sWTX9ltyhO5bJU/u5iWrD/JrRUdxDdD/19BCWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lqc2Ew1vroh6daCfqz3E8aYSvMPjEHkQMMKZrcPbUQOtPmTggUaCeqXfuBY/3kxlx
	 J0bZGtHniEHKovNUxU2l3m39C1Az/SYN9HvXL2Q+5pAruo8E1YtDPW4D8XlUjesaXI
	 uUKkf+068/1AUCyZXsNtg5CqLVgtqDw5mC2lCq88xu55x+fUXJkUdg54pHGmtQKImY
	 5YwFXxhHtxl+/eNiIrShE/AGQZDQMeNHGn9n0hZeCh0Xko9H5ahPKBm2pdP9X8qMZq
	 BbfkCEj0lHDfZogXZIYW7aGzY+bMmgySC91VU81VuNpbI0mbmJBomj8IeVm2BK9CLp
	 fimOvoL8qzZXw==
Message-ID: <sashiko-outbox-246050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: leds: sun50i-a100: Add Allwinner A733
 compatible
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nguyen Minh Tien" <tien.nguyenminh@embeddedlinux.blog>, linux-leds@vger.kernel.org
Cc: lee@kernel.org
In-Reply-To: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:08:13 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

> The A733 LED controller shares the A523 register interface and can use
> the existing A100 driver. Add its compatible with the A100 fallback.
>=20
> Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202150426.1742=
48-1-tien.nguyenminh@embeddedlinux.blog?part=3D1
