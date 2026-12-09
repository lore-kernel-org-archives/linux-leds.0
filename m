Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836310;
	b=lSl8hguWoTbXYt5xaG1EkIrueKDSppq6dSX8FQ7yYnlTsFGL8EMx1uLwLcuNB6QitN8+
	 irjTmIrVJHOUPE2edelVPnj+gmpE2emJTyqwf4tewAz110P2m1d2SBqMLvw8oV4Syv0Rl
	 hzVoWRqYRhvBwLXseh89fNKke88Gr604I7wTExJQy4JOeYcIvhu6jgMV14v+66ydMSuB3
	 ZeG6nnJdTyy/m1pqgsVsFu6ZuKXr6p+4kRHbeT96dIe8KbII4HmBlaatuDj+VZqt5mHXe
	 rSHyQA75mVOEbvYKNvUE6WVaVzBGT0nzA+DjOVoWM1iS/eauYKWOzuMJQrpsv3xK8/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836310;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=75kwI7CsJIxORtmXui6HHZxW0dCeDMWKw+abiLSUvSg=;
	b=G+yej3s3oFGSp4es6DP1NJjCpmFhixP+EsVxADefLvR5SLcHgPZg61jWyCrDbuYq+88l
	 IeZwn5JwJsLrqK5ACk/+00oJcB7u2YP9zqpyh2QWTSdPiwOs/1Q1haVLhH0dQsisBLq/H
	 06Mkp5yUlxPTGXa8hlK/eGLS7Pn5uNf0Jujh7V7iTMDq7Vmtguh1g6tA2QYaS9pjV94Zp
	 891YhJBid3LxSFiQ4pK3eTDydGq0cgbDiF+HL+fsz47H/bfc15QIjHts+OQvK2spCvkN4
	 Uli7egSuSLZivHFmP+7BmXcOe5GHM9+xIXCQM578uUg0mp6POaVG/Fj3nQHBr8pDfWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnW7hauQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACF4606A31D;
	Wed,  9 Dec 2026 17:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnW7hauQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799C71F0092B;
	Wed,  9 Dec 2026 17:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836310;
	bh=75kwI7CsJIxORtmXui6HHZxW0dCeDMWKw+abiLSUvSg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GnW7hauQ/MwlMpBF5Ua3ev//iX0uUaDqnt2VnE0XtnGe+AzImoJBWZwCAHuVEM2mS
	 VkQ1Fw4U7xJw80ca8vYKPpOsLf7vgeIZlQnFVpq/9X+OKFcGeIFmYrhNuT71TGgo+3
	 yx1HdJxVTSxLBnV0Q9cMmrinz6+SQO35Y54LuRHWrDWwngEbqhVMS/4GjYmLiHJCTz
	 JdGc8MRcLIPhBh9wrveK1T3iqCzlvAc1E45gvEy/EXEgKqdnvQCOH/UGaL1cHfSR2r
	 G8S5RjrQRczgvmh7qACyXaBrgoG53ziD53DOiJ0ycDUAH6n3yqqbMNU5FstoZLA6HP
	 VwNBwAiYlHOFA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Pengpeng Hou <hppiscas@163.com>
Cc: pavel@kernel.org, griffin@kroah.com, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130125011.75788-1-hppiscas@163.com>
References: <20261130125011.75788-1-hppiscas@163.com>
Subject: Re: (subset) [PATCH] leds: aw200xx: select REGMAP_I2C
Message-Id: <179683630763.2771.4567927755329133421.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:11:47 +0000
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

On Mon, 30 Nov 2026 20:50:11 +0800, Pengpeng Hou wrote:
> leds-aw200xx.c initializes an I2C regmap using
> devm_regmap_init_i2c(), but LEDS_AW200XX does not select REGMAP_I2C.
> The driver can therefore be enabled without the required
> register-transport implementation and fail to build.
> 
> Select REGMAP_I2C so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] leds: aw200xx: select REGMAP_I2C
      https://git.kernel.org/lee/leds/c/52bbc981322d

--
Lee Jones [李琼斯]

