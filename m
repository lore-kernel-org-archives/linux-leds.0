Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854172;
	b=bjDoP9INGLGkXkij9xGpVUTVApSgyAjRU+iP+uwddCZe8qnfkTe8MTJ8s2OjuMuPJSeV
	 qytXPoW+bHD+VEN0rlA9zrdefSBUCFsyXbd3BrN+Bha8fGRtnFUbo7EEFSngX0VSGfUBl
	 Jx6BoS2GCdl0qEmR45zBF6q/yg5y5aFC/3/NTvomsu4UQGlL9ebu+uY28FcgC792dyfjn
	 FjaeVVK0ioqYjvSWgnzJ+topAyapoJVGalW14m17qpLVOWbDzbBtLKuDX69pDm4vdVmyA
	 DPRL89yZvt6pYSIGXBhkWAgBJIZt22d6/osFXM/3g4qCktAaFXfwPaCSx4TXlY5BA2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iHQvZJC/c6s6ttPOAmFdN0aIdi2zFGhKHBK8jp7UZG8=;
	b=4NzWSP9hbLs0oB7+Gd3YVXi7sR4s3/GdtzIhHUyDZ68R78GzLeU18Gj8c0AZyXCCFkH7
	 ioAhRsEAu4/mp3GYKBlf/Eqtss2vYlM87HgphN7e7bcbkKdx3LAcTviCN1XV8xGZmKGop
	 kmO5QQVgqf+XScWY7s5eE4M0Yq1qQGJ3iOD6lq2L3iAcZCD2x/mwmnk0UK3AM0ccr02E1
	 fkL6cCezgN/ye+bRdT4Aq5wAc5lK2YSQBw+S/LXotlfQnA37JfGY1yMa60WVzxLT3LdW9
	 7hdArqWB4R5x3zSstpko7WriulrVIorfuLOiWjtiJm4QTF1WQ9vNtDdxTF3E52xxSQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmQ3O9WX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36485606A33C
	for <linux-leds@vger.kernel.org>; Mon, 21 Dec 2026 11:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmQ3O9WX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEEA11F000D9;
	Mon, 21 Dec 2026 11:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854171;
	bh=iHQvZJC/c6s6ttPOAmFdN0aIdi2zFGhKHBK8jp7UZG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JmQ3O9WXFv6zZ0+8qHi60NVPxzSZpq4MgMy0Eof3jnJ/7vwI9ESCE5Jv/vIvW11cp
	 5JPH3QfcEKGvzdObdNgJuTS2Jq7fxTHEHZjjz5aa2PwMnUP5rfMeBjpIdnvWNC3VcS
	 I4fYNqLfrDlqbXpGtoC4k2p20GKMCGrxvjBJwR5k3xoVqB7qnHnjH3D4h5VXCG/z0e
	 iyAMm4hXz5l4PD0Jqz0SVMNWbZuWLj2vq9oE0HH1kcwdTB48cEEREd6SLtZrO205xl
	 2zGszYzQ7oSM1CahR9YlyFmR4vQtmu52fI+HnxcHhElC4hmpaRy0JmAcVfjzHpjkRy
	 Zcd4Vu4K2/gdg==
Message-ID: <sashiko-outbox-281586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] Add support for PMI8950 2-channel SPMI flash LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
References: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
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
Date: Mon, 21 Dec 2026 11:56:11 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 4: no issues found.
- Patch 2 ("leds: flash: leds-qcom-flash: Introduce hardware ope..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 3 ("leds: flash: leds-qcom-flash: Add support for PMI895..."): 8
  potential issues (7 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-pmi8950-fl=
ash-led-v2-0-03eea740e2b6@proton.me
