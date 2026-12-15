Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340351;
	b=jbZ08broummOtOohpdT//wS9FY1UlmYXVSgJxoL/kn1rKHwHcpR992rNvsn4oEOdbL6u
	 AXhn2PsDSMMsXrzrfj8URXvnjFXpA6y6ALNApV2kb1JvUilEjCBoxREaYyJ1JGOuTM1ts
	 j7T4qZqgUbkEOnVmjoPqkfTkpyA6g6ry1oDNR5WOwljK2G7YBgbm6pkHOL2R7lj9Hk7ZU
	 tV9g5p7/VTHpVzSOyVFbHJ6LFrFYOCdPByzfdmRmQdM2VPivEzDKfxSCiU8/CdJr3NsXU
	 NXsz7+vSWe3CHtcIPW2+/qlSArn4hg9GlglskeAiotn2Ee0l9L1M8CqjE5MuevmbLoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340351;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7L4qC7j5vBJ8hYnfH08Cj4vD5udgbjCirIutlpzXaQw=;
	b=Fj62A/puxrpnG4ErJL0FcYI2xy+zRxSkbYa0JnArjZ1t1ZCnT2VOklgYtyOQDP3mZIf7
	 kiDZkGyhGacyCeIdZtT4yfLYGbVZDqFCPSNitqvx0LL9Ol5YJLNo8z4v920f3exuN5nEo
	 HgIFIQ/qmcJxlrWe47NvKZsOIQXTlI3hA6tfBkmNtHTIlaqeqSPfgey1XtLDtYeoJRNBk
	 Twc0SJUE9FKk9KYl0cDexz74P74j7ShlxCaYIeTN288FaoBlDzlaWCT4CkQ7R1Br49lEU
	 WVidzherz1zqrETE0kuGRkAmy3k3oyeUiOghPo5L/l/O5+peW+ZySWzFuBTxt5LPCeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbqEw9sD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176FA606A31D;
	Tue, 15 Dec 2026 13:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbqEw9sD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0771F01564;
	Tue, 15 Dec 2026 13:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340350;
	bh=7L4qC7j5vBJ8hYnfH08Cj4vD5udgbjCirIutlpzXaQw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FbqEw9sDEqBEVFIrsmAZmeA2vbRx5FmoPmPXLunZhrynelgZWle386DwTyG+UJI2v
	 XlUkNr9mgFue29VgXfrWcwbIQ3kXqGNR9gJp+QWVB56CVAX3+Yq/ZvWE2sSTb7+VLa
	 oWRP0W0cbzNBvD3VPilS+XE6hNlMXNpMOX9NNbnuOOVKKBHwYHRqIKwA2oH+juoEfO
	 eiQGVvsBe6gTFt9SxKmBc9PdiqmniATxAXOxsV2eLWnsBczXqGFJAZMa4JEOxG3nBu
	 j/UZrQYx1hp5npHmsAteasYn0KZhxtm6FsSW5KLau7Y9H+pMBgX04dKZ9X89ABpMNQ
	 qbiBgSUeXbeTw==
Date: Tue, 15 Dec 2026 13:12:25 +0000
From: Lee Jones <lee@kernel.org>
To: Paul Sajna <sajattack@nura.eco>
Cc: sajattack@postmarketos.org, Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Nikita Travkin <nikitos.tr@gmail.com>,
	Alexey Min <alexeymin@minlexx.ru>, David Heidelberg <david@ixit.cz>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nikita Travkin <nikita@trvn.ru>, linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
Subject: Re: [PATCH v8 4/4] leds: aw2013: Add AW2027 support
Message-ID: <20261215131225.GB4353@kernel.org>
References: <20261126-aw2013-aw20xx-rename-v8-0-b6960baa102c@postmarketos.org>
 <20261126-aw2013-aw20xx-rename-v8-4-b6960baa102c@postmarketos.org>
 <179622740097.84330.8400831410006108725@kernel.org>
 <17452920-b9d5-42f2-bf92-6f4c0b9ad147@nura.eco>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <17452920-b9d5-42f2-bf92-6f4c0b9ad147@nura.eco>

On Thu, 03 Dec 2026, Paul Sajna wrote:

> On 12/2/26 9:50 AM, Lee Jones wrote:
> 
> > Why move regulator_bulk_disable() after aw2013_probe_dt()?  If a default
> > LED trigger activates during devm_led_classdev_register_ext() inside
> > aw2013_probe_dt(), aw2013_chip_enable() will enable the regulators a
> > second time and then disabling them here will leave the regulator
> > enable count out of sync with 'chip->enabled' or cut power to an active
> > LED when the last reference is dropped.
> 
> I needed the regulators to be active during the probe call for the register
> write to set the max current.

Providing 3 different, highly cropped emails to reply to each point, is
very strange and not very helpful.  Just reply to all issues inline, and
definitely keep the code!

-- 
Lee Jones
