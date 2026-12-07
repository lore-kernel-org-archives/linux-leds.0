Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669080;
	b=AmKNiQ2RMCdl/EOgwpRQ1FNpCrkYNiNbQ6Lu1CEQ6sDA1eEZKlenlqpp9lwdQYyVrPF5
	 xufKD2vGS4Lm50H/7Iir4rNa2/CpK6OH0ZXjoFtZlHDt1oYpmg3w5dygEYwTaiBz4svw9
	 waeQDyt7IA/6VyX3H7OTOPRWaFqlAt7aD/x3CyP2ym2qofiEkkjsKnC894Yu3o7ei0gGU
	 xrsvBofcc8mI2uRPYjbW/r8eRucxy0j2webJPg8CyNdIV5miLELaN8n3Uwkd9ayNBl2IR
	 F24PAeodHdhsAqtak3dkgs4b+NOj9blg2+KMUDtISy8qhQTRu3aavjAkaLhRNjFqG2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9Ps3phaCyqenA61iXJicKPq7PEaNesQatmjEhfOiTdQ=;
	b=UCv8m33FF/M+WGZo7V8UfX/IPj5YTvTY7FQK6BU5rCyyVoeXs7OVa7LJyGglsMqqieY0
	 PgdGF6a1S1kIll52tXXSNaYaxWk74kEZz1OHn9S1XwIU8HEYIAcX5bAZaiprHDPX0rEIm
	 90zbDO//Cx8wX5PLTBGmap5pjJex5B+tyNxpOW8cTsRt5d4CgZPp2QDOKN8cAf36v1lsb
	 9yTyENdCW4jaDzz2rcNuDuXvWeLRRyU3yJlBIyKhaOvmhcFL0bn3uZtS9O60eSmbLGvd6
	 JIEQjsqHOQjDezTuIyvfX1HmwCwNjD3+Lz7fJVXGF0qKsZPgSIZugR9r/q90XAtfLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGBI084d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37514606A31D
	for <linux-leds@vger.kernel.org>; Mon,  7 Dec 2026 18:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGBI084d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBA911F0093B;
	Mon,  7 Dec 2026 18:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669080;
	bh=9Ps3phaCyqenA61iXJicKPq7PEaNesQatmjEhfOiTdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hGBI084d9W8I2pvm5CjlxZTGeEXPYFb7HAo6qa2/165zDaQxOOiLZMXoHHxkV+1FQ
	 f9zv8KCixmySrq4DAwP4JdNqnzXMNw29R/evdiUuz2O6wXf7BOyQ7fL1rf01Wh/DlG
	 pKgdcd4fpS0xFsFDYnuwdmbYy9sh00jVk3ae7DMplKwwzDnGvCn3Sun2EISAIwqmB3
	 dr+b5aif3lICMkASlenxgzt+TJaN5K9yKuaCkqMFShyenRtwhrREUR8z07rf3QBqPx
	 O5hioFsFFBLh2bW9I2gSSlRTalcqAFzA0oWeYpPBvg+I/HyS/glf10RZLjVxYbtbFf
	 SpFWlda80GP2A==
Message-ID: <sashiko-outbox-254774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] leds: multicolor: Refine sysfs attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rong Zhang" <i@rong.moe>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe>
References: <20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:44:39 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("leds: multicolor: Align behavior between "brightness..."): 3
  potential issues (1 High, 1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-mcled-brig=
htness-get-v1-0-d21cdff48269@rong.moe
