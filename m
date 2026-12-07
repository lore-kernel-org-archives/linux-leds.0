Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616409;
	b=o7I4i7bUDmpNhjtMVeojh2i+YhGS8kHHWXvHlGRx3/nFjl17ytLVipFHOLkKUYIfJ37n
	 iWQpGJkqxvmyXIDt7zrWKCkLq9+UcIa3542vercOXjI+He8qagJ/9yhL8K4kaX7x4TMIs
	 DJoNpTwCGj7ap2m4i6huD/NmnfAlZ7NTulsCDawrcyhILPJJqIBjM8imqzWeF2On1KGsN
	 VfqeDtei6QAc2gr1IWzhu3Ana0Xy0GMtHkxK6yF4U9EoxjoDfLRROZA38dFCwKyPExA2V
	 AJA9LWZYG4M7CSdKqXIPQanWx4S1VdTya9COX9ke7Ly+lxNGUIskfZ2WqRKH+EeYAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616409;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9wD/HQwuhQuiN4IvBXZyjigT9TMfnpb93u/Cz5zxg90=;
	b=4cUwyN/h7RQlR3MfnAf2ynlk32Uu3k3gyM7auRtSNh9ylr3hogEGrS8LYkwSpN1uUhXA
	 F+dDi678Azc1xCqAV+T+YaMF6yNw4out4Fb/HMTnVxbr6zuRSCcQKpB3mPuUAnMPj5AgV
	 +C4Jm7zWcIqnOrMw01jcFh+CtnpVqUm/Gt49TEXK3CsTlZgUdkKWRw2XHuX2iBZOvV7Y5
	 1bsrEtglXDW9lfK8Zpo0wXY5oKVd0U2TGfv17HlHio78eRpYM+IlSzwNeWMQ2DIqgLpXR
	 AE51Vhvfw6euizG9Afp1p6zseQ0cwJS0q+pjj9DwG5VVHmYWCC2rgRUewZMUMHS0apA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btZ7POM8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5850606A31D;
	Mon,  7 Dec 2026 04:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btZ7POM8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9D91F0093B;
	Mon,  7 Dec 2026 04:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616409;
	bh=9wD/HQwuhQuiN4IvBXZyjigT9TMfnpb93u/Cz5zxg90=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=btZ7POM8Mz0uTeG7ky8bqvVEcP+WPaxz39k5QsT+z57MK5I9reHWRydTp+eLMsOX0
	 yXaJ0FVEJrm8AUERrC3tZ2XWMGB61kpaVVTtm3pnNHnqt3PGw+ybx8e/yN4BWMMzno
	 BIkCnrZQ27bVrTgInDGoeh7dC0251JHGLPRoPVQFtHUyNmurEl+zrokqTHi38vq+8U
	 a4l129gfVlP7rbtwe4XVhEif6dSj7RzYs9ECVSLIMb5RfHPw6M2TrahNCMlNdZOAzV
	 55KXoEVCn0YW5NrPzicG9iXaVcv2fRxP/oy/5Z9OxTp3QfHEgEE4diOfqO9Dq1PVPb
	 oWkrDFxVzVH0g==
Date: Mon, 7 Dec 2026 05:06:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter LaDow <pladow@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>, 
	Steffen Trumtrar <s.trumtrar@pengutronix.de>, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/4] dt-bindings: leds: ti,lp5860: Document I2C
 interface
Message-ID: <20261207-greedy-brass-kiwi-aa7fce@quoll>
References: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
 <20261204-add-i2c-support-for-lp5860-v6-2-08ab1f8f4039@gmail.com>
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
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v6-2-08ab1f8f4039@gmail.com>

On Fri, Dec 04, 2026 at 07:15:11AM -0800, Peter LaDow wrote:
> Document the I2C 7-bit page-zero base address convention (0x40, 0x44,
> 0x48, or 0x4c) and add an I2C example node to the TI LP5860 binding.
> 
> Signed-off-by: Peter LaDow <pladow@gmail.com>
> ---
>  .../devicetree/bindings/leds/leds-lp5860.yaml      | 44 ++++++++++++++++++++++
>  1 file changed, 44 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

