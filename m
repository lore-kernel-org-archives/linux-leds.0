Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836247;
	b=mqrbKOkFCcngMF/BBEBmCQCFJFze8/jUfoV+doL8soy2Caj+19Ys/ZWYs4d+qhdGu3Dl
	 E7BqhJ/V3QtWeMJwUExPVxWakIRBU3FEFtxb1qKKopeD9p6grI9c4qQ2n6bbPY4Hwswmg
	 csSbF5WfG+ygR09SMS1p9IcrbKXDmdc/zCrIDEd6kmOqoduUpseDhR3jAxnuU6DcUtnY4
	 Q46zUlj/8BYPKAC3q4209U+YaRc5Phgll/TLiaF4FbXkX4RgEPbBtz61iyyTPLnb5Irbs
	 eXWnwTVYtrMiIaJOGRg5HqhxOaINb210jj3q4n4jC6acVLxJwlrYLJYcpuC++huVs4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836247;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=gUMRvJfmKTgbGaZpQ+pZV2KmVkfqLhABAurAZSc8gXM=;
	b=IB8QMyLOQF9RirlUTtCkG7BVAv1FrKul7mS5JY8hEeeWmVjwGRZW8A72YzgmYB2cbuW1
	 PHO/Fb/OIm47cDSusoFYKSHm7HDI25TC5yH2c3I1k+V12lTcTEBmu5rfOzbJlxyrEvXOw
	 EatnLvcBls/Aj/ZoHVODuJKfthd03E6HMZQBBP5WDKyoj6Mrnoq+KeMCtYKp/aBFq2Qj1
	 Mxa/ckl+pyT+h/B1dPmJ+nkpt3Q9M2ZchIfDOGZy2uuoFiAmcd6HT+wMb9cafB6EYhr2B
	 rZmli+1gPNIiGNJKDNNGUTbSszNeEaV4L4a8sDZ9l64zOyK2DXVn8HODJfKqGnzmOsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSCYV6IK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A4B606A31D;
	Wed,  9 Dec 2026 17:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSCYV6IK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11DCF1F00936;
	Wed,  9 Dec 2026 17:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836247;
	bh=gUMRvJfmKTgbGaZpQ+pZV2KmVkfqLhABAurAZSc8gXM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XSCYV6IKz6A7KKM8ZArVUB5QlD7A3+NCvrsKW0Z8CJL79D8/7e7R8VKZoFtRrAKRx
	 QyGxSKondyIVuEXAsw3Rdr2eJwZivPT57DZAV2EcW1QZFwDKqiupS5q2g/nF298I0q
	 oidnr8wDePs3zw+yqUc4Oiekv96EGqmhvJ/jR/MMRVRNXynKv/5swWvVh8agdAc5QJ
	 LjOkkNof/sVxtrK0hv59G5ZYoKfrbVYMXDCbwbQEpKGG/v32qZ05hB2DxieHDpiBd3
	 b5tCG5YqBi3Ap0M/ZuDVptQmd8A56zi4tyBFYmL2WM8UJvOMvHKZrqjpIOPqI8r1E1
	 ylNRCxGlkVFRg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: pavel@kernel.org, griffin@kroah.com, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130125333.76493-1-hppiscas@163.com>
References: <20261130125333.76493-1-hppiscas@163.com>
Subject: Re: (subset) [PATCH] leds: pca995x: select REGMAP_I2C
Message-Id: <179683624428.2229.2889560843241842686.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:10:44 +0000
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

On Mon, 30 Nov 2026 20:53:33 +0800, Pengpeng Hou wrote:
> leds-pca995x.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but LEDS_PCA995X does not select REGMAP_I2C.
> The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
> 
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] leds: pca995x: select REGMAP_I2C
      https://git.kernel.org/lee/leds/c/dfe4161220cd

--
Lee Jones [李琼斯]

