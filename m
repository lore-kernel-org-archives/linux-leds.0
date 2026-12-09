Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836292;
	b=U4ed7E/8dP5k/oR64yKiAFbMAg+SH0rxE9uy4riR41XCuu8EUH2STlBivKy44odYv8QP
	 GeAAijhwMs4YDvXC/510UosXaObBm19tVxAmA9IjcPh4pERs0oxNUf2veFeBOtZN3NIE9
	 E4jFM9bNwLm984QXP9uILlGLNjuYLxRcnbUeILyAJjRQ5QqxiIO3CRWzi3PXib9H75NS1
	 6Vv9YYGSaHs2YTGgzKqu0W4YY9PHwB584qMden/APM3gtaQ8EfsMHnRv2wRuLdmvLAP/x
	 3vKqt6DD4UAaHDz4yE7pwyslrYyed7c94xXH7VQaw4i78pk3db5lXN1MxsIFLO87cnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836292;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=jR1N5T+CSWMBievcKAxPtvFOJtBqhQMAd6B3DahyPHs=;
	b=HnF3cB6L08bvr0DHYMsK4c/WVfv7I61oWAWsoqhROMvj+g37uXDEEJY7S+5WwmjReRip
	 pxMJda9EtnAF4c4gAgoHuZhXOFMTkXJ6HCecKmn4MykaBtL1H435rbFntekYnQahgEJDn
	 O0E9i1aAmLc/K85C9ojMbOyoLeZPvrRhoc9uNo4Cj8Oa4pAQ9d8UDno9lynkaW3jjSdyG
	 lf/JiLmkKOkS2JXwadgj9YVVpvFRU3svmeGzC/jYvwiO97qIv1A4ui3gnETQov/vr/7YC
	 8lxDOIUro9zo36bFtBvaTioQNyrWI5jtAqDXC08IWZYnqVINaTAwDkcum6Q7V0d9dAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V1ZRJG/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D0C606A31D;
	Wed,  9 Dec 2026 17:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1ZRJG/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 658E21F0092B;
	Wed,  9 Dec 2026 17:11:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836292;
	bh=jR1N5T+CSWMBievcKAxPtvFOJtBqhQMAd6B3DahyPHs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=V1ZRJG/RH7siTQepftmiKfE/QPDyybpziQVixaRWW4b3EJk1J7Or2kKeHbvPzsU/N
	 lQlnPR4W74LJwsMW5EbOC18sx8597W4ZK1YQx47CjaE9piUznd9Ln0I/Yp+srr8urt
	 wodPrns+MD7pdkCrjRR4fmN1pBWtSZGY7PDASF9SLPH57E/tcTD5J2FbqWp6bZ0jNj
	 9zENb7Q0T4vWplegBqnas/709h/av6CwI5tOXgQv+FMXDEacokcV5uMtOCJxG9LiOw
	 IK5bcbJClS+3o1Gdz5yPz4LKTangxKoZPMsBZWndk9c78OWl94jHLqekuRrc6xZw7W
	 f8fubYt0AVFuw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: pavel@kernel.org, griffin@kroah.com, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130125120.76022-1-hppiscas@163.com>
References: <20261130125120.76022-1-hppiscas@163.com>
Subject: Re: (subset) [PATCH] leds: lm3697: select REGMAP_I2C
Message-Id: <179683628969.2585.4237110840179345632.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:11:29 +0000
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

On Mon, 30 Nov 2026 20:51:20 +0800, Pengpeng Hou wrote:
> leds-lm3697.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but LEDS_LM3697 does not select REGMAP_I2C.
> The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
> 
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] leds: lm3697: select REGMAP_I2C
      https://git.kernel.org/lee/leds/c/e7ece879bce0

--
Lee Jones [李琼斯]

