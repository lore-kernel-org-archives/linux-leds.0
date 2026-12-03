Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302235;
	b=l/ijl3Uxy9DWHzWxGkcVp6MVNH37IGBmukngAm8VbxPa1XeHbl4xNI5R65ZQu/o7IKUn
	 39e3GG1C23o9vj/ZocnJ4Y4uUcFyWEbBqTO2sQlExdIcYSTCGHnSF4NBkXpgO/4Aep05p
	 Fy0tLQMWkrD8axyJ8J5X0z1dq+7pEqtdg9/nB+JXlI37A5uZAUsqk+F0K9q4aOtB6JHZw
	 MyxM/TNnpeI5+xXmD6EQMl4aX7otpD9lAg+jTp7xnfZX5Ok2Ld4FKYOUwzei2ax6Mf81n
	 wmiwn+OlOlEgaI0LEaOs/ciewY6ETvs9IAicrsmClhd6QOEn8vYQtId6j1le/V6OOyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tYPWAJdgZ9MSzwKBAdU2wMgPtKEMktYLKGXiR9IjmMU=;
	b=Ui3qeXwxk3w9N6aiwZUlQbuVmCo3yviXvKElSVuhN6VTaWD0TbseYA3Y+YnreUqtD5UN
	 r8JxMzsAPIItSlkytoLGaOEHpilPUci1DPSxrnKOFMuBJ0j6Ul+V8WpucMvw4z3LeNCyX
	 P4Kf40YkCb7qWR0v7WzbWI5PFUDMwyWT72vVJSZQAsKCXffFxqQRazbYYsDUujUj8UnWJ
	 nwDMBKY2yftahVohFareCPXqkZdQp9/298yihN48sO2yYQTTgE50aOMD0Vryx8c+4ekdm
	 LDtk2pd8CrEprbXidCm53MxbLYa++OwJhqS7KtSQL/qnjEEhDqcM1N4LWZ86+yPtb1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPfNb+oy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D44606A334
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 12:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPfNb+oy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB3E1F00893;
	Thu,  3 Dec 2026 12:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302235;
	bh=tYPWAJdgZ9MSzwKBAdU2wMgPtKEMktYLKGXiR9IjmMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HPfNb+oyhbwm02M/4mHKPNEaclCKEK6HxZ2nVaLML7TcAVNTKGbUJIjp2p6o8EnjF
	 R8XjShUJ/eMEFUyWwSmjJADWdNi/1lIBzO5TpDkZOUCCF3O56vvX1gNEej5k74gUHF
	 BLk09uCgxOKDcpdwDJ5K+Ld1ct4QPq7NYPqJZ7SRoqOGEyS3zCFwAIpnPT5qDxLiQj
	 YWP5Il9dpfePlTFqOCBECmek8rOkLsHziqeggWpivF6gmJh++tsdNvnGQw8Elw4uEV
	 S56k/kxtry83Z+B65gliEa2kyaUyaDHoCjWCI/lFZavuORtGjqhPPjW1NGPuYXlAoY
	 zCjvxYK8wO4AA==
Message-ID: <sashiko-outbox-247792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiling Zhu" <kmatzkaczor244@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
References: <20261203120704.41431-1-kmatzkaczor244@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:50:34 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patches 1-3 and 5: no issues found.
- Patch 4 ("platform/x86: thinkpad_acpi: Restore keyboard backli..."): 4
  potential issues (3 Medium, 1 Low)
- Patch 6 ("platform/x86: thinkpad_acpi: Add a keyboard backligh..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 4 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203120704.4143=
1-1-kmatzkaczor244@gmail.com
