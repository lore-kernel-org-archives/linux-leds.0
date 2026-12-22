Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946509;
	b=iz8yBb6Ry7q/1OjnC1PJ/KdQDaAWCD5t/EcDmT4INOWOMaavpFng0wSdxiN85pJ307+a
	 e7GKRkJBJ3KxcTNIve5BMrepQiSQWjM3r3cJ4Ybl+KdUctu9T2lWJ247SnFXCCi+brNf9
	 QUz1NJqqeVudf58P7DSwFAo/GlsYLtgsfjQ+beKYVyVEL4GA1tp6wCuxAAbUrIRzBcBPp
	 v9sr9np4WmqwLX1c3FWxqb8oE11zEnHqvgZAffO8+hOAWK+Nimon1qfbgKz3BhzHa73NN
	 /ckI06E0PGjpucZf1dteFeYttXGCRhwF0qRFonmwy5SNYn7utGotXbtVTR25gC5MhxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946509;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7yLHMT9fFeb9vt1k96efPF3x7CPIYQCNpyuQOw99kms=;
	b=V6L6BKy+Me11jOXps172XuEzmFprsDpKM0vk+HJqdexMJOpBBwfisadaxNvy83FqlCaq
	 iQt4aMObVVgn4jRNoWL+59DVVvnlC632pqPCPKiNHu6Twa+fcPwhOpnEuxWurWUsnASn9
	 RtiFRwMi1qLyveXKgy8uh3nn4ufpsNIewYY9soxLbBr+5Gqd4gDtlV1XfRMkJ82hf7X1O
	 QsWR/twvn3Dg5fFXdUBpukyKn8ZQUf4jLw0IynyQfoZqiK765G0mzKIyvecmkwcNs8lYd
	 TtsKaZQgCKMHIyOwoEbYU90yMS8JMXgq4zKOd+yfmmubkwglxgR10i4llj/U6I/Rgmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvOf6G3p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0B3606A339
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 13:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvOf6G3p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17F2F1F008B3;
	Tue, 22 Dec 2026 13:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946509;
	bh=7yLHMT9fFeb9vt1k96efPF3x7CPIYQCNpyuQOw99kms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fvOf6G3pcSaR49hZhjBD1tMcMnNrAEUIsAcv0np6myxj8lkePkYBLnI3xO8235O9z
	 vPOdsjJe8ktIE37TFbix1pzuWIks5bFfzc9nRkoN6y5P9XjQwIAkM3cMGartQfMUlN
	 oWg/Oah4MvsIPs4QYMDsXOKXi8V3O3s9xYLpU+TZaQqp8sga1jpvgVWfrU0k6qPdPN
	 4aWXYcrzWpdHUWTlNaVoRtbXvDti9Crzwdvi6F6ytpt0KZLvuWDZFCV/HNp6vhrXih
	 fhcejY7L5zG6Prxtn4JdvI4gTo4/R88YMyaKG6wsBKedCreLAcfYJINt6MzNX7mDlx
	 5zUVavd/MPyRA==
Message-ID: <sashiko-outbox-284401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] dt-bindings: leds: issi,is31fl32xx: Convert to
 DT schema and document missing features
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261222132506.337248-1-jerrysteve1101@gmail.com>
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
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
Date: Tue, 22 Dec 2026 13:35:08 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("dt-bindings: leds: issi,is31fl32xx: convert to DT sc..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222132506.3372=
48-1-jerrysteve1101@gmail.com
