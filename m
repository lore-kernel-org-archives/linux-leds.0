Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325490;
	b=KcIdebKFD0+ELaolTKwo1QeHMU4EDfLQ0zG3XgyNyqbWRXo/T8IU8N/dgA3OSoZ5MxUD
	 qkBu6Gc0OCUOnHOFAOPj/Y+bHdkAxe6oXrvn6OxT7/Y5oINa04cytCQLsB4+TnLMqTqxz
	 6c0GNxrxwWiVWJ9B0/h2yCX7WpTm/yIr1+qw5aDd0yhbL4pjb8+wIsehFH4ctmIb5XNT0
	 wrAdCvvcRRlQXfRZpis6fdnoZcNQyIfJKlSvlGfQT3DMUxx5KlsXRpPW56cst++7FVg0t
	 QKSnsLpIM6KTSexu/CqpdfqPiX+i2Dv8Qq1gPRSjEj3Yum31psXfFZBtDYah3Av4PoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LQxJSOj9kQfoa5UuJAjpg4jL9fhRXbS6f7MtSwteI84=;
	b=fkxsi2LSjwNISR3+60VCtocAruRQ+dtx3F7GvRX3DoL5aQpDGuw6yA5Y1k9DG7iVaBUC
	 hlRkA1YbwhS/8fEsBbL+6KH9rHEZpaygLLgwOIpEIzsFBMxFCgvBSugNgm79OXuB9fi37
	 hwAI49XfPy7xLapWYbvD4ssAkAyYxUo6AwdT9iviCL03zd0BkTZ/PdgwUtsheqsRFciio
	 fva6qGJBCNDb737ZRC/mq7wa61nYsl0i1Egepvv3KVBXb0JRVF1SaDNqk4B/YRQV7dyGp
	 EBXWr27Qah9XKYdDH1lfXm5FdN6eiQtQYV+qLvOXa8VGmjBPBZBLirWXDE4GINTA0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjaNcNDd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79308606A332
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 09:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjaNcNDd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0915D1F01564;
	Tue, 15 Dec 2026 09:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325490;
	bh=LQxJSOj9kQfoa5UuJAjpg4jL9fhRXbS6f7MtSwteI84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NjaNcNDd7MH06/6WADgPP6VcfgerbMvZmWkY+HbLiOjaEilUx6IBTuTKCWK1GeZDO
	 NI5eHKWGQUgG4gnm3iBK7LvEnW8WiDkqX/XGZv6oxvWx60dtYBEF6ynz1Pr8tlMxCq
	 6SQq7sfacs+w/RXbYdfwl+6NrrWDjujiRxgZy9n5t9MdJjF1D7ziopoQAWEzZnBrQe
	 Az+ZdyM4sy2znmd/7ssVvPT1BIjCeAh58iuSntq3evjTottw04ZWm87L/jFh8fmPFj
	 jl13WfmdgxF+Rp/HWJ4jfTva75jX8aLE4wmtTDChneleX6GYpSS4tHXuSwYaMonLET
	 Gwh47nWmbN/BQ==
Message-ID: <sashiko-outbox-270271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] leds: Add StarFive JHB100 heartbeat LED driver
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261215085612.4260-1-lianfeng.ouyang@starfivetech.com>
References: <20261215085612.4260-1-lianfeng.ouyang@starfivetech.com>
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
Date: Tue, 15 Dec 2026 09:04:49 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("leds: Add StarFive JHB100 heartbeat LED driver"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215085612.4260=
-1-lianfeng.ouyang@starfivetech.com
