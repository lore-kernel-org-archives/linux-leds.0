Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337677;
	b=phXsV66fu9W2MR4hxE2o4p5tW8iUvHEhu93m1uT02a9vnQcjZCdgvTBnRePdDi83TkZs
	 ThBiUzCnJoGaICE82gSMMiSTpnhG5LjkBKFmxGlXvEeXcsSHjU7LgzzObXJCRfGDIfdg+
	 O/Tg5S0hxdUcnP7RAgljqVl4f8ocwsvA9TJ15yL+8aXTWQjB0vexjk/7+pCDeWuWCPE/r
	 TBBJb3QUKGG3m8o7wZq65KfKl/sxt/fZw/olk030nJNar7yZbf0X5IxuJBS10i/MIujpt
	 1mD1LLkxyzrYWhT8P4B1toTs1nTEoourUxH/Ot0pmwxWrY/ns1U+0bJR0DTZvrc2aZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337677;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fd8F4kAZ6qRRgxwlEkNQTiQGfpNFQ8KfJssu+IPABDQ=;
	b=4+1ix7t/6EUPjrV6JbBLEvbBlZkjFFyAg48yVdBlHx2SI914HAzgu6KtaHEHufTJpol0
	 EFHxNwnFHC2g8C6Q1AXoeqA1lc4IU5HK1O9n+k9u13K1EkjQw0nhCY6095bDBPNNWTYG7
	 Sws4CHOAEAiwa6Qbb/0MFpVkDK+e2mI7DHi/a3yp1WLWhauwOx4IEaShQBurQCq1nLSs/
	 SYJ3UIZWjJKkolTWFTuBdCoCJdcg/cMiumrBFrQuwGKop9mNrrrf5QpZOVd6ZxmVJifk9
	 qGqvQYqe93B1IU5zwAbqL1Ib9Aw1+IO0S5ERm8D/lK1Tki0Gfszct+ToOaJioXDPZvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULqlnADB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD4B606A31D;
	Tue, 15 Dec 2026 12:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULqlnADB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491981F00936;
	Tue, 15 Dec 2026 12:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337676;
	bh=fd8F4kAZ6qRRgxwlEkNQTiQGfpNFQ8KfJssu+IPABDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ULqlnADBzQjbUzHDHZ+he4OkwQWTYbKybxmSrjKwq7yc+vzzQNPiqzH4i7PvZd92W
	 +Nz0Uz9fUQKv6lZLf70irAESdLs+Zt5+RwO/ZOYntBOVaZP0iKJb760CInQQuUC8LK
	 VfRSchqKWFHFL0/adgXjOp2hPjnX/cCy9ei7SY+5TLzUZu/ka04wnc+ftjhUD/PhO1
	 FdWVNmgUc8fvgpol1JBYUZTJeTvh/ovLvJou+9gAa1kSRdfMnZG7Bdt8yHxpzAMzfA
	 IJa7l6I6+lB14XL0h7HSdagTHu835bq6AQMhTA4XPE8mzTr0QnZtBB0SYmRC3GTpgM
	 waGyK/VfNqMsg==
Date: Tue, 15 Dec 2026 12:27:52 +0000
From: Lee Jones <lee@kernel.org>
To: Carlo Szelinsky <github@szelinsky.de>
Cc: Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>,
	=?iso-8859-1?Q?=C1lvaro_Fern=E1ndez?= Rojas <noltari@gmail.com>,
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] leds: Fix "(null)" LED names after registering
Message-ID: <20261215122752.GA4353@kernel.org>
References: <20261128215230.66205-1-github@szelinsky.de>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128215230.66205-1-github@szelinsky.de>

On Sat, 28 Nov 2026, Carlo Szelinsky wrote:

> Drivers that register with init_data usually leave cdev.name unset,
> because the LED core builds the name itself. Four places still print
> cdev.name after registering, so they say "(null)":
> 
> - the debug message in led_classdev_register_ext()
> - the probe message in leds-syscon (dev_info, so it is in every boot log)
> - the debug messages in leds-bcm6328 and leds-bcm6358
> 
> Patch 1 fixes the core message to print the name of the LED device.
> Patches 2 and 3 remove the driver messages, as the core message now
> covers them.
> 
> I saw it with leds-syscon on an OpenWrt switch (6.18). The patches are
> build-tested on mainline only.
> 
> Carlo Szelinsky (3):
>   leds: class: Fix the LED name in the debug message after registering
>   leds: syscon: Remove the probe message
>   leds: bcm6328, bcm6358: Remove the registration debug message
> 
>  drivers/leds/led-class.c    | 2 +-
>  drivers/leds/leds-bcm6328.c | 2 --
>  drivers/leds/leds-bcm6358.c | 2 --
>  drivers/leds/leds-syscon.c  | 1 -
>  4 files changed, 1 insertion(+), 6 deletions(-)

The changes look okay, but this does not apply to the LED tree.

Please rebase onto -next and submit a [RESEND].

-- 
Lee Jones
