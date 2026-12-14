Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242083;
	b=u98xezHWGPvJbsFTi8qAw2EPbQ0HNdzpVdnybRDEd/ZIZs7ifdguxBnmfG3QqboSvg5d
	 NWzK8LByb8SqL8YZuKYiGdML0hKD9TmZXmatxo/TrSYNSBStd01yebN7jrBpPZAJOjf2X
	 iK1e3A1fLC0A8M3OEb6IFnbgEMdeXQyCHiWvV0FgmV11lHzvHMBkiuXq9zXfGxwKMldgU
	 OxWytlY/d4x67/tfeJ72cJAUonpCA+56xyY3Jv1+eDcNpZZ4rmRQIXwMQAgixBVQp4QDs
	 yydfKMVztNbGyaNYenk5N433sM6J1ZxDMUdg0JaphfUyfz9eKEEqw1gtRFp2KkqqQYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242083;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w8RucI6bGR7KxroRR7Q4j3TIRo51wBKxYje/0nj5Nsc=;
	b=ms7EHY0kJB4dgHtnOYpxpm6GAye3c1AnCojSrIhYIbezzSMUfB8s9Sann3wd4hpUkbuy
	 Q1jM1Vez+i/0Yxx9zxo54CYUNQhKyLR7PzTwiF06OIQGy7djUSS4QDnMQwOJPfzw0yLrj
	 jgG5aakRGDm0QXHzfdlsZRu2nIXWdYTZixqfQqclk9E8LuyXdxONxkm0BNpz8ElyUaeAF
	 fYy3Udc8JIt213qGvm4aQvfKdb4oL4fF2AIJA1gCrkyp4YxbCwU5q+g9RMVQGE6Jbx/no
	 KwrSR4yGfZrPn1hSbsna7iUrhmBBLNpgFVMLqa7PQH8JH3PNkD4UBGXssPXPEB6o9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSmWWQCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F0D606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 09:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSmWWQCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 187281F01564;
	Mon, 14 Dec 2026 09:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242083;
	bh=w8RucI6bGR7KxroRR7Q4j3TIRo51wBKxYje/0nj5Nsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eSmWWQCbkRuORjJu6EAMMeMLIAKD1BFfZugVAyB7bvveVWauOvwgAmeQZ15+V8Jzt
	 vZgrQR20iRFLTgzrRvYJaeZ4fUPojnERJ/UfUmRkQ3LfoP+S7Ad+Ax7NQ03uViWsXe
	 2qNUu7sBU0p1Wk5yStANwV5aJSBcLd9mMkZorb+0DyjMadGMhvZYnhEt7akeWdmFyM
	 DnWoowhhyvWkZH7iMzJ0OFvbQwgn4pZ5qa9cnR7reWobeoGTd4iD1GqTvcZEtFyBdl
	 EQqJmd5HiLnPUSoatpawZ27++PlI1YvqwS0vFtRUqm9JxVzOyMJqlLIwdq7ovCa+1e
	 MHL4+ceCNJ6Lw==
Message-ID: <sashiko-outbox-268237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] leds: lp50xx: Fix component bounds checks and
 read default-intensity
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tobias Johansson" <tobias.johansson@axis.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214-b4-leds-lp50xx-default-intensity-v3-0-714b24cdf117@axis.com>
References: <20261214-b4-leds-lp50xx-default-intensity-v3-0-714b24cdf117@axis.com>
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
Date: Mon, 14 Dec 2026 09:54:41 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("leds: lp50xx: Read default intensity from devicetree"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-leds-lp=
50xx-default-intensity-v3-0-714b24cdf117@axis.com
