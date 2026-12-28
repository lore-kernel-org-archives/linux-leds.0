Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=rbr0RO/BINnEa1STXNh38z/gTcgD6bqwl1MAY0uxYuhDhk0Ig3UQE+d2xqBsd5oeB5Rm
	 59cWqRiGx3JkQ/41FflXl6nUUQMEJo0JNZoxMHQDRzTX+ccnTr9VPLcrmF+wS6xqblslc
	 M5cW1bRZ3ly96/X7EFwDMJ6PSX7htw4DqcrX2MXpCgZclli+eFm3h2HjfIEeyOON3vSfS
	 oiDWWzu9i8HDRS6IiJAcbNeZh63ktG3rzpGiAYXJrO1tz904SWzoU25rd+wYFwCFhP778
	 h9Y/ev92RnsegCdnp6Qrhq6vREDpMfWz/S1Uzlb8YzVuW3dbdriZGjEWYU0rtkoABQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=P5Ep6meKBhCylu8S1LU0klijyFhBJ03R8aYGl6HjoU38cWaJWm9EmcAp+ssUaQm7yrVq
	 2ZVEln091kzEg+o/gQAs2CE7nhpDQ3jg3FYkFTu/0YxDR/L5cfl+eifVaLSqecr2L0hRX
	 klos2RKeqJZCsaeLhT8HMsVI7PmPWnFbSJhGAM1a/502jofNmNSZW6mI8OUP+frzxNIJ0
	 Ax8oE8ouJQ5fLUlOblqr3xdie8QDWXpNsALEwSSgASmj1sZuP20OTnoG1RiTNyZwct/Tx
	 KCB0CfqD50B6HL1nsKViJqacMawwPGJjl5vTee+yDBREi+ACyODrW4RvhqwS9PHPT/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD402606A684
	for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD402606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-682562fe257so1004517d50.0
        for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=Ts7QqPHiUPUDorEczRDXYaRZHXTb1SkeiGQNhjL2Wr/D3TnJ5ZR8mV6vHiqqEMU3oU
         5+fBehBWzaYMnYp88pAwvD/2U+t9pzrUZyafvQbUums9+FqaB23cq972+rYly888w57Z
         74N9kSz4DjXpFFUFUvMoLHcFPP/QdscAp7JXYpaOOs6CG7SKjgrfOhFb0XfgX3/uxRrX
         xeqB1e8TxvFl7v1k+TBmvDNJjv9nyOv3AyL6tB25z2K/NjxXQ8nJGesLBQ+kCHp6IXa0
         hkmWhzkfQp26OwnLh+UnYk65ho9u4UCTHnNgOKV+JaitvUQh8Ps/UX2bvRH9kSW1EX/U
         KEew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=pIu4zaZ7FHTRH7xWAOMHJQ5xqc7Dolx0XETek9LsltU=;
        b=KdksV/JojXgm2Cr+gCBu1QZTlgDmM6Sv106OWuV7GeMH2bP3Yp4+eG2bci9R/wnx4y
         HeGC+M+ViSEm9jvbQIT/LGFNr7mezmFkmLyKdCS14Cq6yfjDtFPhW/4IcSexy+ziJdbN
         EE++EYTc7h2Ho0khddWzRpAPRd+Tced0xOQxSJVBef0BhN935WHZMnec+acvJGlpgGeq
         ZHvWHVcKfITqut0v/KQxSSdH/V+h4pX0NnsQ85fjMv/0QMJ/jwd0lBUtTCCtHGG9923c
         BwVdpi2opL/OOR5Staujvnu7Gr1FOVohGzIm94Dr+wU3mdafp8/NC6UZym6+/uHOX2yk
         ZPew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=He/Xng5sXWdpGUAWD0wJLtccbszWVobfn0Ac1p6bIqBoDSl/DpQYfOGkPwaMGBjU5k
         hSupoM4DIQxQNcFmwUvQS3ByGoYK4LU0YnV9Uftha3/zdyVZv+9pFCPYeOR355c7hod1
         QJ0PJv/KetqvLGt0XxOBQ4P0TyqMDfQz8MBgPfMfUBmAFgsMu5NCJ8wNxpyWscA+g9EX
         twJPtJuaH2dLnGp6PZ6hg1WW/3uK4zpe+EiQE/T8THks1MPlNtJ9uVMa2M3BWimwKTfi
         KYwEpjq27OEWiv5d6MWUwaG5as2/d3Pj/HXkoXvJzwebFF5hwJMJvCtqRb8PzaejS+SK
         FCtg==
X-Forwarded-Encrypted: i=1; AL+hErFZn7OWRh6zs59ThkStTgh3zc6cn3BZ2FKxnouyFttmxEbq0HeqU2h6EV46spsQBNNl+qr09SAyjCwT@vger.kernel.org
X-Gm-Message-State: AB4q+uEW+wZ+qA+w0QSBDVc6KSDUXDLEu8uRJ1z4BcxeCUniWGmyABZs
	ZQUsVcD0bJMcg9KHbsp01Ded37HvvjT0C3kQwQoP/WiduXJzoKa4yxPdUccb3HUgZz5OI4silDb
	XNzaDTCzGivg6DUWgMj/Am+6cfu4B5S8=
X-Gm-Gg: AZFdTZcw0XyIUkoh8XTwbjJKLP8FBR/OgojIuUhmdsr8loF6QupF3kOpBes8+DT0EBd
	8S0x6Ymq2a1oPvrXQDULdBIoA+AfsZ1t6e4hPLRVwsSFNtwfSKPY7hjuB9sQnAV8VRFPuOoDEEo
	Uql5GifR8oTlw97nU/xUR1gF03+E7aZzOPXtYE4PxXCeY6D/yGQxnCcllXQvPFdIPVgHYK0rdyo
	3oumGLL3+ffP7sPkhzUu1u1+Eq950AhPdRN0xuhBSm3PQx+MjYWxoFbVfhcnBqvjtKipWdKdHBe
	GpOkoc2kDb+4iQw2duZRjOxWA5ur6VyDDUculP6zPLISh/67RoQNrrmq4uwRFkOPOB+hF6Gxq3x
	jWXB8jGr5hnmVP0T3gMm/4JPJpZJ5fnzCQi9jVXYuxdqV6n3lacwIBYY3PAm36VYaIuR1dZs8Yw
	m5K0diI3YeORUwA0DcybPOT9rhO1D2r73XHNOvmgsl+XoR/rv2RzWK9uByUR2cxH4GDtn/qTn2B
	1fXi1gGPfaSc2RQmAuKl5kh90210PieNCSOUO+mYO0TWwK+lZ8Qh1aaihGe7z7ZdssV4Tq03Jj5
	UGLHrQXX+b55PwblAEWaxqThkD9Sxq3PId8LKX0=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
