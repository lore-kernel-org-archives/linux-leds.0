Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350264;
	b=0M76BRe5ad5INzG7SjmQGTNBZBr4ZocoAoCJ4X3cWk7SMaHJVPK0DWx2nlg/Qa5Kij08
	 pkYiaLkJ+NHZVmIK03ayPoiJfqWlNY30lCsZJH4sVEL8uw1YKSdEZ2zjsLwZ/oqjJZMHd
	 /9L2DP2ctSBOhCDoRzZcow/d/Kp5HIkafRGDEh4hR7PtItxLjVFwfRXSvrJxdBwm/Uv8O
	 +m6PKuAcjFfBTS0VQziH3BqPKkeFb9bHgVKyfA2Cb9baI1V0ikM09d1Tht+H8/BJ2O3N9
	 vuuPyC17ajc3esnXYNSsIVdhHxNHnGmNUH9sNfpBxj+1Zj5cQJ67CQvxzhmh/9VoNaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350264;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=C4HiaktBo5FTaGS9fMe5eY7upeQrkerGnRZ/zVGm3Dw=;
	b=fETgEY7KbQjIjxgGiJU1yedjsnNmdmTnTKlM0Zn9PlFbAIXuT3bb89TkDp2tiPPv/d9/
	 e7ecN9G7wE5RaamBBkYXCS5aMm4VAMNJEaEBeBLaLulgVnwGAdBDZFdRNlQbNMnFdVESK
	 hiir39LYXdV0uosQL0Nbui2Pwg8jlpkRKLYUppY6zbjB0tUAmbqzf7Lo2pAOYrjx4SnVr
	 HDjMD+ronYLUPpM5oOUCWJaVBsYb5xKh8cZUWSJ37j6TIHGwNFMNcsVcx5OfTVyHJzJ6g
	 wab9/ts9XK5kwaaKmYVk+r8dG09Thhqo4xBgUZLxqRplFXeWYe+rIXz2cl8r4T1uoOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUjWT6An;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7327A606A31D;
	Tue, 15 Dec 2026 15:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUjWT6An
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF0091F00936;
	Tue, 15 Dec 2026 15:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350264;
	bh=C4HiaktBo5FTaGS9fMe5eY7upeQrkerGnRZ/zVGm3Dw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iUjWT6Ang7kgoKfnDQYe2XLQJhaCrZlxTkVzEhn25gpRlB/nKnsy5lVik/oxMoRvf
	 JoVcmI+GXtclVcMb7EV6lokBdD+wh/Au6HoGVJPoo7N1tU/cJp9ipwNaQPatw9RDHu
	 7HJz3DhIdEO7N02LMWueBq8Uwugahr//nFnvdAysWK92LF6ixUoVuCQca7kk9GMyVH
	 I4X1yCB7YOAgrez3RIUa0QuPibIyEG9+fwropdCB5R9RLVezOGSYLyCT1i2kys77l4
	 NSWFkhOMQ0pH4x8J6x4YuUC1uZmEQcGbRg9062rfqEl382e9VIh9nXGpe653md/HzR
	 A2FgmCv9mGS5A==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>, 
 Peter LaDow <pladow@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
References: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
Subject: Re: [PATCH v6 0/4] leds: rgb: lp5860: Add I2C support
Message-Id: <179735025979.92287.4444786394085897368.b4-ty@b4>
Date: Tue, 15 Dec 2026 15:57:39 +0000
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

On Fri, 04 Dec 2026 07:15:09 -0800, Peter LaDow wrote:
> This series adds I2C bus support for the Texas Instruments LP5860 RGB
> LED matrix driver, documents the I2C Device Tree binding, and
> consolidates common bus initialization logic into the core driver.

Applied, thanks!

[1/4] leds: rgb: lp5860: Fix off-by-one bounds checks for LED channels
      https://git.kernel.org/lee/leds/c/38d2d56f2352
[2/4] dt-bindings: leds: ti,lp5860: Document I2C interface
      https://git.kernel.org/lee/leds/c/240357aab3b1
[3/4] leds: rgb: lp5860: Consolidate common probe setup in lp5860_device_init()
      https://git.kernel.org/lee/leds/c/2c8f1b0db01f
[4/4] leds: rgb: lp5860: Add I2C interface support
      https://git.kernel.org/lee/leds/c/cc262104479a

--
Lee Jones [李琼斯]

