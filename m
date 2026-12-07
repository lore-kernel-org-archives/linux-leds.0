Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656353;
	b=NmiBs+TpT7nWGlajF2XRJvZCadzXRmUwF4YyX73vibYh/FJgmKZeffj9ySu7T+78W5Xc
	 UD8Qlq3jli3J6cYTjFGl60kOFyM2sg9FsAi7lrXqHUUjNzclDguV3F4Hl028ocZzYsAwf
	 UPJ6p4cYZra7paozpwQfJownBrpwaB50PkMBJMEdPDH+Wd0pqKdSqslDAPbKvJO3fQOAq
	 m6Z2IGg3TmwIW8MbhtstV8dhp9ImnxZmHDYNgB7G0UM9UjsxvlXDMnPTJbS84bSx6yX71
	 pX6gTHeh7Day6xcCWh2uti+nAe05pqlef2MLD9qoj+a96VHuZiUyTxm4s1aP1h/poVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Lw+TlkB9PTunprXuJnUODfkPIOx0/JGNouis2yOQ6Y8=;
	b=0MTfznx8BrrqnXTzeN1iWlIXf5fRm4z30WnWlLCb7kGbD7XRom/1lpV9InqRyv3bRPr9
	 ZM+SuUWO1K+lsFpuIZWV5zOXpCPgzizn+t2K3czSZ42pnnoefx9/DaudqXYQFtbJ/Gxa0
	 O0zurd7EtFaV6Mds/LgdDq6kJjSlLe2dYM6/paARs2KPXofYQj8MpSIIE3K+corq/hGb5
	 Ip/8F94ZfLKhAAz2GO6s7jE08Amg+GMZ4pVOEEWKYfedvoSVggI5Ssy6dUKc8316LH5nJ
	 XOVjb9r4n8i9jWrmhKfCcelnw6D6sYP9tOVCxrZkWLUv8n0fy9xvF8liUhEsypRFwQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msDxL+tH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFCA606A69A
	for <linux-leds@vger.kernel.org>; Mon,  7 Dec 2026 15:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msDxL+tH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E86E01F00A18;
	Mon,  7 Dec 2026 15:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656353;
	bh=Lw+TlkB9PTunprXuJnUODfkPIOx0/JGNouis2yOQ6Y8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=msDxL+tHCdw+d74NQ1lxzi7wtHueeyu+NlIKPj3zKbRgFQ1yta+Q0wFSJRwHJDo19
	 0ThvzqnEKM8If0eYiu28kmRNTjguqvr8xAmamA6pcV1GJpWphlPnmqwUECPK0PbcDA
	 IG0CrLFCEjSL8QSKvLVo7hXzEqoOBPRduYfy//gTsh9Ve3EMFp239Jua9TPWsGpaJC
	 OVULAvqCDonvpz3T4LAxlF30qVcePweVVpvDPBLGv1vaYxzJdbl44IrfH2SexfOcwU
	 lzcirpoX+oF+futcKuO+/N0QTQQfVyhp5J1zgDvhoM3bIcv1fgDIusAe4M3gM9b/r1
	 uY6dEBFCGTjFg==
Message-ID: <sashiko-outbox-254324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] leds: Refuse sysfs writes and trigger attach during
 LED unregistration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Ambrozewicz" <aambrozewicz@nvidia.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
 <20260709103011.60FE51F000E9@smtp.kernel.org>
 <20260723112813.GA3363113@google.com>
 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:12:32 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("leds: class: Refuse sysfs writes once unregistration..."): 1
  potential issue (1 Low)
- Patch 3 ("leds: trigger: Do not attach a trigger to an LED bei..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-leds-unreg=
ister-v1-0-aambrozewicz@nvidia.com
