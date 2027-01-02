Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897284;
	b=RPMS18lIIzOCrlAXde+DsiOkN0Ubc4ec07P6jYn27OjWQd1GLfYj8Ar8DZfyj7hy9Vrx
	 Eer37804qKOSN40l/WJrpnr2cYyOywR3vsFs0fJcDTNYjfcy2UPAk7IRKroA7Zosr9kIz
	 XrW1ZWT6ip0MgSWUfgD/C1wa2L8y8rEph6P3MTrB8u16k04ws/n2s99v6DLpOlyCaJTBA
	 8JUVBKdamkBJ6YLpFFKBw3OQ7WDpX7SNCeWJFgsl4bhcHYs4WaUy+Sn8xKnyCE/oEEtdJ
	 m1HkB2oUag2PMxlftzE1f+vpsAwM1aWl/r42UUyuc7++yH9V2sgpYoNoWFYi4pvKb8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mo3JPBQ7zOrbZHQhG8adi/nCHExz1oIcs1OC/nuPbXI=;
	b=tZGCUSVmJuYv6wXFAoGdtaG28mr6Nm+/AXpCoMJg9nNHH7uwLVIZlaxWMWACkiJELnWy
	 GMLAYwGsOmo2vVd89JW0bJcQ+RzwSgYJKVWou8JAuchm8BR19rBbuksrXcvqfwOthnXFy
	 vWXo9pAGKXGKdZF74cdiW33z8gVHClhagAomxWdWALcqyYS+bN+E8CYTJeX4hlj+Ep8wq
	 84rjnerVTC4UReGAsOz+o6zc+RPSUuJCVKx1SSWlGN3Xr7we2pX5z6xV4gjl5IOkr0RxT
	 ioT28muVb2Kp4EAYLFc/QcOmgIU1WsAe8vvG/j6Sh3dI7ewJU0yUudDmg72kiyXcQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWHe6VHX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF244606A31F;
	Sat,  2 Jan 2027 13:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWHe6VHX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957101F000CA;
	Sat,  2 Jan 2027 13:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798897284;
	bh=mo3JPBQ7zOrbZHQhG8adi/nCHExz1oIcs1OC/nuPbXI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PWHe6VHXuFGvFvJoUgjnA2w2EvKm12qKRcfT1uLQF78XlW5UJfBUaEwxvuUaRA+R5
	 YgjaYCXUBDKbSmQ3fkdTRGCWWMfobzisXD2YwyPq3mi13u+UEv8tpToI9CJGWmFih9
	 ttZU2pVHFPz+LooqvI8BBcPads6eVFeJtYLwRUiEQX+4xvAEBGQSiX2RmG/2aNuL4h
	 s7W/gIC/MPWylegx4gA6VVCh8FpE2xjY3VdFWwnbhzyMXEGoe4QLiEBsNPaJqBpOVQ
	 UT5k7pZUK0jF7a9e7/QH925JvxhlWsGUM5WFicBv85GJm0E8SH/vf032vd3Fm1Q/2Q
	 6JVHvoMj+k5qQ==
Message-ID: <sashiko-outbox-295479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] leds: rgb: qcom-lpg: Keep glitch removal enabled on
 active channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jizhou Tong" <fqwqf@fqwqf.xyz>
Cc: linux-leds@vger.kernel.org, linux-pwm@vger.kernel.org, linux-arm-msm@vger.kernel.org, lee@kernel.org
In-Reply-To: <010601a2d6997c6a-4dd761a4-cc9e-4b52-a247-a9ac5e2f1d39-000000@ap-northeast-1.amazonses.com>
References: <010601a2d6997c6a-4dd761a4-cc9e-4b52-a247-a9ac5e2f1d39-000000@ap-northeast-1.amazonses.com>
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
Date: Sat, 02 Jan 2027 13:41:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: rgb: qcom-lpg: Stale PWM Limitations comment above
  lpg_pwm_apply()
--

commit e03f7f9aa998cfa6bb8a4a5078ab90c710619f7c
Author: Jizhou Tong <fqwqf@fqwqf.xyz>

leds: rgb: qcom-lpg: Keep glitch removal enabled on active channels

This commit changes lpg_apply() to only call lpg_enable_glitch() when
chan->enabled is false, keeping glitch removal enabled while a channel
is active so updates take effect at period boundaries.

Link: https://lore.kernel.org/all/6ba496d8-d255-4f02-92d3-16f13f6dcd6b@oss.=
qualcomm.com/

> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qco=
m-lpg.c
> index 98e39e03b9a15..10c3b86aea86f 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c
> @@ -796,7 +796,10 @@ static void lpg_apply(struct lpg_channel *chan)
>  		lpg_sdam_apply_lut_control(chan);
>  	else
>  		lpg_apply_lut_control(chan);
> -	lpg_enable_glitch(chan);
> +
> +	/* Keep updates aligned to period boundaries while the output is on. */
> +	if (!chan->enabled)
> +		lpg_enable_glitch(chan);
>  }

[Severity: Low]
Should the Limitations comment above lpg_pwm_apply() be updated to match?
It still states that changed parameters take effect immediately, which no
longer holds for active PWM channels now that lpg_apply() keeps glitch
removal enabled until the channel is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010601a2d6997c6a-4d=
d761a4-cc9e-4b52-a247-a9ac5e2f1d39-000000@ap-northeast-1.amazonses.com?part=
=3D1
