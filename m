Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478863;
	b=0DjdWc5yEXUS9Phsqk007698SlrKAw+VLRlqgbstnaUDa0ZVvs5bty6a72SqfxxVvwSQ
	 LPf5miiW4fCmkVIL3C76cCxGBt5AyYhplP3V6I3st82Ji0MZqYLeB/atKmSuya4d53V+z
	 NonEyaPQ/ITUZNOIC5IXweRXqMDiPcJ4bVi0cin2EH14pvS2VNrMPpyjOj/QD0/vVOXHn
	 8mIoaMdxUjNxrDpt69z+1pQiefLAwpextfSNMWg2NQW5hxLhagc3PimKcd6KmNdrchx+b
	 tbWmqcWXO0ZanTJBQf/GdOpwrvZBjHEEzwyG8WfjFyoO+nG/FGAteUIYIA99uoyWJIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
	b=AaM0iI7ZrJ1vZiGxHAUThp9/VsB23pkiCM2UHd9LyVi9nI5y29kNgiPqDhY3qBpbL6gs
	 IYyMPkwFd/5+qBApFrL9OV/tJdVQm1xpDJbDnDy6rSadgaQrKoNsJKUQj2QWiV7Yw53Gw
	 mvt/k8XZCYd23Ubnpzqcn8qdPLYLc/VoGcpiPchPVErNmuq9sgA0lwLf0pV7KAl9DOwgN
	 H3mMF5IYjKdp6sgTF8dpUDzig7W4QL7fvvF3Lsq8W4z/tls6s0U2nCBnkLOFafJby6uMh
	 h+pcjKVvx2VpZL+RWBLaSfrOC78sWN6ZgarVyvzZHsw7oYk0IDItXtTg9959cCtYQCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOUyPorm;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3804606A335
	for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 17:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3804606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOUyPorm
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef23c94113so3492238f8f.1
        for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 09:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478861; x=1799083661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
        b=DOUyPormnkKWt9qWXzltfXY6sBgvX6q+AINFaejKROlcVOe7JtzvQjDixTVkWMNuT8
         D1XPJIT+wqZRsbZN9+67Us9s7/SrL2mAj3zSaXq/HjWn2iSW+3HrDidw1KGtMnBf3Lfv
         moi783XAy/xLWxbYw1+dbCpK5PCuE/htA4TDWR+K0Po/4e7RuudwOvsrSuvD5IMk80hd
         BmQDsEN4WQR17kzRFFy2M4drhceC5qTCj1hhfJBFZw887Zzo076wEI8dtuWVpfaGXr5e
         5N/zS2AQhR3nAjrJRzOuwM/91mUWpRpzU0p1pK0+bJN4fBD7cUKyQNlUolspb0kfHgeb
         IdWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478861; x=1799083661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
        b=dddw40Z1wkt4JVen8exwQxZsV9DvNBfftfVEFxB63Bvl/JOa7h3PXA7bS+/fKURzfC
         0YbiXLAnOwwlmEQpUjy1r1AWzPxQ0b0ggcIGGztx52c/L0JZisaXj6b57p5OcKzP94za
         1AZghGaphhFsiTMUPkaf0M5HG9lRzTaAdtkr34KMu01jk3UJkpOW9akxg71jAnxWAQXZ
         2kN5n1eZ86haxMFE3QLd5WnkUIgtUdCeGGqrbxu1pi8oM6pN9Gg21+ofST4IKMj6g1J4
         OW/b0aKJ4sr7yLMbjwIqJYCVaDTQUhHbbEovsjG4vCWot7+0FIQ48MVT5UBFrcywZcqE
         i6tg==
X-Forwarded-Encrypted: i=1; AL+hErFaynt54Rx+g+Z8pWooXx81kppLtbutLSFTk/hbleWwLqppQ69h7d9422hNRrMXadtsG0H4QUwQnN6m@vger.kernel.org
X-Gm-Message-State: AB4q+uEWgicww+LW3N/SMWZs5VS85M+BvjHMYxBd74q15yAH6Gc54Lbl
	72sxkMa613vKkjI4mFZSGOOHpWTm00lrV8ww1GZq7Rt9jLLyLVOTC0wb
X-Gm-Gg: AZFdTZc8V8HubkqGgfnkBjSdsd02wMs0JzafAA/8/rYthu49cygWpockrdDGBAesRPt
	8KGDnisG2XALhVIj4G4ML/+5dE4iUP3nO9+zpP2dzCw69F2jv1sA0dusi6ZtmhvX/mmI4Y4eTiw
	bQgsW2q5RRl8TR4Mfpal7NtDAYXBu/RN6EfSa8Cd0QiNCHyGBHI0FTDnaX/IFhyubGJDu/u9k6a
	Zz2XyV1qjYW5twh1VDstRP8v4D8HMBVzyllxDAquzlKkguveWf4TkFv0+g9KCndJvx4yhkSzEMr
	GfY1Jy9rN5MRpw+Kl0E45Sjnl8gN7yhX7LAXN8XcW0S2eWKVqt0bLspfuv4PsR9Gpdy/2MLAhuB
	2HxGTGs68JOx9HkWmOf88tcnJlhKhib5yEoCxLLQY467JGx++ISb+OftipqugUcLbOELlV25hAe
	xZHjp9hef0Xs8F+dkpSCbKauAFj+bZ3FejbeCv7N06Lz8L6LM0ovdNS58U/G0gj9d/UD1CYRXaH
	ghBHL+uHLWpiBzY+k8XNNOTvfRhHpLaLjOU/Jaa3ZxtgBrt2BnpcN2ZTdS956pAgAIf/LPEpriy
	HNogG9I0OEsV+TCcQFBViGC0MviwEkxgg379VcL7ig+zAOT4pFqnTwl+WvIlyu64CqGNoU6x29J
	a52q7JMPrIVfTwilkGOZZlXUombGEQXzWIUk9403FB6UbqDR12sTPmzMpAfVTaKT5RyXIvswElU
	S0hbLeV2sx3h1x3TeyFgkRr/l8
X-Received: by 2002:a05:6000:4702:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eff7a218d2mr33838618f8f.9.1798478860669;
        Mon, 28 Dec 2026 09:27:40 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm39496686f8f.51.2026.12.28.09.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:27:40 -0800 (PST)
From: luka177 <lukapanio@gmail.com>
To: andreas@kemnade.info
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Date: Mon, 28 Dec 2026 18:27:35 +0100
Message-ID: <20261228172735.55206-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207194548.065fdfaf@kemnade.info>
References: <20261205131601.37d78f97@kemnade.info> <20261207194548.065fdfaf@kemnade.info>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 7 Dec 2026 19:45:48 +0100, Andreas Kemnade wrote:
> So the initial state problem is already part of the existing driver.
> I have sent a fix.
> PM extensions can wait for later.
>
> So this all is a
> Tested-by: Andreas Kemnade <andreas@kemnade.info>

Thanks a lot for testing on the Kobo, and for the fix.

Your fix is based on top of this series, so unless you or Lee prefer
otherwise I will carry it in v3, with your
authorship ofc. Then I can also read back the enable state at probe
in the same place, which sashiko pointed out is needed once HWEN is no
longer toggled low during probe.

Agreed on turning HWEN and the supply off while the backlight is off;
I will leave that for a follow-up once this is in.


Thanks,
Luka
