Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836411;
	b=BqtIwzHVVsJ2ovDODhNk1dDA/7NV0axhAF41awfJgieIPpQRWahGJatTPdtjG/R26ccf
	 Mg2mJ/T7Q9eHH6yojSJUWKDdy0Ia4JZYKeT1ozK/Q6lIdiDO9OIJhaLXZddfEpXRA1RPA
	 Q2wKsRzBQ+qJGYHumd1iSpDPdTlac0JRs397Hm1MP7WZOYagMekeJNVdAmWk4L/hd5Q7h
	 +Owtp3l534rd97wsGTGiNwqu0gyxkoqLF1fjtcRkOs2IkclSRvJaoucbGSg9L303ApZ7h
	 +1zTl58Cq0awbiP85KXFia6/JJKFJN1U//ZssVX/MeuhFQb1Ph28Mb1sUTBdvoLmKDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836411;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=k0EC2SiK+Z72wlx0yf2mDO0e/QVdolSPFypwG7xCZF4=;
	b=dkKc8GDGK2qGqVTspeQDldizE8GctIMFV3syqKZ6xfI1nncTpd56tCpU0dE9fICNnXkW
	 R3+CfBJv8rIB+nqV2TrL8YkYcFKe4RavBqDNrLHFmCq8u9HiRLtPvnUW9wmUPrIV5lgXr
	 fBGoBAK/LrfCUxYpmP98XQLYqqDVy6DeA2ItrOXJ7quOspxenXYPLi4vpY1Ha4P6vqWCX
	 WeP78AovV/j3ziHWWSKPrI73JI+bgCqpr5OgFfaa+sYyecy2bkkxvraLjh8x/mySIT287
	 O4ufKQhuWAY/QSNNlxJtS0BLgbm9fQ/77ifiNtrwjObUaELytEE/CDaRYs86o6QGZJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1akoFjh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94C8606A31D;
	Wed,  9 Dec 2026 17:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1akoFjh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EC431F0092B;
	Wed,  9 Dec 2026 17:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836411;
	bh=k0EC2SiK+Z72wlx0yf2mDO0e/QVdolSPFypwG7xCZF4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E1akoFjhZ3Wq0ikqUTq6My3pt2LD0emRiQBCgMOpZP2YDHu14bKerRwPxOp4idrD6
	 +OJ8muqwMdeGN/zK6E74BgDvGkQ7AbKKxEagC6Pn+nBGkvFbvC+W/8jv4OFX5rkS9N
	 DrY44KjXzvQkNkNYx2gncqdCpfaj60BIQCHh/ZBY26xttsICj18Bc8DgnjSpLpkpvQ
	 xrI5F1pyo5SpYRp86KlVL9MJsELOyYa0UYKoWaAClFxWJjra1dbbsjYByY0TfsnJtd
	 NxHX8IcPydpxpO+6hX1J4e/RnHS00uwlAYd1BoeAeYEdZZhpIiU1A/aB0i1HiksKop
	 OqBY2ema9tSUQ==
Date: Wed, 9 Dec 2026 17:13:27 +0000
From: Lee Jones <lee@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: pavel@kernel.org, griffin@kroah.com, linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] leds: an30259a: select REGMAP_I2C
Message-ID: <20261209171327.GV12361@kernel.org>
References: <20261130124923.75621-1-hppiscas@163.com>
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
In-Reply-To: <20261130124923.75621-1-hppiscas@163.com>

On Mon, 30 Nov 2026, Pengpeng Hou wrote:

> leds-an30259a.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but LEDS_AN30259A does not select
> REGMAP_I2C. The driver can therefore be enabled without the required
> register-transport implementation and fail to build.

Okay, that was a pain.

Next time, put all similar patches into a set.

And use the subject line expected for the subsystem.

I applied all of these for you today, but next time, I'll be refusing.

Thanks.

-- 
Lee Jones
