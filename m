Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897648;
	b=HHPJoPSzxDNkZAkNP9k3+k/MpS1if8P02xe/6OHjEjhiLWvgLSqXRt4kA349cSMCSJTD
	 KaxGNmnWnoVS7xB0hRNwfqWXq147P4TA6id3t0qvBFsI/JjCffDcTMPQJb5XXsF+zV6SJ
	 chfWWvJgQzYEYdm7HssutogJfnH8XGPT/PiktkPUHqgFXS37lwka1VcxphDNYaMeBlkJc
	 duLKms8/4nQF7NPgcUwe5gcaslDv4A/8I+QZnj16VzOrEA49ts5yeQjJ+67vMdcARmVR1
	 75uCWs/5ciBMyjecWW/cvJyUbutGdGlCvcq9t93SdiYH+PY7dKYpQiouWz72QSn+48A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897648;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=XENgMvmYTGO2vr3RZvrnHoVIKKcMI8xl7v+s3gfqPww=;
	b=MtrI8bcby76aIF2iy71xPnfo6rTMczqvDvsshmCBz1P7zmpaLau2hWdjworo5TFIJXBd
	 z7xSauWeSemEJmUweCmNZ5OIwpYT4c334ItyWgRT2kcExMtmxnG4isZTo+/LSrgfv85Yw
	 YPWeGPWguyxtjqIZdkA8vEYXQx5aHLj3Ff4R7JoTwOU2ecLW2e6L1sPHU9FKXqXwYbSUo
	 dIp9Vkkth3WajTU5GFQIPhvkd7gvKgsIGDcLlyU0YSx0ZpJpIOf/l4IC1E2esG0I+48ft
	 i0SjqKzZ9w1PLw42v5wOqkUq9ZUca0NoFUFISyFoksVP9kA/ieqXc/jkdh5Q/C6KIhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATsMcJia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDB6606A68D;
	Thu, 10 Dec 2026 10:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATsMcJia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CEA21F00A07;
	Thu, 10 Dec 2026 10:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897648;
	bh=XENgMvmYTGO2vr3RZvrnHoVIKKcMI8xl7v+s3gfqPww=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ATsMcJiaaViwCQEg+4MjG+IH7aeqEOaOEFwjU13IOkZP5KcW2wZXvA6QEhenEwY5s
	 vav3J7Mcbitywb3EivN3qMoleMeJ3yw8r5l6COpEeY8yojZsWfL1eZwFHICsduPcrU
	 eByvSzkzJQugOOQfBSK3nTeBGDPGlkiksCukABFpE+0xKrQ+34rVoCQAQvHesPphhM
	 YM8sUP880MrDF3gcqaFnROq5v4M8PNTHd/HAuQdyYVY4wuzSwgc+S7HyF/zVEO06ec
	 5aa072gBXSabbHOG4NjRwXQWeAfUTFvv+Gh3w1Q0GvqLF1JCPLyCkWqtX9Xer2sn2k
	 oGaxsTkQ6bmeQ==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Cong Nguyen <congnt264@gmail.com>
Cc: ChiYuan Huang <cy_huang@richtek.com>, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202181010.3742460-1-congnt264@gmail.com>
References: <20261202181010.3742460-1-congnt264@gmail.com>
Subject: Re: (subset) [PATCH v2] leds: rt4505: Put the child node reference
Message-Id: <179689764540.49075.13843603296527239902.b4-ty@b4>
Date: Thu, 10 Dec 2026 10:14:05 +0000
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

On Thu, 03 Dec 2026 01:10:10 +0700, Cong Nguyen wrote:
> rt4505_probe() gets the LED child node with device_get_next_child_node(),
> which returns it with its reference count raised. The driver never calls
> fwnode_handle_put() on it, so the reference is leaked on every probe
> return after that point, on success as well as on error.
> 
> The v4l2 flash sub-device takes its own reference on the node, so probe
> only needs its reference until it returns. Declare the node with
> __free(fwnode_handle) to drop it then.
> 
> [...]

Applied, thanks!

[1/1] leds: rt4505: Put the child node reference
      https://git.kernel.org/lee/leds/c/0e99ba6ce299

--
Lee Jones [李琼斯]

