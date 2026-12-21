Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860244;
	b=AqURggljNrmVVqjf90OBF/2JK8XigQTO25zgKq78IgiTlxuqTnoKe0ms68Ke47i9nAis
	 twg6zFCgN5Uvn9FtxhPIzwq2pcDbrdzWPgmTQ2mhdPNWQUA0SkbP52mlRIVKR+8D3BP9Z
	 sVJtnNAq8WX+rLkJjz+ADec9uKRN0XXMVgxcRlaWZb99wGvEZxF1TO9Yu9jL1B+71LEFT
	 E//1ooB5LnNdTuGeMqtOZEirrtaepqgGGN+8bO1hb9I4D4+B2XsRObRPp1CDiD1kbDWAu
	 EKCz4h0+wzaXk2rV/AksbeMfhLRkW59X0uOK9lC0NbcQPYsXkh1IvqkKwGy4Lgszs4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860244;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KscXRKs0UcjdX9y2GST8lAn/QY0RKIGf5CLg+YpTbUM=;
	b=e8+bgULFEjtVL1wqkF/0S9CMV1Fc2aAvQPxm5GhACYx800Wo9xsgk73wKUP8yEkEE4Qq
	 bP8pGUN6mKMtRYzk5Rf8fkmDyKyj2ixrvpIG0XaloDDh5y+/+l7gxBBKsQIU4dYxb03sM
	 zGq04wN80p/juuF4VfnjgdCJ7yIEvNhBjzfY5VRGZ6sRI7l/tUwTR6wdUUxwNR/qmEisI
	 Fh6+RbZ4RVC/cqNeioDHEpKlC+zcX6KQDW/uIMEteEyY5qtp0PLKMmq1EmAvTXbPDzjnn
	 Zx0eWRz7HzHwITpwnBI8P+vgl61s3gaeNd4o70VRkDAqbS05mtXAYGdVtAPwnfFBZhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByBYeF+e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA25B606A6A7;
	Mon, 21 Dec 2026 13:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByBYeF+e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93B711F000D9;
	Mon, 21 Dec 2026 13:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860243;
	bh=KscXRKs0UcjdX9y2GST8lAn/QY0RKIGf5CLg+YpTbUM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ByBYeF+egXRaI/6Q3k99YT1lHRh8SrXVzD8vrK1DQthHLeC9dZTj3WBPnvZY4dkFi
	 bAa466mPeTZTnvtouObHfwEckiJhLL8/+k9Pl0GhEvLmlGaGa83zUMjle/mx97gl66
	 Z8eVNHfCzFDkPlCLBZqqmygCJyZhIH2/Ug4RwHokWVVq0Z5qVyHhxj9H68r/2PAugv
	 IalQYmJbfjsmyEP9ks3mEMlWv22rsUGCIbZNIASPTmpI0r1i1UaExitYmBa0ZmZpkr
	 RukwEzWb8ufehT0XbcvTzgQAzlhM2sdQlYh97d6+kGjRl54qqGqv9aTElPt3jq3eMQ
	 Z4cJcinquW07w==
Message-ID: <sashiko-outbox-281715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] mfd: regulator: Add Samsung S2MPB02 companion
 PMIC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-leds@vger.kernel.org, mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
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
Date: Mon, 21 Dec 2026 13:37:23 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2 and 4: no issues found.
- Patch 1 ("mfd: sec: Skip IRQ handling during sleep without an..."): 1
  potential issue (1 Low)
- Patch 3 ("mfd: sec: Add support for Samsung S2MPB02"): 2 potential
  issues (2 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-regulator-=
s2mpb02-v4-0-23b95da1b2c9@gmail.com
