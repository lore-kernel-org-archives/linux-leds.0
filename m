Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715888;
	b=vem2F4L+OCRKOvkMkFV2nWG6h0JJhc862pJhtXD8tSH1VhZAs9RGGDmYwtZwxAA+Hqag
	 f3ZVTxgy4JXmxFyi6v5HUfwSnjba8qtmXZfFegD5MEPsYtup0Xsw8YcVVRcmKyCNOD7A6
	 k/gD4biBQ/TzxzvOXaFEnj3FvfjKLMt5M+wQylP/F37/Cj2rsdKRXhtu4XQCby456UJIT
	 p+pJkuwdz0wO7rnKPgoxIGVPaTt9WVo6ftivsDpE/RxnH3eQK5mJ02P356VrdwPKVyArD
	 22sZMr4K/aR6wmisBvHDeWct/O2qZamfRMQba6JudQl6W6d0CyKHfpKLEjKW4lKVwsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MPwf+q3O5pDETsaCZCxsTCIw+4Soh6nBrXOWeZkBUq4=;
	b=zG7k86IoaN+uAZChkjVAlOX3yJqPdNL0nQ3Fy4YPlWpt1ASms1Xn27rK3kFFg0Co63IT
	 bdHTQ40hgCQBm7P8IWP86xzNTH9+pndnO53walIibrpg5corxJHjwZ2ERAiw7cr3WAqnv
	 vDhzBT7Nx0Gk5b89VsUE0X8pv131XeDGnNn7EMcACYwRGJeFy3vUuuj9MBfEWpCRK1f+6
	 JEjtZyUK+ke2dxULwcvL78lWNxAbGepsSltFRJbaxP1vYgerc5H2hi+/G3cnP/1y0YPmr
	 KTuCelHcpW9NMPdnTkYDSJ/XaQeGvvCV8V2P5gjB0q8UAJ6OOz/hKKEnIKhxh0myOLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4GeX9BZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6CC606A68A
	for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 11:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4GeX9BZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49D51F000DA;
	Thu, 31 Dec 2026 11:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798715888;
	bh=MPwf+q3O5pDETsaCZCxsTCIw+4Soh6nBrXOWeZkBUq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y4GeX9BZ4mjHcii3ugs0M5HbQPXzfU0l2Ho+Hnj3RzEcp6pgRDvRn642E6l6yKziV
	 zaispeL3CYxr9ciPJFGE5lgGpGFe6nnE/V2JGBZrtjd1QwaAgJbsDQnI+oSUSp4nfC
	 lth1nH9hQ6uVaaC/7eIXX8ZWrfRz8quqZI+/k8FmM0/K/XhswTlqexdys1gMbvLVOw
	 yJy4fme270rf0ZLy7vOWfVE4xqfr5rJ7PzFXaNl0C1eoXZIVof5NPVoi0a84emgq8N
	 h2omURtw9KFOwDriHaAPwHLYk4s2wLyIDlLGUSm5a37scWTfHIlDVOtqBOuGMAjk5V
	 ZaiynrQydnQGQ==
Message-ID: <sashiko-outbox-293898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/5] arm64: dts: qcom: Add OPPO CKB01 (SoftBank Air
 Terminal 5)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bai Yunquan" <liaic@outlook.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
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
Date: Thu, 31 Dec 2026 11:18:07 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("arm64: dts: qcom: Add OPPO CKB01 board support"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/BL4PR22MB595822D155=
C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com
