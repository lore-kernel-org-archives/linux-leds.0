Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123492;
	b=DAWiGwUFfvGHjCOtrFDDLr2xPjshVqI6Oqb7L11KWuXmrT9J8Xvt0+WmHZ6+VK5JE8Tb
	 18z1XbciK+wxk06ZcJHDKNOAUC1NgovnjmTnUKQvDhB3MS9JDc0UzqMKM4bB9BX4J/VOS
	 w9CIOsLMrvT42pOyo7sOx8V58c7h3iWo3q4Xu6BWr9IFhnM6+fgxa4zUavQzNHQhKXO4K
	 mFTtUV1o3R5+h8NNuJ1GYEfgUwHqysfBaY3AwMb69GP0gqSQyz9wUdKQ6ovFex2Crl/0F
	 1A+n2DCv2DnLVDApp6jEVeNxtekepANxYib9/PqOsrjuVcyj9RgXjNmkzKVxCynSyBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123492;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=N6m65v/jnKbvGJ5n501G8cWfKMJVhUevV1MOlYBUycQ=;
	b=UtX4VeWN9WHQg/+3UdPD76gQrdG4co9+aBlPgX4O/+CTM+p7IT+n1aotFuJzohEWfA66
	 /uE/yQlfrjCYRHVRdIJ4mZfdXRNz+12x7bG8zvAYZY4yzWkVQgwNBGGH4JnvPhUGaRj9u
	 uLGh5bQebITOP0szulCyQhz+Fa9HaozEEZH6GjeKJ+Tc1s51T8RFQ46D9Sz95o7yCAmK/
	 j8K5hn9oNIfcSk1q/4VwnVMsyos7m5H0aRY0ycE6tlTj00FMs1a7PQNBrsZvA1oFKXn+/
	 ZMOrHYvNCiBJtdz0gFQ8Jj0z2Btu1MydaKnUBM7v3JDXCNwLg8Z+DxqohzwRyxYQolg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPpYTk2P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4A8606A320;
	Tue,  1 Dec 2026 11:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPpYTk2P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E028A1F00893;
	Tue,  1 Dec 2026 11:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123491;
	bh=N6m65v/jnKbvGJ5n501G8cWfKMJVhUevV1MOlYBUycQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GPpYTk2PkA7ooHzM3j1BnIq+TEZYgUoWtTm6QPfWKWCH1B9j82HzLQNSXM7qmnKEh
	 dYecvynhj8Xm6j6YjrrMyrvIo8ZmP7cuxqyTrqJ38i4bskDhnQXAHioMGa4NYJNlXc
	 gYdRBxZhdnIlJtBOezU4V1aiR8Q0BaiAZVG1areAFg59XesdRpXNt0xlSY/Z5thJoh
	 VJuhXnsnFgFZ1pPeqWFJQEYGLp8AyJWAChfCpFaLvhYyF7f2mun9XRW16jCyJsWotQ
	 j3JDogi5g5EvWs48L9S0LHxyn/OOxwLrJh7nR0CUarqydCx9MC1kFIua9PVRitOtye
	 OKt1Z9u91NaOw==
Date: Tue, 1 Dec 2026 11:11:27 +0000
From: Lee Jones <lee@kernel.org>
To: Peter LaDow <pladow@gmail.com>
Cc: Nam Tran <trannamatk@gmail.com>, Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org
Subject: Re: [PATCH v2] leds: lp5860: Add I2C interface support
Message-ID: <20261201111127.GL90630@joneslee-mac.roam.internal>
References: <20261120-add-i2c-support-for-lp5860-v2-1-bcb2ce00a7f5@gmail.com>
 <179568570057.32537.6911328929277957458@kernel.org>
 <CAN8Q1EfnpvQfun_o0khp+v8BScXi=3fho+AKXxtsq3W38jds3w@mail.gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAN8Q1EfnpvQfun_o0khp+v8BScXi=3fho+AKXxtsq3W38jds3w@mail.gmail.com>

On Mon, 30 Nov 2026, Peter LaDow wrote:

> Before submitting an updated patch, I have some questions on the feedback.
> 
> On Fri, Nov 27, 2026 at 6:30 AM Lee Jones <lee@kernel.org> wrote:
> > On Fri, 20 Nov 2026, Peter LaDow via B4 Relay wrote:
> 
> > > Changes include:
> > > - Adding the leds-lp5860-i2c bus driver module to handle the LP5860's
> > >   10-bit register addressing scheme over I2C.
> > > - Updating Kconfig and Makefile so I2C and SPI bus support can be built
> > >   independently or together.
> >
> > This is also not expected / wanted.
> 
> This is unclear.  What is expected?  What is wanted?  This device can
> operate in either SPI or I2C mode.  And it is possible to have both in
> the same system.  Or are you thinking it better to do so through the
> device tree?  That is, the driver would support both SPI _and_ I2C
> mode simultaneously?

The comment was about how the commit message was authored.

> > Take a look at the Git history to see how we usually describe changes.
> 
> Or is this a commenting issue?

Right.

-- 
Lee Jones
