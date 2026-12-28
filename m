Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=jfFfSOxye1opfjjjGPQT7J9W7/zfQqY7ydNeX++9/6NFm95nLsuYSHcZBl9O+UliTN8R
	 Ccj2T6k+FQRvyjTqg9qxcK+Jrz7GS630I7UjiPfI1afp51OfhjYeFW/2Dy1Xz38hG+7oi
	 /rYerV8JMPy0oB3p4WGxN0A2x+AE5PjhW1aGWsrxseOmmKyFWLZtSTkN9HpwQeHTmfzY4
	 dAgjVCLpcjKVIcIYpjAS3FdFjhXuB779shdz55VzKw3NcUvJZJInPhcTCQ0dCROYjeHaK
	 hwSSqNytrLfMN4p8v1oMf7AV8/U5SiEVIhZk7mKMzcrbxBbRqj9P/o2z34sl06JI4dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=zSt47fg0RkYc9SCARe7h6Xy5K8i9cMmdWrxzxURUjFq9kPJdubwN41yuGEDnpB5D4KrC
	 pR6EIZvtnrgW48GrmYyWNKIzd0R6vr80rneTuvJCPUjkeS8C17H3r6EmC7/nTAj7M8IkZ
	 6TSKF0qrBRuMrQRQy+YX0CCVfT65qT2mSO5hyadRqSLTDMFObZggdpeiypjSMVRJfInFR
	 EWdQ5YGSiRzHALN6Q/3cSbGVp84E7rbxhnMw1vFmo9N2GHEaipgUmLEeQqmU3Du9msh5K
	 FZWZrcVuYziFPksFW4l+P+vO8qRKsu7KqWWG37SD2n7fYyfFr1FAhTTUwkZJn4t9c2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91FD606A68E
	for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D91FD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681fc996204so4163281d50.0
        for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=he5rpDringQIiBtI0oc7eWYBgV40/yth+VuFMdUr0RnA3END0bqLwqodE+c+BeIiSQ
         2MjH4fwMiPNWta/ISorQI1FEkA3IYbSTPB8I9ko22Js9NJDXyaPaD6js+D148HfUoE11
         V0l+3Ba2mdtMPW+jnKc82F/ESei5m9QiCCOdrQWJxvHRLrns9kHdt31lvXWqWEC6uXkE
         ZLxA6pR2hz/LRIuinB6q8FdxkS4UjlycLPH6WfxxlX58gQUJ/VbY2sNudMwgF1lgLCAE
         WpMOfoSwS9ICTp9tDYcXwY7xA06v4vvV9ykbeRjrgvfWkBRaZSFKh+MmE/S65zI/sF9B
         2AUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=KpVuCxAwzmAuxi/uq3hzB123bsnMGCBihlaODRcPFPg=;
        b=hCY2t2z56CZPhrgyhDqNmBSmoBG71MowKk2eHLsduZk3iy7jDEm4NT+5HYUxcUd8Xo
         U3r49di2Iif4BzNSt7hPY+GmhI7HMsFoeIAR8EbG6U8Sa7G7TSo4DThOSwGcjWJ6LgAr
         0/9wKH7TtsZch32RziTBb5ovd4E3XbBYVSHvn6lnxyzy76d/RGyE1iHxQu20sDU78HHT
         YC35xK/AjeBpbQwcdY7uzmZYJLnZ2PvLVCsqim2ZqSmksSOruIZK//Pbw1LdyMb8NWBv
         yidKUQoaMuk30P6SxDjl5/ZA8vdyRCgDa/XMmgiYVzt9bWhttJS/Bmk2o2q4QZxCIAWD
         Qj5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=p4JuqVtUmyff2Gd3Zm2FjJLWgxIIgZHddlyaQhYE8DnrqO2oxl0rhUQI0BGKWmHItb
         7LZsbAtO+xugwzvq1h0rvxFqTAwdwYPtaOet0DTaMpZA+iwlTkEa3ileb8Ay0XhBDfJt
         TirIBcKAzRj3maU0Y3jWJr1laTWY5e7NeCKmfhR3Gb5FdY9ZwD4ZCjOpYOh9L2ULDwSU
         +IAGS8mMPQFDFZXRmFLvmrV21zzWho4AdvgxA0JFsIgNMGA0w/KC07z2Sb1FZ8aTiKxk
         Kp6CnN258zKz8EaTCHNPzdSuqkj1uIZUuTSBGnl1Mwh/M8JanB1//g04+YGIQ02ZXc3z
         aQ2Q==
X-Forwarded-Encrypted: i=1; AL+hErFt0Yl1dxQgYWJm2235CrDGuD2b4ZCiVXcbpZ2yAFXu3HwxTStKyeNo1vpdZJUWHzSc+h7hwJGKa2Xe@vger.kernel.org
X-Gm-Message-State: AB4q+uEy58nEklVoEwSyU3zg+4P3A2+Ypz7aQT7opBoo3VuahXRMddoe
	7AIKG0BRURE16BPvQfaHZTz+i5KV9em1uipZpDclLCcWf2EW3CzzIA1asDb1kJvawv2uvg4uLRQ
	TC+OyZ8Adu1XW0wR7NxoJ0UpEDV6mDyM=
X-Gm-Gg: AZFdTZdShwMOjqLQ7Afq4m22olmnTEPlJ6eoPaEezt9b02YMPdrbsdTCnRpYjsKTBh+
	2e4ModaiCoWQempv3LmvbLIRgwJ2uv43Wo1INq8KBzfLakWQK18kRnpxfmIY3WEJcrdG9lDfM6u
	04qC5J/VS4W43H1J3FAwJZ0gm0u37MS4KFR7bPVdibNvVlZLCU5qUXemhrSaFP6knECPLkfBTp9
	7t+frIS3/qBCr1m0TWjRLJ+ao1qufcfqsuTAEU7PtufRZHbMOgzhBkgIzKyVakYvu8JEDj02r5k
	wm6vZzgCZSNEsCJME2tcRIgvx8pLXSizffqMqOdIVDoSbvKQglAcOX4WQ75BBR/I+NLOVXZHr1T
	bLnUKeD+SIXttWCozTklgh0c0pgxp42n1lXIjSt0n2kAszQM4VM89DqilkgNyifVYu9FdA08oPT
	s+I2kXz0uPURz2lMEYHn06OLAbPXtywzuUP7IIOaU6K03dcWpute2BDwGA6XIbT8YEbNFcD6TYa
	N1UYmcBkcFILGUYVkZWLzMEVBzezMBIY73t9mXr78Lap10CejgnjudhXn3a7dqp+cPlK1/YIsCW
	cRkLWIGor5aMxcuiKA==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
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
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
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

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
