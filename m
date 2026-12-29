Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534299;
	b=mFXNh/CSVVbLFz1MzoJA2jRPu3HUQeewJbcDRxa+L7cAmwtCk2v7AMcjfkfnI0Qcji3t
	 14blGxrvQouU6vKaq+O27iIBe20WiaL/Q6aA/gEhiSPCFE7Sle4nSzaW/Vj6pYtlgIg6j
	 9KDlLGQFIWPlbt3TcpsvA1EMEHhpNwd5WWYV4xvkKur6CT7pgDjsUCU7w8nuN5tdnEMe5
	 eRA3hUdKj2LdyuVP52jn4Bmf96QnMqF7i+WYJSFEHIwp6a4m6OffGoPrLHraj04y7GYSM
	 mNYfM2OH9E/S6oZaGc6V3mDaXCb2t3erLNoQrj/G3kiprBACOAvvu2SyuVKh7F/mLZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534299;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rAAlRU0eTkNYejkS9vZKNghkylVxzASkFaL2zbtLcP0=;
	b=1tKtL7Rjl4DEAyzGb+pIKR18NoY8l62QdyXIqTVJl25Vk7CSVFXylZWv6sHeffGokyHm
	 L50j556GwtHI5YCPA3lU+SKxZdxxefMLAn5nTMX4lteugAW/EG2WSUAxTViQCs3mKfQew
	 1Boh33ZkiH3XAuLu0xVVckxTObp/YX2ML4jM7Xqc7c0YHAL3hzOX0Rvs14ZCV+An0LgHT
	 5EvfJLhpKVPHL/BIbN6VJBM9b3fngS38jVframyO8IPlLniWUWDrkkZMk2Og8TKaD8LH+
	 vva3F95RvS68VGshbUxuE1emU0o3tPZ14i13iHC7J0MoUDJmriS2Nt1g+ZvOhDXkrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWaSHZaH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F77606A6B4;
	Tue, 29 Dec 2026 08:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWaSHZaH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C623F1F000DA;
	Tue, 29 Dec 2026 08:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534298;
	bh=rAAlRU0eTkNYejkS9vZKNghkylVxzASkFaL2zbtLcP0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aWaSHZaH+q3s6MQ8dsjPTqMRq8wxY+xqcBW4RoedgiZwCmF0poSDMxB5WFLd2dx7e
	 m6SrDTPgW9RWwsUh6+/wbKHH+W0/uZFEBkvnSxnhB8Kv6Ti53vTVl1s9c+Jo9SPhcs
	 5ESWzVXWABkAucryhmZFVrKP5wS9HKGnnP+kYwMnIUIx3IKUBwXcbo0Ab6zDjpjxHv
	 GZx0w2et8GP+xnMZyk/L05h4r5suSJyILgjjlEP1DiptaEaAkLAU26fQmSfIoWxMXV
	 axjfn01+qlNNra+lCgbQ5HeyUreldu6n+aEsvO5kZOQ2C9FdbkGoDlfs72ClGyoKg2
	 xw2JS9WwT8iwA==
Date: Tue, 29 Dec 2026 09:51:34 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jacek Anaszewski <jacek.anaszewski@gmail.com>, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: leds: lp55xx: allow chan-name in a multi-led
Message-ID: <20261229-accomplished-wine-clam-dc368c@quoll>
References: <183ee9a2e82c6dd35a7cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de>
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
In-Reply-To: <183ee9a2e82c6dd35a7cab3fdfa045e6d636b143.1798035621.git.julius@bairaktaris.de>

On Mon, Dec 28, 2026 at 03:35:16PM +0100, Julius Bairaktaris wrote:
> The driver reads chan-name from the channels of a multi-led too and names
> the multicolor LED after it. Without the property the LED is called
> <label>:channel<n>, with the name of the I2C device in place of a missing
> label. The binding knows chan-name only for a single LED, so dtbs_check
> rejects a board that names its multicolor LEDs.
> 
> Allow it in the channels of a multi-led.
> 
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> 
> Notes:
>     OpenWrt's device tree of the Zyxel NBG7815 names its nine multicolor LEDs
>     this way.
>     
>     I used Claude (Anthropic) to help write these patches.
> 
>  Documentation/devicetree/bindings/leds/leds-lp55xx.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml b/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
> index 67637efac3783..0a447badba635 100644
> --- a/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
> +++ b/Documentation/devicetree/bindings/leds/leds-lp55xx.yaml
> @@ -112,6 +112,10 @@ patternProperties:
>            reg:
>              maximum: 8
>  
> +          chan-name:

That's a generic name, so where is it documented (in which common
schema)?

Anyway, we do not want more names than we already have - label gives you
the name.

Best regards,
Krzysztof

