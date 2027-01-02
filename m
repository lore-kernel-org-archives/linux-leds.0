Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892405;
	b=UW3iA1TlKjUgV6yKW5mtoB9aORVwFOWf/WK3mBn7/bBsYtzDa16gN2YaN+i3J+DyHml9
	 6v8m5fykuaifqSkLsaP8747PqwMqSDw3RhIf8/SoXnLdrU42o3/N7z4+TXX/ZlUBzufo3
	 adg/g+/MVW6kYuFGqLV64VLIFMhlPgVKXojlswf/eBRGKsWBAG11LkZx2QTK4dPbojLIh
	 2yVF/u1Jeg7f5YfWwgS6HQolPKHdtxykvjpxc7sIVyOb2Xand7TqYN32FEs7yITdB9sqo
	 mLC6NfRs/At2yd1KT6kH0M8daMh3S/SLeWroxy4P3DQs3NjTpzAGyTYcfqVt/i98ANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JFIYJ6qv984jGRuCIZ/KMEjOgj4I+ZfnDUqMc99aFV0=;
	b=QZHRjNrN8GoDrcVCbV1CENCcsR5MU6/zOH060yxWGN8yfWtDPMbm/hwqej/OTIMF/Z5U
	 Gqc2yBRGoprzk+75XTHcM6Va8HQhXcUqbFToFA2wRnBIBCIv4moTfOgcyCoUv0DG0lR1i
	 8jzFjQm4c2dq+hTgL9Oy5G21CYGFjFom0/XS7yWGPKCBj1VIfQTp8NIv83wndIOqy3aV2
	 /jdaidr1ECeYG+o9EBFfL36IIqr3dE+zqBHpZkA2b9KHPlPfUHwGk3wwn9cb+z/8Bev8A
	 2URmwSI/1Q/EPZGlfo6wtq+PdeyBMGhzYwROsTNIFP9a3gf13c8Ou25Iq/9B29nW/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTeCF+zi;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEA5606A31F
	for <linux-leds@vger.kernel.org>; Sat,  2 Jan 2027 12:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTeCF+zi
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab8092b33so14036002eec.1
        for <linux-leds@vger.kernel.org>; Sat, 02 Jan 2027 04:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892404; x=1799497204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFIYJ6qv984jGRuCIZ/KMEjOgj4I+ZfnDUqMc99aFV0=;
        b=WTeCF+ziWwb8l2E14dIPjlAZxT+1ZhUIrJVaSrLacKfELq4lsbz59Q8oQAl3Tl6trT
         4pSRbh3YW5jHkHE3A2VXQb9Uit+Rrh3IBO3qIhhLtTxwSuN0VP+qT67TCUbuBqoVRTP3
         t4s86Qb5d68h33kErSvJyY5AEWd4hDl9nnrKYPxArPtq2QGzMIIKbqaY9B0S9OrlfriM
         LoqbsNxSLGY7fP9NkmjzhrIxeHHe1LtyTSgQYNZtcYxsgwpxWiq/1jItbXhS9PYLz4Z5
         16kDiJD6ydiFZU6g1R8wjhYYVJT2tHdtigczzFMtzA3YFYGuJJsfSGj5r+2RKJLEZQ+H
         Lidg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892404; x=1799497204;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFIYJ6qv984jGRuCIZ/KMEjOgj4I+ZfnDUqMc99aFV0=;
        b=zH3Te0WOaMVr8ShUsBJK+FfUoxqbxT+klc24VFIfd98/G4A9XhhHf4HX3dfDdJgqCb
         hQHfIYVkTRDhygIKmArr35iPjYl5425KT5d1W8EACPYQnq6+eBJlvjiE/Bx4aWEGevPS
         Dc5zKT7daFIGWCVtKD6sKt7054sk0WlwAbya4TP/3K3Hb+f7i3uxIHHR61jai45wozit
         6mcfCjv7fei9i+CaJ5vQibqIz99Z+6hh/T1qTKmEE7XVlyvmg579pVKRvjZRSpg0ieDY
         gv5KP4pTbzxvnPQsbQDqNIM7IwhRXcgCtNc04TWEmIWLO9/Meg7bld91lJ4D2pP9Tn7C
         mRAQ==
X-Forwarded-Encrypted: i=1; AL+hErEylz9hkC2xLSA1d5+ZyAwpEksEzzC/5BOiqldnk/AFF/Z45N+Kt+fvQUujPFp+kRiNjRACGBV9kzJo@vger.kernel.org
X-Gm-Message-State: AB4q+uG3SYDSqEw7UxeLQZyslDYr7zS74jYUeidCRRhr2oJ7PpsqarCW
	DEtUNTbj668tXznAlOPf80napwl0B0jW8xzwgzML9pnbdOSI6X9B4554
X-Gm-Gg: AZFdTZfszZtsSBHHLYN1cUhj77OOy02qCWAGO8bML+WQ90yDn/yNmZu/1cxeqpVd39c
	Eug5zzBPl/O+LfdJEZQ8FEXtASM2IzTAAsuY3AKO1Ugpic5h4d4opvHA6TOJTcloQ1+6nD80BJx
	ynzl828NqmZ0t5fLo2eZkD9+K6BrSySfskll7BUDZmcddBUzcNPaiaJja9vPsYxnRScoGjYOXN4
	BG8+g4BtDiNT6NI9bz83orJONciRGIrcOhtHet0Ncr5r5lngYu35Mi/j3WLzENiYlUJMU2fPpja
	P7bR5D3VolZzkCIuLTz4G1Hy3S34VlXoBs+NEgDfCmGyMp55z0PylRma6lfYPoYZ56KzEfmAz13
	9BRN1uguN+yKwOIPy2LQHxlQz2JY17KprgvyH4uo28FO/kop2yEU2C6NJ1Z/QDziIkKsNflB2t3
	DfJeJdUlI6vCFjDz6edJACXwCsu/Rd4PwQj+iRATNJgqHh2pprN/dWtJGlz7ZnUhgiVoZMcpsMX
	lZZ6QD3+idD0eIQpir4APGeZAT4x8dV50ciyz5V3l1bZJcCimihmVW5ckYB8T3PloQ+wk+dPaPO
	d0sXa2f5y0wh/aovi5XVoHqDzTHaGLJNQ5LuW4aQPG2SMb2s8a4iUr2zsdZEkMV8N284e8abaka
	abGMRN+OdakZgAnXL
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id 5a478bee46e88-38d0d545ebfmr41457198eec.29.1798892403646;
        Sat, 02 Jan 2027 04:20:03 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm77942406eec.6.2027.01.02.04.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:20:03 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Chuanhong Guo <gch981213@gmail.com>
Cc: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] leds: add driver for SPI driven WorldSemi WS2812B RGB LEDs
Date: Sat,  2 Jan 2027 17:49:57 +0530
Message-ID: <20270102121949.3089a87e3773d6f3@lapis-mainline>
In-Reply-To: <20221212045558.69602-1-gch981213@gmail.com>
References: <20221212045558.69602-1-gch981213@gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Chuanhong,

are you still working on this driver?

I need it for the LEDs of a PamirAI Lapis One (RK3576). I have reworked
your v4 along the review comments: the colour order comes from the
compatible, as you and Krzysztof agreed, the color-index property and the
remove function are gone, and a data bit is sent as four SPI bits, so that
the timing fits the current WS2812B datasheet.

If you don't plan a v5 yourself, I would like to post mine. Your vendor
prefix patch stays yours, and the driver keeps your copyright line. If you
would rather continue, I can send you my changes and test on my board.

Thanks,
Utsav
