Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534383;
	b=3siIffhYuh4aLeJBL6d6RfZBDrLReyYUdgbssJNmZnWRAQ7ZpeaBQPqzMYFPNSF/ldAm
	 bLD/Ei+KNCh1ojFzZOfRr0CBRimwWl17aCXazeFk1HRLWZigRmUZrd662QnZT02TJ4jME
	 IsHb/1xImxvtvcEvsl0TWjbcUzno/JAWC77OTFVGUibKR1ykOH3iIc/MNXsggG+Bsm84r
	 KVILgwNiWWpA2XziqupO2pKPE7wcZ1ed4gszj6PcUPkDQK7GwE6/KueHgsnQe2O23NAxD
	 55Jeihx0Cc7cVlCgqedeN9Fdp/02sRj24dI03FDRs9G8ekPeuHawdesWijYyOtIRTrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534383;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AXaT/JN/vL5xc4K1On9v9udy4UmtnR7qctaE2evHT4c=;
	b=T/QSYyGIjLRzUrFxThyt/oXW7mxWdH6xL0b0pVYSpcN10hrijWej8VPOsksT+cYloNei
	 KB9gNBTMTE8fjbCHMSX7f6Bjv5lC/c0nNZk8DnN3+4uJF/cujMwkWtbzh2cLHR6Gl2fBF
	 TdPMPSjZ4QKBm0vR9yT4LZN+g2m/IwSduvmR5GzPJbLT2tvrY+8TPdPJxY2OvVhTzswdX
	 4N+8Y9Fv1KlHGAKr84quUATE9pdj1qoyDeZY3SDNyVNxWL9seLNVIZoWyJ95MutnqYGzS
	 sF2LT/b45j3JyXsquGWqMLMjfITCbokEDWylA0D5gt0PLAK9FH+yaqemQPsYi+aFO0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1gmySxK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E190D606A6B7;
	Tue, 29 Dec 2026 08:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1gmySxK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BDE41F000DC;
	Tue, 29 Dec 2026 08:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534382;
	bh=AXaT/JN/vL5xc4K1On9v9udy4UmtnR7qctaE2evHT4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o1gmySxKgQopF+ajboZ1oL13E+7/M8FovFqX3qJysUmRVFFQcnLJFA4EVcE+g2Goz
	 FYEKtXdbQK0nlSIA7GS2P9OfnHRXqs7+h6Ne0nPoAzpAd8hsxlg9+MgMO6sBG/T5Ps
	 yu8ET+r4ZpCngmka2e1aYfi4UV8y0x/kn3voGc2aytD5CWhhuiIct9nwG0FO1Skpy3
	 PTAl4DS5Cpum3yWuGH6nGfBP2ddg+b3YVMDu9yw4WSdHbwHPeRdfKvPSHSpk2UdtP2
	 sHQRtOv/z9v+/+y8SjwCSS4t0rid6oQe9Ok/eQJUtKQuFwQx2B7/GP5mQ6SJkxK37Y
	 T0hcaQQFIQkAg==
Date: Tue, 29 Dec 2026 09:52:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jacek Anaszewski <jacek.anaszewski@gmail.com>, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: leds: lp55xx: allow chan-name in a multi-led
Message-ID: <20261229-cooperative-competent-ibis-f03c09@quoll>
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

Where is any user of that? We do not add bindings where there are no
users. OpenWRT is Linux, so obviously you have in-tree DTS and drivers
for this first. Forks of Linux don't matter in that aspect (said way too
many times).

Best regards,
Krzysztof

