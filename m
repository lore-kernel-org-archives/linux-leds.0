Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285803;
	b=jkjAy/A36IeQf+w6zDASVweV/C0JAcv1tITimbnPihWLTzLuC9fHIV+K4FLhOy8+rwyG
	 BofkuzM9TTCmofWRHjsERZBqUbfSReAivLrnJI/2m7rk1nXXD5Akb/4Kx7qT620fqnCYn
	 0TEozV8jap+Le70LymiqFzQCGlWre1D2RmYRaYxjeaTcbbUYrGyR0Rk7a1mcxoUT3EMzp
	 s6DiWpZJzmtklCAvI5/doBUGsr5oZySyMQUIuuJ8+W4s14aH0KzQDJtLC4/t7cxDF7rEn
	 btavhTmYx0aOUhOlFTevSVba6nrgI+32rsrzhBc5eQLXCu5UpW1PcMDLgur/DRlZXsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/fZswU3GpUFJ8+aV/4CA1ZMgpZ1RkUsbIG/LR7VAUjM=;
	b=wcc0hhieB2HD5DYrN28lvwt1uVE4PVGczcsplPvCGQTqihiyhD3Ex43VfiioVrfsBmix
	 +rNxAEMqkZaVpl3l8Sg1qz9cW657MPDXkMLr0U+M/eGE44Z9Gx8CqJuitpXOi9dsHw81e
	 jm5x8Tv871CdhHHnh5LJgcfiQfMzg00S/HxWtXz1ERw2TV+Ph6UuU5ShMY/flyJoQ3cfL
	 Lg+A1fiOxTCMLuQAVE9uu62ClYDoEstP50qLhXghdLqE5YvFGr0aqF3iiOoiqoTFAMXUk
	 RsvJ636OD2lHZnoSGg3mwZeTM/nx5Nqvjit6trLUjAJdUfr5t3DWea1J53r4h+TqaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAv4Pvwd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24FB606A326
	for <linux-leds@vger.kernel.org>; Sat, 26 Dec 2026 11:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAv4Pvwd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909D51F000DD;
	Sat, 26 Dec 2026 11:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285803;
	bh=/fZswU3GpUFJ8+aV/4CA1ZMgpZ1RkUsbIG/LR7VAUjM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TAv4PvwdF09+nv3+aWUrQP5S5/JBZtk7+/QD3sVUQMDkfufbcJ/CCzpJPAMuvSDCW
	 BAUdG64/eOPtyFY8brnNo2Q05XOaZJ+QBvNVXS6VEz8s5ReQlJky5cCXo5lGryH7zb
	 MrnmypBXkI6TGrP2oPoh78L3rFCbdLMoPVAUOIbnms44oi8C62WISp0BqwVTHRXCQ2
	 EBlXgHaFZWn/6wxhEsAhZR6shYm3MVEfOy8Lxk3ZgmbLWfNJNc6AFWW2apvwuWO32X
	 KkC3fLnQRPt63YSmSShOSl6TooVoYz3reqLbDvr7yd9ETDDOhQhFsO0tJbcDTLiEqt
	 uZELYX2hvdMbQ==
Message-ID: <sashiko-outbox-288863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] leds: Fix "(null)" LED names after registering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261226114508.3971356-1-github@szelinsky.de>
References: <20261226114508.3971356-1-github@szelinsky.de>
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
Date: Sat, 26 Dec 2026 11:50:03 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226114508.3971=
356-1-github@szelinsky.de
