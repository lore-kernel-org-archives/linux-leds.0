Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674838;
	b=QeUT7q9yvt0mu7kJiIEnJGTiB/75taM11vMaUiQoYnwlnMAmIfCGfTaNTMd/kWDPfMi4
	 qjaRqOuv8GrFC1Hh7bLH+MEE0MEJA8xPczqQxMI/Rhax6gGjGe26/IVCNA5sr7xE87F+2
	 2XqifiPGgc+lfCgAaY9lm5kI8bsSDJYa4gUEbbsreenBVxzjrA3pJweVau242JIUHnw3X
	 1RGI72l8ijh/+ArgutI8kr5U43MBgwm0Z6+Ue1qduOMs9zmoIoci/ZkbYWPgP4W3tDhLB
	 LWM1q4d6Vu/Dj4De1pSk6pNz2CedXYTCRc8IeoqDeJBKcxroUwnt24lhBa+RoIdCcZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2gLwPUA/GzsiOOtykw6EGkjbuXHfe6m6MyoPqNB/Xug=;
	b=ZY/viPGCGKpMMDk8Bf5l4uxU7UXU87QmKDBy7TJdXWsNisEvxZ5riBtBMgG9gSE5SaN9
	 1v8TP3EfA/ytmIm9WMICIHzpp4zCPZNllqXPGCNVnrVyK+Y5xNLsLbawUYJuHJ8b6oHpy
	 83gZZfmx8EFzDzu7+yjHqsD5SeCj8B/Ky9PU0vmdb1xHE7V+VPHWag4Iam/IW6Uujf9qE
	 hdwWwhXWcPsvWIsoh3/M+ejFOMXrRj3xQQbaZym7IxX9yU7VqLXIdkVk1qTxyVZh1JD7o
	 hiEZTKRUg823mB9AEHeQHqOzvViMOeOUz5I+9JcWqFW+ZRiJ1rPiCD55m+8H3BaBWVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SugabGTi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177FB606A32F;
	Sat, 19 Dec 2026 10:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SugabGTi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78EBE1F000D9;
	Sat, 19 Dec 2026 10:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674837;
	bh=2gLwPUA/GzsiOOtykw6EGkjbuXHfe6m6MyoPqNB/Xug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SugabGTilVljIg5XMsf+3hLtN3zxpiKGKI5DbXxqgoFmxtB1H8x9PFVsRQcygME7E
	 RjOvi4LY/m6jF3nf/7HMScx2xF9Tcpy5NrJkgHPtqvSChZDu9fFFRBvSSoQNjt820m
	 o3gvtCbfFLPyIJ014smYCkxFzw1Cr0ET4V+Fu8kk0zA4phsajJCEOsyoMM9Yx0Y3Bd
	 cpUKXe0oe5qlE0Y1gkMCiHSmBN+3EFWXLueaGuAc0bsBqAG91Yyr91/DFI/cdbDD5a
	 DNbZTD95j+I9MTjLMGazlDXdtusjQArQ+RXd94zOylTlZiYqu4VZiLUak0AU322pDk
	 Lz0F0RXI2kyoQ==
Message-ID: <sashiko-outbox-279325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: leds: issi,is31fl32xx: convert the
 binding to yaml
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219095622.112833-2-jerrysteve1101@gmail.com>
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
 <20261219095622.112833-2-jerrysteve1101@gmail.com>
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
Date: Sat, 19 Dec 2026 10:07:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: leds: redundant word binding in commit subject
--

commit 90fd2141c2b71b101a5acfa4fc1f4666476fb42f
Author: Jun Yan <jerrysteve1101@gmail.com>

dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml

This commit converts the IS31FL32xx and Si-En SN32xx LED controller
binding from text to DT schema YAML format, adding per-chip LED channel
maximums and updating the datasheet links and example.

> dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml

[Severity: Low]
The dt-bindings: prefix already indicates this patch touches a binding,
so repeating "binding" in the subject is redundant.  Could this be
shortened to "dt-bindings: leds: issi,is31fl32xx: convert to DT schema"
or "dt-bindings: leds: issi,is31fl32xx: convert to yaml"?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219095622.1128=
33-1-jerrysteve1101@gmail.com?part=3D1
