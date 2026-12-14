Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222184;
	b=5h7DaB8aWOcEbT3qEIYFKToyqUyAHngdK8abxNKq5f6Bu4JSvZvuvuAx3UVtvWoYF2ap
	 cXbW/IbBDtznleOVyTmRpDVBNSIS4Ddt/5TMrM5PkzZNttjQzRJfNLkGV4sVdNL9wfsBV
	 4x8Gh1iAy4DoTxz5c0LZi0EfJaLqOZjRlaSLELIIkpEo8Ww7HzOyjVJe+Mot4i/c8j7ca
	 fKP/cTuaRxVKKm0DTS5i6Fq2M4tMWKO4gKgxlmulkcgZtz7Btpupb19U7epSmQKqxiPph
	 JGymPoHhFYibyWEIXGboCasU8gF8izQy0mo7FFSMJwchSQjm/Rz/ZO07HZ0riiese8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DuOnPkNYHtS34BlnyPV1vvIV+J4reLYH03MIAfXiZ24=;
	b=NbilWfyU71oAqsYAjFDPmsa+re5CmsfDQHoe22AJV1c7aJ55Ij7odqIX8fbK+VMzbJZp
	 UprN2o1Yx/2D0wVsEKfJsVLoOz/r4/fZhT+DfnxHRAU6CKv5NUTdJFm4LQZGiXoJWvg6/
	 TggmK3sqF46l/ZnoqiaStE3HkhjkxujPrQf3lnhjztvMgACD6VEokkNbWglHiGF2nUoww
	 dplRHC5VSUDQD++GkL9WWndyrEWgx+IZEqZMcB2Hn+EMCPgjYDWb7lcfNnfCwSt9PcBtT
	 l5eHkYNk8sQ94L2eudZyQF1umEqpUClCYPXJSLmUr2+qZxouj1nct9YjMthGy1MEpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcII3ko+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E8F606A31D
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 04:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcII3ko+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD871F01564;
	Mon, 14 Dec 2026 04:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222184;
	bh=DuOnPkNYHtS34BlnyPV1vvIV+J4reLYH03MIAfXiZ24=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jcII3ko+fp44aTjeYNA4yKnhMOc8qqiJcLlcHZTf8TrHHCU48Yeu9otqiS7pw5Xt0
	 3Z9tAAe9E/1BT+hq8n3sBlKCJwW8ttk+PYvIJCgXG3vjmhoDZKvI6AXZZWT9/VWmOn
	 L5ojRJuCTAmmWaT8creKV+HFMvG2z1JnfGoB7sx4xGKU6VTDe9ppiBU+iFxviyJfC8
	 DsjgO+SEKU3p6/xIOBoqTczCd3IMkIEzD/zWgpi5iXPH478e5dOjsFen7V9u11uViG
	 Lkhyeu8MdxzlvpoIkWR7Yx0Rdws9T8JZf6EKamZiwjP0NeXwTy8MPC4MxlR5JXKqos
	 8yJmYjIqB+ncw==
Message-ID: <sashiko-outbox-267791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] ASoC: rt712-sdca: register mute and mic mute
 LEDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Chiu" <chris.chiu@canonical.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261214040340.3048851-1-chris.chiu@canonical.com>
References: <20261214040340.3048851-1-chris.chiu@canonical.com>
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
Date: Mon, 14 Dec 2026 04:23:02 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("ASoC: rt712-sdca: register mute and mic mute LEDs"): 11
  potential issues (7 Medium, 4 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214040340.3048=
851-1-chris.chiu@canonical.com
