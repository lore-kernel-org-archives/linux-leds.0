Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851919;
	b=szrPACfXJ9+1PMCVZE9/ERPBN7azkRv8hPaAE92hVF1TN+Fjc4Fx2pD618FcRaRju0cP
	 c7VHsZufQCV7M58PPtqCKqcYRfCPddbc8oTfhgN3yNHwF4KCp3yfv9YP/liHMjn7o9ZUp
	 xp3ujeTBAulsZ8zz0YuruErZp5CW7TKW4VVbh4cJlFhB3RCALq3HUTrdpKz84q2RGbZqI
	 l7znlkKK770Jiu7yrBkOEH7rkqkN9fzgWv+eciQ0opB0I7o0zAiJ/3Q6IxdsULcqYtM74
	 Q/8bLLnt6y4SxFDz2RDMIqmU0CvRbdPEuH6dOWIqyOjY+3gyUdIjqah4n+YS33p/HCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851919;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5yQGKIu4iOouIqCNrxWt0yolP5N8pl8kdOyjLbX6X5s=;
	b=BLcT75EOGG2++uHCfVnKIy42xsX+Ua87OC96bL5/GahC+bdZ5a+rcMJ2nnMA4TQpXUfV
	 lGRc3imCZNH932+kjKahLIkSixQvoW1irWljD+4RcHrHTQKrfX5P34D72rUe8ov/tFEdP
	 WYf1oKwLmixfBO2Hm5hosvLQgkjIBPaAFEZxsWhTv6dQbw/su/YLvz6XwnpVOwY+nYV24
	 3GcuXGJuAKkIUj8UOTvDkxVWLaxQ3cCG0YB5fJUBXfSD/7I33Cz2YDCMLQrWFl0l+t0Jq
	 lkp/NR5rJKTP0/P5oGgMHgazcfxqSQVMRhrbqA7/JeUdlv2WTF5QL/FIm7YwgvDfBKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5oede95;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D12606A683;
	Mon, 21 Dec 2026 11:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5oede95
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1165D1F00AE9;
	Mon, 21 Dec 2026 11:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851919;
	bh=5yQGKIu4iOouIqCNrxWt0yolP5N8pl8kdOyjLbX6X5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U5oede95DXCOpUL0Fop7KXyMmIAwytFxkEpTr8kQXGx0si+neHkyxsptLiwOAD3s+
	 8WDEP9/h1qkwQVbxJiPvaxXlFSDZdDOsB0L/80xWlVTMKiuv1n7OhwNM/Y94s59dZ4
	 z5DHzoTHNwVKVmUD6MrDQEM8YrHSsO0Pbow3oy5ob/+nT2cUfk6TMYg7kakOc4MOyZ
	 vAb9i7JcZQwvktgM3Kw1u5TLTSHOrD9R/XiMuBpt9b4FbKqM8n/iOIrEGlXUfpkpvJ
	 H5TRkXtRbjX8xo2AP0cK6Kvz+ZYKOjvFjlwKMINR64PGDg2AdceyPaqQpcFrOWi/wO
	 WKoSBA0NVaZTg==
Date: Mon, 21 Dec 2026 12:18:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: leds: Add Awinic AW36515
Message-ID: <20261221-cryptic-loutish-basilisk-6c3f5b@quoll>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
 <20261213-aries-camera-v1-1-88d84cb310dc@yahoo.com>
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
In-Reply-To: <20261213-aries-camera-v1-1-88d84cb310dc@yahoo.com>

On Sun, Dec 13, 2026 at 02:04:59PM +0530, Venkat Yadlapati wrote:
> The AW36515 is a dual flash and torch LED controller, controlled over
> I2C, with an enable GPIO.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../devicetree/bindings/leds/awinic,aw36515.yaml   | 72 ++++++++++++++++++++++
>  1 file changed, 72 insertions(+)

Please follow writing schema doc or any other recent commit.

Missing example, dropping everything from DT patchwork.

Best regards,
Krzysztof

