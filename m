Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900086;
	b=Wt+5ppMQXRT/fup6NZVJnUT45UE7DkyXEpxNhDapjaPkVRrY0LTPf9/5oq71LU5HbAbP
	 /HTFpGZxr/zznHyekC0mJv9Qf9Y4Q3zJdNHlQdtQap5t9BwaXwW3PFt5tBFgXnaW3An1W
	 85Ch3pD0LpYLSYtBuGS37WzOAMqhulPw7CxBr7GFy78YZiIPI/RC0M5N7c4iWih9t1iqP
	 5TG6JjNasDG/ruiZFgm63FFbS57qdEjUCG6RXnStFaTKdACB2p6/rwqzX1jaIZ1ocAtzM
	 1gR+9dqcAza8YrOlolhIFnBK8eyZGZUHjOWh9T8f/5fQoDKHX1vWTxkZNfuGCy3WZNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i6zkJIfYgpFhOBCldtawUfaCGlbdMB9pKa408jyD6NQ=;
	b=MuSo1p/c1Z+fiKzxPUKzumoSCXXgxe0dWH+a7/1pt6obh2n5k7LeuFEU76LlKEuT6zSz
	 Xd8i1AdnuuEkks611ssCBo3LAiofGzM05FDcvMS2qT6FxaP3rLSOKE6FDO9uAkyMGmMYS
	 1IAn07r9/TXflJ2TDN9E2wyB9ZBS1gq4fgEQ6S5ZYM5hsFUjXxHTjgq0hMiccR3cdOUqm
	 6Qck9VrOehXgdso0YOeSPrVis85VlPpquuScoIKKz37sx8tKablU2pvo6QA6TIr0eVWcA
	 M7PrJYrKFrMekmUKR+c9N+CJwPANZqwZdLC04KTFarRCshseGmcWyhoPjRzV8zxRufA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAS3Vp0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2601606A31A
	for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 10:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAS3Vp0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937AB1F0092B;
	Thu, 10 Dec 2026 10:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796900086;
	bh=i6zkJIfYgpFhOBCldtawUfaCGlbdMB9pKa408jyD6NQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GAS3Vp0FwFjtvuGQlvK1jkK4iBHkZaHm7IhXntXe7rEt1zAOIYwO0QZP+OGfbTfsm
	 uAip7J2cFvA8NaqqNd4hdWAbWUtMVFaAn4WMvwBrlDAnJZkxot8FkKdxfbAXtZUocc
	 F0UryW083KAJtO6g05T6bm3QkM8XPNuIDgT7BQkSmxSg9Zjm8MnYbXP5wcHQpqpQjS
	 6dJ8qV2fSfthQrbR3VPagk0QnqQ0nzruybz+Aw6502mCvEgY8MOb3AytDSaSzyG4go
	 Ez+J0/0yRDku1/W7yUpcToE9JW4st/vBrRa6g8XiEAzNNFqPVZlaxR5Dmxp7KkK4cQ
	 R/2+DaCbfo4dg==
Message-ID: <sashiko-outbox-260851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] leds: Refuse sysfs writes and trigger attach
 during LED unregistration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Ambrozewicz" <aambrozewicz@nvidia.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
References: <20261210-leds-unregister-v2-0-aambrozewicz@nvidia.com>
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
Date: Thu, 10 Dec 2026 10:54:46 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 2, 4, and 5: no issues found.
- Patch 3 ("leds: multicolor: Adopt guard() for mutex"): 1 potential
  issue (1 Low)
- Patch 6 ("leds: multicolor: Update brightness when reading mul..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-leds-unreg=
ister-v2-0-aambrozewicz@nvidia.com
