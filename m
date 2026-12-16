Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421399;
	b=RCTIxEIY69K1T7xroA2xjyxbaj1PycpuIGPSvSiu/2kXXQ603uPwNZTKr3UZTw7owURd
	 EUcs4QNMAz5VoLHCqFvBjXcj4LkzH+zAQILnwkRiOYyClNWVKq9fE1mIuevIJMc7PkOOP
	 bzOQ39/S6x1F3pjq7wLDOCI9k5+nR0gjjs4qCOXVoJxOvzlHeXzPl73Xbox0MnpnkWtDg
	 nS/TrstL/6WfUzk/ftlxynSzjUXCxPYsAovXjGNbdxETOqqBgrgG5pJAE38Z5Ql7kSgUL
	 eHkSAVMbm8cAgKh4+1L3W7cV02lx37UTcZkvLDlwFzVvxpQzkYi7SkhFO4T0+l43k4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421399;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=6iFHi4XYxGnWSD6P1nYCiJ6wlwQz4xwjXSyL/yKwTdc=;
	b=4mPcqWf1dnzWuSmla8iTzWl+q8VpobohXAW/93+O7q++Og9579IFt8C9HC4w+MW56W7t
	 arDtGXH5I5erVfk9gyLeG4zlSn8J3FnyyVA77BVZGo7t2CoOOGhKvT1DWnChLqI/1mhzF
	 4XfaLa3kFiqnup92NFTMUUQ7OnLPC+LJTm6d1/GZ4XQZclXPeZth1XsfYUHu6N7I+8HpA
	 bjRRz0CzY6Y3wDskL4uuR3IiNUYh732DG/2MlOjjF3x0a6EcKWYu99Z1zYrbu9UPkwRek
	 xuGuHqvLt9C8zjyMdhxjptPbRV7d4uysPM4wxlLFHhcU8x3JnRyTRTdqAx2aSeAvrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAwfZC1x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147A7606A329;
	Wed, 16 Dec 2026 11:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAwfZC1x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BCE51F00936;
	Wed, 16 Dec 2026 11:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421398;
	bh=6iFHi4XYxGnWSD6P1nYCiJ6wlwQz4xwjXSyL/yKwTdc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MAwfZC1x8jHFD/F0mZnRFCHJpgyxoXl2BHjyTJGd23jUCMdZcT79YouEl5gHyK/UI
	 DnsMzHYFwJFYDG7B5d5zP0WN+ivsufIGcOgGLEIHjmoWaJrMGoSkWTdH7TTtuxKTv6
	 qw3qpqpOz0C6e+rAMHOyytmtkZsq5YzgWAd6orPpsUs1NBKi8f8wCuLbkBeJ7cv2ex
	 cDJMbFAOgBynJfdD0YyW92C1Ui47NNvAJPzfxSBnXbl8l1GVwzh76/70FQAGZTqK61
	 E6yzHyBiEghLJG0gvB57e8xdskqFSRmeTzFXEfEFQkt2nc2sI79/SVErLLsSNgDu+v
	 sfpU1C3wds2xg==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
References: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
Subject: Re: (subset) [PATCH 0/3] PMI632 flash/torch support
Message-Id: <179742139472.49418.1442091472965422332.b4-ty@b4>
Date: Wed, 16 Dec 2026 11:43:14 +0000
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

On Wed, 02 Dec 2026 18:00:02 +0100, Konrad Dybcio wrote:
> Just some boring plumbing, tested on a SM6115P Lenovo Tab P11.

Applied, thanks!

[1/3] dt-bindings: leds: qcom,spmi-flash-led: add PMI632
      https://git.kernel.org/lee/leds/c/0e830427b8dc
[2/3] leds: flash: qcom: add PMI632 flash subtype
      https://git.kernel.org/lee/leds/c/811324a04803

--
Lee Jones [李琼斯]

