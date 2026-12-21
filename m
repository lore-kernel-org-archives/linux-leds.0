Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814318;
	b=YznT/gHSrs2bjhde/ndSnlmZm+pwceDaQ0l7NrMWPf+86iQHKM2eNA9rE7pFFWRN8WDw
	 1aaH7MOGrF8rsMfs2k4U9haK9UgkliN5yLDanggUNcE+EvjNiDfgqI2K2d2idvK+Fzr1F
	 fhsiwdkKCg4xnP5FZrldvCIcfnlB3EnamthD7kdcl2CT+Hdc5qO0bRkRiI4Xo53K3FHf+
	 B9NnYAhV9c0JaHBizeMRVvb2HxckAYu6LaIbx88roWWVWkdGxhja8Hye/Fs8oDCMSvq0x
	 +UdbUyRk+6yTlTPOcXFU90rBcRyNRz9gnzWx4wjcuKG0a7k2ACHvjdKQW47e3IpOgoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nFViOqDWUqXr2XVTyPDRmkRyW6cinUL9V+2EIzBLgsA=;
	b=W8Eaa8Qh+uMDtZyklyc2JXNWUB7pxEXUz/opFw9PUgYdgJxdtxGYX1cYZozyg/azS8Q4
	 WYCkPSY6hYDQq7PNyonQH2Wg085BAkCJ4SAMiTdxyr5MPFeby5PJddfhIDDHIo5X/wrz7
	 wmHRaR943sB88QFGdlebzIpM5uDlpwdmrR2VxtI++hDp70YfY9rHKqIXi3aZ8kAEwqMP+
	 raSE/tmieZMUKYiFU7s4Hx2kYTh12QpFjYxwRCEUGHskv8JOql7R23hcjIqfDs63/kGJW
	 akUCQ+cAT1FiTrEutycTVrGzB7wkcK20D0YgRNwPVFCtxSXxTnCZqcaxjpQNatWnf5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i39ZnhuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFC0606A31A;
	Mon, 21 Dec 2026 00:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i39ZnhuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C333C1F000D9;
	Mon, 21 Dec 2026 00:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814318;
	bh=nFViOqDWUqXr2XVTyPDRmkRyW6cinUL9V+2EIzBLgsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i39ZnhuNfCMzmRoSOvNQ6datZiLaOZ10AUE61P9VgLg5PnWU7blNYPBFiAXjXTM8/
	 fymK4yiNxsfJauq1/LUzs6l42RkyeO3Yvnb6GsjPmqJVZpVbI7CbILrcbUlvX06W8q
	 utkVlR1sH+C8r41NUkOup4Y/uL9p4YjhC+UH7wbNuJEghhWX8idVUxMB69KJzb1zI2
	 IDmbdydV5tWevD+FhIZta3S/EFMzrPdzUhiRJSUBAhVtrO5g9b6GE33JbhQqeE5CuN
	 WRoFUZDHqVy9PhnHmxFLQeqsrpm5KQP6Ruclnwe9IPJEzRANrFuxKec9SulqDIZaFo
	 we75AeKfmB54w==
Message-ID: <sashiko-outbox-280793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] mfd: regulator: Add Samsung S2MPB02 companion
 PMIC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-leds@vger.kernel.org, mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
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
Date: Mon, 21 Dec 2026 00:51:56 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("mfd: sec: Add support for Samsung S2MPB02"): 1 potential
  issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-regulator-=
s2mpb02-v3-0-98160fd7eabf@gmail.com
