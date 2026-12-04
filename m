Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365581;
	b=vAaeam6AlTmXrpYTneEVPyIz1McZWyFByaZfFDGhqu/yqzDFzayod3VapsBjd7d0D2C8
	 2Atld2ew9YVffWMLBDXrOYN3zNLJ6JuYOqqO2iCmGsyiNle9v6jv6y3Ty4YQoQCwKIGFV
	 tWi3hhk9DcAnNjDIAcoP/lt8IgXjuDmzHS2mpA/1tn7NcMBwz3hotNGW7VsxzhLkiP4AE
	 uczTmtDJP/Ht64yMloVHwD1jmABz2Br7/OnUVKHpoFjl1Rn2oFPuKDs2yUfcAnr128xQi
	 fZh9Ems78CBfUajERdY3LnfoVJoy7HxW6H9ZefFlA01lQojoew4YjEDunLU6JG5SweA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365581;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/tuyFbZSovcKQXEok45RWglnWzvAWq6O8uImH/hJc6Y=;
	b=Zi72uoJxzPTy10UDPkElmYvANmbByGbHZLls4xjNADiAsLSWbrQ/28adFf7YEPqw/usZ
	 9+FCVYiLz2SLabjd8zceCWH0ughW6VSPsu+hWRFDxTMfFIw22xLPW/IMYYpQ1g0G+vUdU
	 lDE4M6mwDXuPKoyu/ZWFddzRADraeM4eJdX/8NEIEMHgI1MdAIijwcZ34cIUNGW0pRKBg
	 lLo3jScZ2EKvq6IC4i1vUpoyBl1ljsyJd+ELFh2ziR9gddEvVIpAwFy8OqDVUlpKc07tH
	 rZopqYz+jH3v/S1Q3vSmHPzAkx3obi/ePqCpV+9RfJk9PZaqOBM6MwAI5tjSVG1l4Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzWHE1D9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3711E606A32C;
	Fri,  4 Dec 2026 06:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzWHE1D9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D46AD1F00935;
	Fri,  4 Dec 2026 06:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796365581;
	bh=/tuyFbZSovcKQXEok45RWglnWzvAWq6O8uImH/hJc6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SzWHE1D9ewitIhzyEyCpd7KTi+YU7LepxWWcC8gpar09XuJnFRinMDxn/ymOYPBfW
	 NXWsQFuuUgY8hkFvOiYaJhl0vXkW9TY9MjdDuoUGAK+Wi5BkLPIzpS37CE9TMqFxdX
	 ziyLVFy2sCJpf9JJOFMBxBFG76jig7W0qYIDxRW+AcAcZ+n4A8wxHW+p9rj2UA91Gk
	 Yjf4oZbAdtmxVuIP2d7xyyhGftF2oTPNtJtdxZAVwH7+NI4on1IPv/tIWE7tQkfwxo
	 czYvPOOJWe9gxyrV4gQqxKjwUSXCKUZCKmnwuCfJ7KG1+6LPHpctpbePPUKxUg6yeb
	 MWzXwfnoj6cJw==
Message-ID: <sashiko-outbox-249211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/4] mfd: aat2870: Convert to use OF bindings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org, mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:26:20 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("dt-bindings: leds: Document Skyworks AAT2870"): 1 potential
  issue (1 Low)
- Patch 3 ("mfd: aat2870: Convert to use OF bindings"): 2 potential
  issues (1 Medium, 1 Low)
- Patch 4 ("mfd: aat2870: Add support for VIN and IN-LDO power s..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204060605.2068=
8-1-clamor95@gmail.com
