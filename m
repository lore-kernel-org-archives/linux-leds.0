Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421319;
	b=0uXDM6XmL0nGu3ZmT1d6XOKHsKmyZ3SNSwIIXlAjkbOomvOzxc1LPe9gvfPahJUhWn5F
	 KaPsUq8yF39J4oGvnSsWBBxK6lh22h35iFB0hoKW2+eaV6+bSz0Cd78FvMdQPegNm6Ao3
	 t1A2G1PuQdwj/CuZH86eyJs3ALZOBhoUIk7ICP5O8e5lMjQn2sVSAyGE/BH1iKxcOO4hI
	 /3kPsVq1oOj3guADOvg6cs/C2W/t3rtW6RmnaLGz9IbWiKYzNg8vNSp/m7q7w2N8Ok2ES
	 OCBnZFIXnRsUvZjvQcWutDI+M1Um7bGS2pRVDywohAnEeYlIv1tBsnSP22bw8RRlJJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421319;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MXf9ox/cVlHOOtRSd6d3iTx2mB6hjLyl5UneD2bqwoY=;
	b=YLMmMW0pLzPQkff3WvmEl09Jf41d0LmL7qE55jtOPTWPnld+a+JJ2PDlre1a2NzNdeCU
	 zx1tdVdi+rsLY6KH+atlrOk7m9+0qaEyVwXG28zXUx/ZfCJQzcpH1a5aKCwvPljjqUIM9
	 kLwHGzeBgKf8Ypdt7NA3Or9xZaYIJFF273BkppmV9Mv32y7msHb1ErXSAV0jyzqNXcZVY
	 f9l/D0BimuV+6ftd1w3FmOxa9fiOUZx2L5v0ACL6ZZ640g/BUGhbq+EcoAa7VwX18Abhb
	 ubBDH0vR6+gARVRkR7FEkzUFPe1T6xvMZt7kD6fZaKEjAyHtKcKs+UEWTib6UICv9ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TF+/uWLf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC619606A320;
	Wed, 16 Dec 2026 11:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TF+/uWLf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53C1E1F01565;
	Wed, 16 Dec 2026 11:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421318;
	bh=MXf9ox/cVlHOOtRSd6d3iTx2mB6hjLyl5UneD2bqwoY=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=TF+/uWLf/3nzYsNBOroY1kfJUuK6uVO2gc6WFmC3AE93k/3kqqmRtpj7oOwk9qTGB
	 YijAQ0I8KHFpZyTOry7dRFxEHGFZY7G83MYAzXTkCT4nqL0FDZhAEnlUjWnQAM6Ip8
	 OBxinVTuHzqk89BJye1Mq3S0MdraIVL5q2DYxnOtbx7VcbebEXmUMkIzQFjsWdURg0
	 vXYrCPXyVW//xguH6zpzry5WHkKGUGD1ZM0Bm66T4sylylsl7yU6lK59tRslVlCIqF
	 nI9OWghozg6d25Fa6A5/C0NR49kVbtDlcBxBYGPEXGrnFoFeDRFJoOvUhYYHYq64AY
	 76prKD+YIc3ww==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
In-Reply-To: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
Subject: Re: (subset) [PATCH] dt-bindings: leds: sun50i-a100: Add Allwinner
 A733 compatible
Message-Id: <179742131468.48655.3111193188580297445.b4-ty@b4>
Date: Wed, 16 Dec 2026 11:41:54 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Wed, 02 Dec 2026 22:04:26 +0700, Nguyen Minh Tien wrote:
> The A733 LED controller shares the A523 register interface and can use
> the existing A100 driver. Add its compatible with the A100 fallback.

Applied, thanks!

[1/1] dt-bindings: leds: sun50i-a100: Add Allwinner A733 compatible
      https://git.kernel.org/lee/leds/c/9ca627e352fc

--
Lee Jones [李琼斯]

