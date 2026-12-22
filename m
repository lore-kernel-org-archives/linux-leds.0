Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946508;
	b=i6c30aZjpDSJ70tHVZWj8kWmo6mu/Y+ZOvL1NiNAAyBHEo9EfKbnLRMwav1QBhiTXOs+
	 GN8FLc2bi7eZpbvvHbkKq/nd7nd5BPMkxeQ41PIFRQ1hX57p8hT1qntzRMrL5RU3F5TG6
	 WnzMeaibzeQwYYJr5iEwy3kgUTGTwH5T15n7DhneoqMS/E3Zd04ed9mMM9l7jTQqPbvqc
	 I0a3dLUMw8QA3ZVy/60zXWjvgtvgP99/wUb/zKStOms0g6BFQuSQw2O/E/ixwO0v+dXiP
	 hHMHogORVyKBixoy0sKmgyQyQoc37k/DUtKq1Hf8DdeIAX+zH5G/MjSiNOWouSDyukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B23NrfxYJ30VP+FdlnG5WMRc1y3gLLUDCoL68ESpofM=;
	b=WUBPq+ZOPJh1gmfgw6Cbmkwqwtnim7WGBLkVHM+GBcPjbSNlLRAogSsyb6CHtaPWu8LZ
	 36XuPVPlD/2Fu3Vfp9FAqiIjg/9VzvbtHlfXIjwCHfS8A+0Gtk5UYKAdRYBNVfhB6uLyv
	 o8kIsTL+stA37VKL3FcM+/rdRvpSwqwuhEaKiWK5NzxzutaaQ+8S+540zOw/3xqa/ujCM
	 bQY4vBCroLNbI4umJ/GQSWtGCmKH+gQtAuiAOvQqGUcZf6d2cKOZHefZnG2A2Ivjuj95z
	 49UmdZs9fyZHXz//N+il5UDCl+g6t9Px1bxly9P5Scd9SfDarL41FffkdIU4jRPZWYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UN6Yyugq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32C8606A688;
	Tue, 22 Dec 2026 13:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UN6Yyugq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50BE81F000D9;
	Tue, 22 Dec 2026 13:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946508;
	bh=B23NrfxYJ30VP+FdlnG5WMRc1y3gLLUDCoL68ESpofM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UN6YyugqyKwzZqRaaQ5+bnaHPf0Pbz93mWnl8JAIB9I3b9r8rvRIhRLEl7J+wMyCc
	 7buFm2fLuVAGN1Ubyt0SjS3Ztq6ISjf6gIuz/+kNF7+ajaMhVd9WkU9OmgQRDO4MpL
	 pnMxaOcPIa3y++mHa0tZ4xA6SRbW4DIgiIBUsEi0KLscExNmiTGbDswNwSyf5LPnWW
	 GT4IbRzJPah3NJ0VEYISWgzciNv5YTzpPw/iXwDMyn6MjMHYXvCLl6mtV4sVU6uTQf
	 W7/3/+TlYezk+sM86Fv49RrwHI6CSiaCXxECTCudVw84xEhKA+6RTbKDfeiX0Vo/Vb
	 8/esWC8F7yuxw==
Message-ID: <sashiko-outbox-284400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: leds: issi,is31fl32xx: convert to
 DT schema
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261222132506.337248-2-jerrysteve1101@gmail.com>
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
 <20261222132506.337248-2-jerrysteve1101@gmail.com>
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
Date: Tue, 22 Dec 2026 13:35:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: leds: issi,is31fl32xx schema omits issi,22khz-pwm
  for is31fl3206
--

commit 860a036487c55378582c3d594b496fdcf71b8e95
Author: Jun Yan <jerrysteve1101@gmail.com>

dt-bindings: leds: issi,is31fl32xx: convert to DT schema

This commit converts the IS31FL32xx/SN32xx LED controller binding from
the legacy text format to DT schema YAML, referencing common.yaml for LED
child nodes and adding per-chip maximum channel constraints.

> diff --git a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml =
b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
> new file mode 100644
> index 0000000000000..79b3f73c84e18
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - issi,is31fl3206
> +      - issi,is31fl3216
> +      - issi,is31fl3218
> +      - issi,is31fl3235
> +      - issi,is31fl3236
> +      - issi,is31fl3293
> +      - si-en,sn3216
> +      - si-en,sn3218
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 0

[ ... ]

> +additionalProperties: false

[Severity: Low]
Should this schema declare the issi,22khz-pwm property for issi,is31fl3206?

In drivers/leds/leds-is31fl32xx.c, is31fl3206_cdef sets
output_frequency_setting_reg to 0x27 and is31fl32xx_parse_dt() reads
issi,22khz-pwm when that register is defined.  With additionalProperties:
false, dtbs_check rejects valid issi,is31fl3206 nodes using this property.

Note that commit "dt-bindings: leds: issi,is31fl32xx: add support for
is31fl3236a" later in this series adds issi,22khz-pwm but still forbids it
for all compatibles other than issi,is31fl3236a.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222132506.3372=
48-1-jerrysteve1101@gmail.com?part=3D1
