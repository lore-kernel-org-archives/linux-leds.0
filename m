Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837476;
	b=vh064E3ejx7QojzJFe0x7uxYvi8CI9UM4yEmFrbcWJHAwjDAB1YPaGzjayF1aea0C5Ua
	 3CDyTlw3UEljDER2GnrQZVC3KRQ8k9vRAZ7L4Jm5GUlsPK2vtdDQjGyKSr6sihozZ8KuG
	 qY/CJGGa/4RMhiU7LfQ94f6r2bwl6XEjtFuP3QKhTI+5TEWxGBXxlTfHxFQSxqMf9aW4U
	 y2OU3mcuj88guSeauzXWlDmbmgJ0oSsmHGyQHnnMYTz7at4gnzOL4aZuvoF2heIsrKXJ5
	 fbLZMxG6gKMdzZGHTot0U5KsfGpLyEDXnDkJZpebjJ/cbe7yihc2bRMSvCiOGgmIalg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837476;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kvA7LSIB8ypN0LbXUFUd3dpPljPHIUebLrxkGWTRnrQ=;
	b=iKSMi51lsiKGK0taCCqGBYGHDPCTrQmhMcgqwhuLLOpZRyG9Pyylhbn3+eeiq2dLLam6
	 Bw+fTeUz4GwqjABDhfxaWhc+eAzIywe4VYMaKhaE68Be7L3keB9B2Ea2ora72YV7pKdU+
	 70/yksNUYRKqzFQlnwbMpqRiCSnm8AmGJxAiSCVSFXAO0dN4C12btYsbE/cpTqDg6BgYm
	 l7oEZhmCKh/K8Ft+mIeTIrvdOsWB82fW5pDyelEP3fbNxOJXdd75+1m4GeEMtOz9Lh8TA
	 vCiMvMs2KhTr2v8x3X1jsuAndJ2tCrl3flSKhx4uUmSBZku86fm8fHRsOwipvNY91BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z/UW6fCt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132CF606A335;
	Wed,  9 Dec 2026 17:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/UW6fCt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 667D21F00936;
	Wed,  9 Dec 2026 17:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837475;
	bh=kvA7LSIB8ypN0LbXUFUd3dpPljPHIUebLrxkGWTRnrQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Z/UW6fCtxT7rJ1hmEgdCJFE9HBDFiB/2qUKVNgSwC/i6UucwRgwCK7IqUxmAVR8xz
	 jdGA3oI4fRLq5V6gkPwojvbfRocezp3Wft/yDkNgul4zo6dagEP+dFb4MbkK+HeFD/
	 6ZaDFzoii7R5mSl57xHt9+x9kjN09/RKXzaptU3O6xlViDvJ3GtesoQgtUAl5EgzYH
	 Kkvvbt5g81KxcdMTU13WWSxGzpTKu1EyPqxDBk8FBaMoP62EN+MLnOizNd6Otvu9Sl
	 V35Yrt4f7rM2rKq2/yB6grpWLG5cSd4lnQXrJEwTNpZI+KNHV5/HWnuP2oIWunPQvh
	 +g8luPSb60uTQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, pavel@kernel.org, Armin Wolf <W_Armin@gmx.de>
Cc: linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org, i@rong.moe
In-Reply-To: <20261128135954.186682-1-W_Armin@gmx.de>
References: <20261128135954.186682-1-W_Armin@gmx.de>
Subject: Re: (subset) [PATCH v4 00/10] leds: class: Support custom sysfs
 groups on multicolor and flash LEDs
Message-Id: <179683747253.7793.12214896692457629290.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:31:12 +0000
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

On Sat, 28 Nov 2026 14:58:37 +0100, Armin Wolf wrote:
> Until now drivers are unable to atomically register custom sysfs
> groups below multicolor and flash LED class devices, because the
> led_cdev->sysfs_groups field is being overwritten inside the
> associated initialization functions. This patch series tries to
> fix this.
> 
> The first three patches constify the sysfs attributes of all three
> LED flavors, while the next four patches fix various unrelated issues
> affecting LED device initialization. The next two patches migrate
> the multicolor and flash LEDs to use struct device_type for
> registering their sysfs attributes, so that led_cdev->sysfs_groups is
> not touched anymore. The last patch contains a minor optimization
> for multicolor LEDs.
> 
> [...]

Applied, thanks!

[01/10] leds: class: Constify sysfs attributes
        https://git.kernel.org/lee/leds/c/ebe12a225a29
[02/10] leds: multicolor: Constify sysfs attributes
        https://git.kernel.org/lee/leds/c/97893d4e6f5a
[03/10] leds: flash: Constify sysfs attributes
        https://git.kernel.org/lee/leds/c/b60266beccbd
[04/10] leds: class: Create "brightness_hw_changed" attribute atomically
        https://git.kernel.org/lee/leds/c/0bf59ee7aae4
[05/10] leds: class: Fix race condition when creating the device
        https://git.kernel.org/lee/leds/c/10caa895355c
[06/10] leds: class: Access brightness_hw_changed exactly once
        https://git.kernel.org/lee/leds/c/a1da20651a50
[07/10] leds: class: Use correct type for brightness_hw_changed field
        https://git.kernel.org/lee/leds/c/5de857385703
[08/10] leds: class: Split led_classdev_register_ext()
        https://git.kernel.org/lee/leds/c/9557aa813897
[09/10] leds: Support custom sysfs groups on multicolor and flash LEDs
        https://git.kernel.org/lee/leds/c/dd42e449dff7

--
Lee Jones [李琼斯]

