Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223093;
	b=x52USf7IXS8CMwS/FvuE5LBycYOnRGMOlq6OgXkiIKWQnzlDXMdUh6ebHvwsgqiTJrt8
	 gfa0yqxmPZXQcz///WmjsExYf+TZOHTqE4Q5+Byd2TzrsLNfSw59SFnxS+sjp6k23iNje
	 CRYVAjRuRrP1RRQ0oQBLkpVXGGjGMrkuG4G1A6l1Sll1SVe/P7ab67pMJzOwJPllPtP9r
	 QvJQEFVFa9IMxfaD7Y2mwjOU+10QlSz+b8xBay4wA6ScuhdOrRCdYvgPAlLyZpkyCQHrh
	 IfseDSluuGRcuxT786AxReC/OPehlAUBnXadsQ41vXtAStdLNeI6I7chi13/n8kHM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223093;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LgDs/XDG2nI0LdtouzPAlSk/jNfl7NJ54Ek2KJ0vzWY=;
	b=jqKMMPklaP5QV35eWWjsdf4M/EXIndhvBlnkdXSBn0WMYMN3kcfO0uRGnu9TZui7aZSU
	 TWe38RtTqfj3QeEjssfo1vcnEsZtaGfhWxOP5WqsMjoyqn3+/bcRaaJa2KnCVIPdjobYo
	 oAOobH4htZ+W7tIGjwX4eSDGUa4iMZi8zgVh9u/5KZY9KUMev1t1bE2Qh4Cud8yfgIs77
	 qAjXKBE1+t76eYUOEyx3uFXgB1+/lCxtOl49Oa9DTcF3J0u24u9krHf9HD5FXuphQL2Bk
	 n0auvm05cd0uu5ZtSRlFOmDg2l6iRxgohAewRLdYh0/Ar8VsXwrhzR+BeUU7b1KFgxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UN0d79ou;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BF1606A31A
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 14:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UN0d79ou
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CC71F000C1;
	Wed,  2 Dec 2026 14:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223092;
	bh=LgDs/XDG2nI0LdtouzPAlSk/jNfl7NJ54Ek2KJ0vzWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UN0d79ou8vZ6jkacwm3upXSZKEcRMouRL7G0z8cppuyfe/cC7dPZX3umYdTvZelUZ
	 I7u7K/OHkhoU7u7cgC8lrvj7RHFWtqoKgy89Sd9X2ckRcTJD+z2KO1gdT9Fj+KbWzS
	 DoPxUjUbV73VVqc2gXd2++WXiiknTDC4bXKPpLoYfSxpFYpGhh3sqQ7LAJm1Vzf6Q7
	 uApR1m8yjvCc1dfvGTgC8twtQfyaKQn6W6LB3w+fQOcA6MwJpDlDzoY+eY+vnP0dzZ
	 FXdINq+o/FRlQB5xDvJYzRywu6Yufz26iGFgAYVEBJAMR+s0vkEXiFN9gPIrGuwHgI
	 X/U/kfq0pmAQA==
Message-ID: <sashiko-outbox-246007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 0/3] net: phy: dap8211r: add LED control
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Artem Shimko" <a.shimko.dev@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:51:32 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202144329.3167=
956-1-a.shimko.dev@gmail.com
