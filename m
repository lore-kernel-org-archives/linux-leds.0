Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269633;
	b=gzP7w0OF12CrgOC2pOBiHc91AnY8yMiu21pl9O3bBpQOWVXxDb4jfQzHCb/VvP7jAdJ+
	 L4w8cC4fl0J86POwF+3pAH/L0VqLd27CN/IsuiUYwQAKvNXqJpSobncD9kyutXEFUsumK
	 UXzHSEhLbSdAY1I+RcvUbVPRjg2V6GrshdGPSG8m8VGUvyPEKje9Jf4nyvdcdRn0WPtjm
	 uqpAMsrbWAKsjcl6mh6Xk++JwthJv/gaoXZyHkHiu/1cs5blNE+hj2BoLj+u5hii3RUrj
	 7Hgmuoj1A1UonO7XyH6tC+6TBgxP96VFlbPjCHIpxY1Au5rd+i7Ob0IsQytTtlYAqIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269633;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iGcGw7nV7uEHebDp+foc6vpmkIWdMv6WjWa298i4qRc=;
	b=Vt6PaelRdSDGCZLdww57Tj1S75IVg26ZJzEzIhJn8HOZiUeOAV83zb5mttxQ6RSq0byk
	 GhH86zvgg6aNz8JHgzjjEhdx6H7nt5DptmgAJQq8b00Lih+PHL4EyA7lp/oDwLZZJxTgE
	 wUyh25aA3wd0zFJQYWQHXPL7bj2A0n+TpoQ+CZGmTPBX/GltSDdqgTvmcyhGdYAMikRwB
	 VSbyyGB4lr8rly+kwjiTpmJlL1hHt69gIQurqMSGlFvFB4lxJvXWh+Xt6ex2VxQVon+A+
	 Tge1VxrI7kZcLsclYKb8g/EpFZSJ3KnzSZxXZ2WjdDfi5eetJZVrXJlUnnoVDpe7akA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RA6pPXjv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEE3606A327;
	Mon, 14 Dec 2026 17:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RA6pPXjv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F861F00936;
	Mon, 14 Dec 2026 17:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269633;
	bh=iGcGw7nV7uEHebDp+foc6vpmkIWdMv6WjWa298i4qRc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RA6pPXjv6NIZ4Ii2aaPULdJC/BYClErnugvZzH3c8TC8BxfFSiqLdygVqa/eGEV1O
	 2yZDV20seCCkpV/t427XwvvosA0JJrRM6CkeUYuVrZ8yEDkOTnpqKaVTkXI7IobkUG
	 K5u8As9tdrr7U0/WiJrMKnIT3dLRKIAqk03fQvDuOV0B/KCPYBcWK6f6uiBrDvPy/s
	 P/h6yqn7RT/bPjpSipelS3xFoN+3peuHHy/b00tnqUEv/dGhgCigLHbPAdwXPfBBg8
	 erDTtWJpVWgbuycF03WUqm5wP/z3pdqR0pPqkVhWdhAxFTtSiWCWFeGEO5Ut5nRuCS
	 pbYxUOpmLmmxg==
Date: Mon, 14 Dec 2026 17:33:48 +0000
From: Lee Jones <lee@kernel.org>
To: Peter LaDow <pladow@gmail.com>
Cc: Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Steffen Trumtrar <s.trumtrar@pengutronix.de>,
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] leds: rgb: lp5860: Fix DOTONOFF register offsets
Message-ID: <20261214173348.GN4353@kernel.org>
References: <20261202-fix-lp5860-dotonoff-register-offset-calculation-v2-1-341a53c20e6a@gmail.com>
 <20261210101646.GC12361@kernel.org>
 <CAN8Q1EcPAPcQWTuau7a=J2kuR0dwGAGiywHnaN3iTgJ4=Dentg@mail.gmail.com>
 <20261214110340.GI4353@kernel.org>
 <CAN8Q1EfxT_q9x7m2b+PE2v+u3A_xkWbkTHExeMvUt=PStdDY6g@mail.gmail.com>
 <CAN8Q1EdOy+titsKPXjWkuxhK1RWytEWfhv2DzCLKbVuFekgVOw@mail.gmail.com>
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
In-Reply-To: <CAN8Q1EdOy+titsKPXjWkuxhK1RWytEWfhv2DzCLKbVuFekgVOw@mail.gmail.com>

On Mon, 14 Dec 2026, Peter LaDow wrote:

> Doh!  Typo there:
> 
>         unsigned int line, bit, offset, mask;
> 
>         line = dot / LP5860_MAX_LED_CONSTANT;
>         bit  = (line * LP5860_BITS_PER_LINE) + (dot % LP5860_BITS_PER_LINE);
>         offset = bit / BITS_PER_BYTE;
> -        offset = BIT(bit % BITS_PER_BYTE);
> +        mask = BIT(bit % BITS_PER_BYTE);

Sorry.  It was meant to be indicative, not a drop-in.

All suggestions are provided untested.  No refunds!  =;-)

-- 
Lee Jones
