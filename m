Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008242;
	b=5P1lZ433uKhm99iYVyKpT/3+yR2QlIqTj+YVEdzGwojpg/OBCwyxlth0rnHGsHjgEl7A
	 /OcMCWKOCBfaSNIia17tWEazrvgGtN+hJRLKQLuL692f6GIHOCW0i/y0fOc87vzEU0QJa
	 ES7jASifLNxzjE/g8DHfEKh842XG7N3bOfGR0QAGdgulS4UmjjuJaqtr5WqLA2SsW01vG
	 Clkan+SdOIYnYcuh1TXaudoIO4R1GAHF3hsd92/h0eF62tIyeKC9B4xfrNhZqAdSfE9b4
	 kaf4MkPWIyBGkIum2nWAFW9Zt85FlAmpAwgA3BEto6PSPrpZl96pyRtNVR1UzVbEu+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r0hJxnX0a8GkU5D3CXTRglZgitFGwlCAGtasePkTHpU=;
	b=fypStqygkpfFEVorDpcJaobRJJT1mNSshlDcCKrCBBGsJQDDNtKgebph7RzQ8Xwbsnlw
	 MlCAnhDDXGFn6AYn7JUGUy9taC2xkiS1q8i8bH+TIcMDudZgcBS72HI5FSCbKHSxrJZox
	 85nuU6kVQLFC880iUU1X8Yqc/PFdhu0T0hbneU0uCImcEz4b9zt5MFbQuP6SboY/NzLVj
	 Onyaxko1RHXUFqKo3OHFKHX4rqPvRX+ayLL+Tkb4RrCwamfx1n5JO4NvFar6pofRgg9pg
	 jlpkVr2Lw8TDvr0k48RKup1bxiMGy6ocNuUfhIV/mByqvEysjfdhgJmG4/TaoyycqSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrWxoI+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF18606A329
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 16:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrWxoI+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C86C1F01564;
	Fri, 11 Dec 2026 16:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008242;
	bh=r0hJxnX0a8GkU5D3CXTRglZgitFGwlCAGtasePkTHpU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GrWxoI+x6KKx3asTpjeV/YaiEqOsr+LHplyl511njLIQG8r3o95K17wSHSW/ywidy
	 Lkgres9/f1gRJKmhpg1EQvuf+yS2a24UDWlZinzTVt5g2f8KC5zECfOz5zBaV6qbHM
	 1gpCZkM3hjexR8HsQPQ5KFZxhFwTrbQAmXro5bxyYsymnNvK9AlPH4Wf4ZaH3sTtf3
	 jtJXCzySGvEHkW/rswxHMbKkGw6cbkAUxhZpXCxOSH+JEhPcTXQ1phpehdsfXoGJLo
	 0Yo9q19ijhKCl/EWGOUCMZPMzSpOykk3QOgs9k4sCcDOjTlVHGhrH46gJyZqLINXsL
	 ZRw4aVOcUXsug==
Message-ID: <sashiko-outbox-264029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 0/4] net: dsa: lan9303: add LED support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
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
Date: Fri, 11 Dec 2026 16:57:22 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 4: no issues found.
- Patch 1 ("dt-bindings: net: dsa: lan9303: document LED subnodes"): 2
  potential issues (2 Low)
- Patch 2 ("leds: trigger: netdev: flush pending sw work before..."): 4
  potential issues (1 High, 1 Medium, 2 Low)
- Patch 3 ("net: dsa: lan9303: add LED support"): 9 potential issues (2
  High, 4 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 1-3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lan9303-le=
ds-feature-v1-0-9919377d2b93@bootlin.com
