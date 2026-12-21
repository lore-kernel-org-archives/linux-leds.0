Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850291;
	b=RdYbtsL0keDQBOnmM8ZZbNF3A/GB2LIm2VjKLrjEfHTnVIPAR4C8mMZvYVreW9zQ4W5t
	 Oi2MsDfHq/CrKcT0yagBfzu/8hXzckgOtwx0T0N3NRFzcWSDaI6KPELUCwpGDzrAujGFg
	 iy5HhWy2ZEvM2t8N0Gmr1qvm/WF+zn2QwOkj8S8Nbsn9hR7upqw4gild+buPJqPWdAzet
	 jlQFYMzP3PG4c7DuYeCmudQL3lDbh2q+YSkFqXJW+2o9Pl0UMUazCV/Lbpxzo2WT2ImuC
	 VUdXmbsiiqmP2TOMgVTP2RAaTnHTKJpJVbRITKGb4HXxXARbVG5qLH3quYQO07Jlx3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hVutMsWulHzPML/9qHJWKI44RPlUKJoj83y5iqQ9uR8=;
	b=TYROepxR8A1zI3fr5TRjR7AlUeiGYEeangx/ofbcSs96HZ5cJpJZyjqiLSua41E9tEmq
	 bPGHoz68E9iuB41e0bT4UAAtGhL12THN4p/rWcqHTNCQu7VJjNXiq8JbAy9Cj3pJoGr9C
	 G1BllSLAIdLLeXJv+0k27NDROo4wfA8Lso0ECTaK1GWTRK7mAn5FxP9EDlaYsJ4kjnulU
	 MVnvXyU9sCvpioeW6crSIydSNM7nAJLLpDOP1lnvakhTIJH/maeW799ytM67X1mhbvIQc
	 HyB2/0PjBsazDvGu7LcHOjqY3FD2X928buu+R9SHqgkxQ9gyyhNtdTq/kXiwyBFj+5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAZt1ELQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E0D606A337
	for <linux-leds@vger.kernel.org>; Mon, 21 Dec 2026 10:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAZt1ELQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E10611F000DE;
	Mon, 21 Dec 2026 10:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850291;
	bh=hVutMsWulHzPML/9qHJWKI44RPlUKJoj83y5iqQ9uR8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iAZt1ELQ1dfDBFk3G7/uHVuLH8joqhGykbSQxlX/ICtto//u55c5cZnRvTthV6WOl
	 cc4O3q5jupDRqLn7EMsNs5HD45RBbi0hsAkxOSSzJI2dgVmOJY/I75qIHZZQ4osH3Z
	 VNTSstjfpDmtlzfcE0kwJE84mw3JbHKncTsTQVcAyb1vQN31iggaCoU9MbBUlFtPKH
	 PuiernKUAVq7JH/+JddxqhR1zfHhgrr0NFunxZwjqyRGiYHTaESvIrBMBkZK5vMqHR
	 EnE7gjf82R4XWEb4iytBIgUeRa81ySuAyDJX3FFnOXjbcYwpogAGQHHuCIBnsWpy6z
	 VWah9/OrLKK7Q==
Message-ID: <sashiko-outbox-281505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] Add support for PMI8950 2-channel SPMI flash LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
References: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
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
Date: Mon, 21 Dec 2026 10:51:30 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 4: no issues found.
- Patch 1 ("dt-bindings: leds: qcom,spmi-flash-led: Document PMI..."): 2
  potential issues (2 Low)
- Patch 2 ("leds: flash: leds-qcom-flash: Introduce hardware ope..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 3 ("leds: flash: leds-qcom-flash: Add support for PMI895..."):
  12 potential issues (3 High, 8 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1-3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-pmi8950-fl=
ash-led-v1-0-47b6344ae892@proton.me
