Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797952710;
	b=hZBt57rLcB9HDTPRbHrlNl+rlevhPZ2EPlbe9+oHqb8QurmxnSjSM/ZPlxpnXdmditON
	 74vh4YHz3YzwIwaA6e9S06N+uefA9OsoRftPiAiuhIvZZ4rxTcC1Rqfdye8QjMiEfSMN0
	 YL5e+EMqCFoo8n8WbB54Rq3tcZfm1eCEbG89bgod4eZeCQxEFPc5N8FHLDhL0gHsXbBSu
	 C/9tiwyzNMr6Zq79c6ZFC8jfEF2DbhoXjAcjnhmgs7JSQonnjeU4FaqUhHb9fLGlEpE8X
	 A8JEI7wta7Ep+c3a8xEYNcQV25kFbbiZwvTaYJ5+xohjAMuHxe76qZbM9hOohIsgGzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
	b=13EtOb6hlm8PzOzxBnTj52ykQz6StYLu/XNkaamduAWXrBkyTrug2I0o6YUgqml7zPvP
	 E27V7SdlHwZIC5HDxcPsc3+EIzFrV3mNdNREGqnfgn9rUya1cuFz3r8YurW0B3tFKI1xZ
	 248l6TLNl5o+3j1L71KlnyQ+3xV/DTn+SxoRq/xHjyNUU1pZSxuLqrjyn860Om9lPAzjI
	 ndM0bcwaOYjam9meuI7uXi97Y4L/1r9o5bsLHtc7xCHJtm9/sCEp2OyMXUwU63jgF42RT
	 OkXf/OL6G/Ig264hqOvH7srmhgEZNe946TGcpAyaZ/tevRvUxAvezgaCxBp5GpJmqRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="swuRI/gE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA5B606A33C
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA5B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=swuRI/gE
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598e30a5a8so139109266b.2
        for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 07:18:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797952708; cv=none;
        d=google.com; s=arc-20260327;
        b=GmqMwRnsNRw7xc4KFBvQQNso0xzB2/llO9XQp8NE6vQ7PgHikanpurTyBa9L1D53m0
         Gzdr7BODT1ROGula5s3kp7tHsULbFbnZsKPVwS2tg2rsnljnP3ZnBjtmP32oiAgwpdZ6
         O6UlOLSOvLiLCOz0Zi7F2B1CUzJmwRHDAJ2MBTEfwWHRw6PinufTN7T03H5gQIFgCXhI
         QOKJ65vqAcZUV7OUNUt8uU9dPE01WGCNqy1ch4F+Pp7spYuy4up41KbRWr6VmbsV5Pea
         cOd1dAfMfhBxT0koLo7G0kzWrTYCfBlNyIwUcShQUy3BjOJ9lxpPKCdakAGVDQBqU1Bz
         alpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
        fh=PC73ScoTiSaT7os+LQvtGkl2tgKoj6RiJxiwJ3UXa30=;
        b=lpeQ3iEn4+8fzh8nrgpHD1jloG7Tsvc7oldSvh7QMLDpjjMFZvFPVdC/llaOSCPU9q
         Vp6M56bXVZQAVQs5Vn/1OZxLqt/axMFQ5CBLz5pgaTi7w5IcAkGPx6RxfZUwOYJphGGq
         CdRzrvbMNtP78NE9QaFKR1dk+nvUA9KB4MjWPRldadaNPYUPZ5sgaoQXf6pmyLHg88Ib
         itEI9vyCOXcV8hc5lpM41fcK5pUJ7F2LDjXqXhlksAWaoTYp28ox9Yhg1y6cksUvgwhP
         CelMMjGxPvrw3OI7Ixh/clxvQJoiaZHjEmB+orzsnFevmwSCetWCseH49rgTd23l611g
         JgFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952708; x=1798557508; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
        b=swuRI/gE4/e+6wlcXqKwZZ3AMak50R6DP0qVr14YOcKIKrOfya4+rpc8YRg9vHU2Ec
         yiOdFFPh/cVyDzZywZr2Mq2ZGDOQ3XhZ4t6PZhZbIiaLwKQewj3vF8SxdHnw3DrlO9mH
         6vt3zUKlsdTo5mVPrtkzLN1edgEEoI2kaBDvxwIGeV+2hRNgTbvJQDuwplsUNYAk2gK2
         t0fvWXBb6L74FLOvQrV7p5HQVjNbPOlUIPxKDbp3nOuYS1PfEq10/1eqd+4sFMmN5uQc
         botmgewa8P/hXapJ4N1jqM7PwAqBGtgTEjnK2Y2KCku6880ZRVjx32BQTeKiYzRfd9DZ
         gQzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952708; x=1798557508;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
        b=Qj+iL5tQT+7bOfoStYthai9eIwS0AaajNJZRbi4MOQvhfVAUQON6EtP1zIV0GkfZl3
         JCGAylr99FTvX+gWpILc1+kBy/7JhdGd/3VdEI7iRlzLHZ85QbVqRextZTT+reznDgdo
         iJTT42Kf7nqJIv4TEcc2Se1E9PFFn4gB0aGpyeXQSx3OdJtGHQGC8orv0lZRQhs/2Njp
         dlbP7Gbn85n7/CaMuSnXTUeZLiftxKoC3KTaSystXBOQMHJL+bFVWjZpBjPLTuOmLVfj
         bz87o5IT1pRokKmwOpvaS//O7+rhmimWCvWh3bJS3GtIoqz3A2ksifYIQEpXAANIKCJW
         L00g==
X-Gm-Message-State: AB4q+uFPzihWqWrCUxIxS09TCuOLaftWA2imhIiDS9+Jhy4mJ1oZc46i
	n6V/TMeM+g6XByfL95JprnQXSxoCu6V84n87MSeXPFcHx0mJ1H2YfsbrgQg3NedwuVW8tOpUjpD
	7ydclWoRYmVJeV+Nkqz7G1+xBViVuQzM=
X-Gm-Gg: AZFdTZeQz9YpEimQ90ZXVJOFKpspeTDn5Z+zKzgHJyrXqXupjTcd0aWcg8rD+qv+msT
	pLnE5wqIGgkcrMDGUeVdgl6oQtmAwqghTpqfTuCgsJfuvuKqJUCrvuBv1lGP74F7vHfgnj2PUT0
	aI1CHFtb8EZR+LdaE5nLwBdaulkZQyPXgcaGCeYN8VhUqDMryCMITydcU2WnYMGnrcp5QGf0vKz
	tGb/4owC83hNH6GOQrePpDMxHvc/ph/2ZSKtf5I/6ZicBG/ds8jiGeBnYbHE5dgr3jotlIeOtRo
	RAhJpZy4yeDRmDYZJWx5Uzff7S6tIrLxqZa5he3PoJRgWBdD1fRm6uDw28wnHjVVQHH3YrNZ79Y
	otM7rYhN1XTJwXLzdVaQheWS1qYS5UJ9tRbNW5xOYKmFzQmTcgDznOG/kUxcEqp4E/lRNHWsKaM
	I1GylbTOg7t7eTP4owKA==
X-Received: by 2002:a17:906:c150:b0:c52:5d33:2dc2 with SMTP id
 a640c23a62f3a-c59ea5e33d9mr151512466b.5.1797952707579; Tue, 22 Dec 2026
 07:18:27 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
 <20261222132506.337248-2-jerrysteve1101@gmail.com> <sashiko-outbox-284400@kernel.org>
In-Reply-To: <sashiko-outbox-284400@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Tue, 22 Dec 2026 23:18:16 +0800
X-Gm-Features: Aa3M54pbKrbHr6diCRp5A8F6nhFa8W3cFTJftNtGrpKlE0YmHEe5-lSimg-qx8w
Message-ID: <CADOC9A_y54JCj7PyfHyxZ9Tzo8LwHoOBuN0JR51cbFB+D12WbA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: leds: issi,is31fl32xx: convert to DT schema
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sashiko,

> [Severity: Low]
> Should this schema declare the issi,22khz-pwm property for issi,is31fl3206?
>
> In drivers/leds/leds-is31fl32xx.c, is31fl3206_cdef sets
> output_frequency_setting_reg to 0x27 and is31fl32xx_parse_dt() reads
> issi,22khz-pwm when that register is defined.  With additionalProperties:
> false, dtbs_check rejects valid issi,is31fl3206 nodes using this property.
>
> Note that commit "dt-bindings: leds: issi,is31fl32xx: add support for
> is31fl3236a" later in this series adds issi,22khz-pwm but still forbids it
> for all compatibles other than issi,is31fl3236a.

This was already addressed in my v1 reply [1]: the IS31FL3206 does not
support `issi,22khz-pwm`.

[1] https://lore.kernel.org/linux-leds/20261219095622.112833-1-jerrysteve1101@gmail.com/T/#mfd1e525fb2d678e6b6663fcd605997f19bad210a

Regards,
Jun
