Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954564;
	b=OgqUwy2HThMWdIfxdwQ4NiAshYBgSfHBK2BHAr6EFgG/rWqCnmFavPLlxttTSj8KuO0c
	 Un9W1Q+0q7hOrR0PWBZrl9sqsQEsHlKFyCfdRDTA/bk9uGFIVaCBXaFALlf3j+LmdSKqM
	 5X5STO8MyMkq8QrY+95/9j7wrpKKm0JeOiIF41zJFivarFJYVDrDMitzOta+wrYoAIHyN
	 ZpwVDRgxGYTVy6NRQqmVX9HH+YD1c0UKo9MxaoXhuM4tV0+xcY3bVCM3eLMpbYoHU58hT
	 W0o9kPWO7JZr7b9nGXOBQqpaszefrkOGe9La3aGtPl8qoqz/UejbQxSYZLnBBGvHi8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uKc/mXyGsMuD2Ff6afM9qcDxl3C/vnZSihtnOqQwMzo=;
	b=DX093XeTQLMH7BOiRgpSqR8w50ZSitnAgKJ0XiCXrqfTFAOk4U1Xk1LWnz2AM0WSx4rO
	 VS8/bMODVOH1Lx+5zmyRHbfPLf7eYkD+k2rwN3MewFAKlUR28sw8oFtuTcMjFob7nW3zy
	 eb0tBx936Q4/2m85qpDNhPi9mTiImRLbDPAYI7alQ6oNJ9O/MGRyko20ZbuigIbhjUUhm
	 9xrTA+cDBV9w0XeUe+WnXz0dNuba08SgPIi9ZPmHI01qTRn/tvNwB2/BRJuNLgk2fE+im
	 FA3WsfPx0WJRk89nh8v9TCSva6JOMyOgx0DeuOg2hN6hIMOj425tBo8J6f4XvvymFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZBDA08b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436DF606A325
	for <linux-leds@vger.kernel.org>; Sun, 29 Nov 2026 12:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZBDA08b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D27A1F00896;
	Sun, 29 Nov 2026 12:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795954563;
	bh=uKc/mXyGsMuD2Ff6afM9qcDxl3C/vnZSihtnOqQwMzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LZBDA08b0mkfDxRyCYnME12kiRPARx5eHGW4K33oJxeH+TMRXWDXJ5MOMSf9Hnn/o
	 l5J7VeyLsN4fDv0MUF+KuNkR40/X6NFODEsQ5cMWfMSWiR3qP0q9ek9lZjgS+uHrnN
	 F8e3O6DNFzq3fFExAVNPZD+208/3EI0TOoUIshKTyPnC63UvcdN1JpMoJ44m7I++aa
	 wYmuQVOAIThv0GaeMP9cEMMD4s4Ap/NEn+fjDX8F58Yviip69vav3c/wrv20ttkjQp
	 pY0eehQa4KSCaRcGOcoKGgZMg6aSD22MFdy8IQFW4PdEMTJb2L4HLpXaX6CXn4HW6K
	 zzkZ9T33r36qQ==
Message-ID: <sashiko-outbox-239582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 0/2] net: pse-pd: add poll path and LED
 trigger support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261128121525.3909836-1-github@szelinsky.de>
References: <20261128121525.3909836-1-github@szelinsky.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 12:16:01 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("net: pse-pd: add LED trigger support via notificatio..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128121525.3909=
836-1-github@szelinsky.de
