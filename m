Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836324;
	b=QysttE2cNu9G/T/YAJfcXi8YAawuKvMpQ/Ib+imcJ8LaMtW/LekPEOmkkbvGXWhmt7As
	 9lA+xLCrt2xNCQbocGGZVSBR2HKBCwQJDtUxlt1r92VmeQyf4y/mrG5G0NbIq4MJY25PK
	 7sAbDsN5FzUZl3c8fC4AOs2tQYYBWo479tNB2jeMHnep6C8xo0c1VthUCEZHmKV3kATen
	 5wwcYhIczGVFpMLMPrSuBMPWUMzEbHbBBEvfVpXq+LpuCzn7nFFfeHbc+V55BL718+atz
	 tdAk7jaI6qQhBtWDJLoDbloUZMnJoMY6JV54BeP2l8TiJLHuS7/lzZMGL8zLI9FDe8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836324;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=H2ACZvZ9TkUUk3AW2pXQEd/uOlfZkvB588PMtqM+D6Q=;
	b=S0k+n2kdAYCqpFa7rBnqQDkmtCOvjaXiMpSJawpE/4LSLHDpNkvc5aPYy10srGzYGtrD
	 4K6qAbm1oWcjsfjnQSaNMsVHJpMqIE+t20Ei/7JiU0rKX06UzZ74dvCmES+WEFiWRYI0P
	 CiKxFPHzuJ2tN4zAa073uQxISjINOhdhvBCJn7786fUaTPFJ1BVymCeEExgZhSXz8ySDr
	 w0w+6eRhz9wQSINjkXWcMQ6MYxeYckOGPGeC1HduOPgtiLq5a4UEs/btC24nBhKy7OJAj
	 kTCYtAZeyXP0LIdQ1FN+ciH8MtJ+eCK1IUvbK2AEDbkBfEMojkvDAwiCUe6AL+wsG5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfMMiNhc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99DA606A31D;
	Wed,  9 Dec 2026 17:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfMMiNhc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 346CA1F0092B;
	Wed,  9 Dec 2026 17:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836324;
	bh=H2ACZvZ9TkUUk3AW2pXQEd/uOlfZkvB588PMtqM+D6Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JfMMiNhcVyd5hQh9h1tqoMIJVTJGzXXIODcgRkj6apbGNsHTfCpkysAhM7YHkq/Cg
	 Wu5yTp9RFvAD/isJuIhg2t3pGGmtY+6DvsPOOhWaUNHBEsm6cOx2/Om4pvlGuqeRdB
	 VaMm/nwg8YBMYpWpPJE5R2PoLUqXgJhUWZXN0BEivoVGohUcyH4x8IAbBb/JSha9xY
	 Y9m4+APColfg57Mb2G1opc2t+7efWq6Yst+izm4CVuxkIeRv9iMX4lsMOJMjkoZ6Ux
	 MEQ/2omTcS1/0yHQr9d8xfP97+gAuhVpOT6T4sprtReN6bFTiAf+suYsYXQjmboOIB
	 5+8GUt+5me2WA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: pavel@kernel.org, griffin@kroah.com, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130124923.75621-1-hppiscas@163.com>
References: <20261130124923.75621-1-hppiscas@163.com>
Subject: Re: (subset) [PATCH] leds: an30259a: select REGMAP_I2C
Message-Id: <179683632130.2941.2084887806331391236.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:12:01 +0000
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

On Mon, 30 Nov 2026 20:49:23 +0800, Pengpeng Hou wrote:
> leds-an30259a.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but LEDS_AN30259A does not select
> REGMAP_I2C. The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
> 
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] leds: an30259a: select REGMAP_I2C
      https://git.kernel.org/lee/leds/c/bae0d60c0c55

--
Lee Jones [李琼斯]

