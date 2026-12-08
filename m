Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756733;
	b=tAzbrKax8I5GCHT8rvIfzxtH8lSM6UZ2rVvQ6sSwLc/+sQPx+HtiUj7I7UezoYG7x9cs
	 FiUVzqWI9NhKb2NGuymhMKiAYFsYoTPhQIwt8RefHXnjpgvLp+B+iPMRh1oH7nufZnq8W
	 cnMas8BzYZ71SESevuv4B9bKWFTAmyc4Fh7AyRmxrMEUrRJMrWVI/2e1nzIjvRKKcIdQC
	 AdhJpx0c1uhZO5gtBXiqSh5Cj0BgCmn/ysyZnWP4b6fo2JS/UJ2o0KDW8SBw79/Uud0EK
	 1bzE7zpICE/+PaWhqmMwBlzzAJnJq9pHju6YSMsU8UklmGFHeneBM0jW51M2g7rjnpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756733;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=UWl6FuvtfhV2EtgmCCuxHrpF+2LXIzcTgCsImal3Ka0=;
	b=rD7ZvVIXJEtJq5OtvBdxQvgfGrtBN5NzqgGiuqbLNrRqevKcGbl9o5tpeTG7i0oUP5pF
	 RQcEKpzxr4viLwzYtb8b5+sJAbzdc+SlfKciNmQZj8qUw74LQI1PGtYEXFRG1WrJNcaGL
	 HyNbvDa+uu32dWWtqCp8AYHnRug4+PUvBN6NTSIMaFZ8aUHOxV3v3vqhjQHWi0F2crQ8a
	 MKYkcIpk9ZFk9aoxu0EWSJfXyfzuTPisYGSiIu5J4uMZ5Bol/UzV5XABdPUjjo+gmBk7K
	 BAUOY3nf6pNPhOrCf5qVDZHXt0JpXRyp8npFxVqsJKcBy1c6/eOqeL2tAw8YKjNb2Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3TIeciv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D875C606A31D;
	Tue,  8 Dec 2026 19:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3TIeciv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6176B1F0092B;
	Tue,  8 Dec 2026 19:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756733;
	bh=UWl6FuvtfhV2EtgmCCuxHrpF+2LXIzcTgCsImal3Ka0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=P3TIecivwXXytoSa1+MOBl28+99K8r4fkPwqLWBijxkkPyGgGFwhTpcOmJeVUNneY
	 J83HzqJdtLWCBql/BdmRMppBBr0QZkd5gnwSIdliP8vWM34Yy1l64oXfZ460sZR2yt
	 mRZxvVPNjexn+YgI7hbX8y9ZqRElCSoFoa2YcQnAPbNRxdMmiNurO++tNOkVkkt3DP
	 fnNsNKy1NYvSKJe702XE1qnhLk/HFin8F63lCeTuJx0yX0+fOxuv9L18ZmkUtDfUpE
	 jsexRunQvDkEbmKLF3DeZWiBgTVNppxrPsrhf4/OY/c1nx8CAcPmw/5mxNbF4Lv9fW
	 JShGztaL8vNiQ==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Cong Nguyen <congnt264@gmail.com>
Cc: Luca Weiss <luca@lucaweiss.eu>, Markus Elfring <Markus.Elfring@web.de>, 
 linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261127071831.136694-1-congnt264@gmail.com>
References: <20261127071831.136694-1-congnt264@gmail.com>
Subject: Re: (subset) [PATCH v3] leds: sgm3140: Put the child node
 reference on success
Message-Id: <179675673041.70754.12062844958849765424.b4-ty@b4>
Date: Tue, 08 Dec 2026 19:05:30 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Fri, 27 Nov 2026 14:18:31 +0700, Cong Nguyen wrote:
> sgm3140_probe() gets the LED child node with device_get_next_child_node(),
> which returns it with its reference count raised. The error path puts the
> reference, but a successful probe returns before reaching that code, so the
> reference is never dropped. The v4l2 flash sub-device takes its own
> reference on the node, and the LED class device only stores the pointer,
> so nothing else needs the probe's reference after probe returns.
> 
> [...]

Applied, thanks!

[1/1] leds: sgm3140: Put the child node reference on success
      https://git.kernel.org/lee/leds/c/b59f5b4ad729

--
Lee Jones [李琼斯]

