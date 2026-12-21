Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855345;
	b=y02nj2i+tqsibcFJN8B1NKnQPXjCfKq7MNAUFB2Sy8V2bwqlRO2wYccpFL51/g/5+w1G
	 KksIrZLen4hUzms492uj4fJfXKNdklFg19pygpmMTNNIkcye73GMv9EX4na7HJ4G4XkYT
	 +7VV7fAJVCBIwQpFPPoo8ojyWn6y96HNetpEIfkzRdqOm++BoWVSmlROF5bxP0vCcGy3m
	 12xbcqE4qlr5zmHMEQQfuKwg/ucizEI17hbnVmVjUGDFOho2gsodOvkOdvUEfJimslhO5
	 ywX2xEJ9+cRQHGDVoxR3ML9vrrJw68ADZMczEiP5QsdeEdtNn2nocVWVM+PyJbjV2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
	b=DWFC3RPMhCbPc6wh6h7ukFHJNLQNrWZ/HMm3H8FJot+WqIz++hTzYw52MYXXB2hu/O8c
	 7SABSREyes+AOWYEMtwsajIbAv9Ena/QqeCNJ6HuaBtnOiyyclKClX8vSvpGcBGSQyYXR
	 A3E4vECKhBmqkMshki+N5PiMnqvf44YtQRabPs0HfBgXTqtlyjTL4gp6921Fd10jd468h
	 I69uG/o59a9R8D9jbRwFKHJkcOMk4XhbyK+G0cDoprdJGFzZb+CQipgdl7obCNtmfPlLG
	 NqS9qYO+MLUZku3L6TAWHKVFLeRjiSPy0/B1oGYQ7iE3joO6ObYWR8osll56jboTu0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p7zwx7gH;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A705C606A31A
	for <linux-leds@vger.kernel.org>; Mon, 21 Dec 2026 12:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A705C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p7zwx7gH
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso36059535e9.0
        for <linux-leds@vger.kernel.org>; Mon, 21 Dec 2026 04:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797855343; x=1798460143; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
        b=p7zwx7gHc0UJAiD2mICrLgCwuBq4wVizyT1DQ17XDIEiBKzdGC9V49+mJURZcDA69Y
         tGa/cX6hjevTTsu21IABQEW/FhdxaozpNsj4c2OT8eKNCboqjhfeGX5E+N2AB2hXbBg3
         26upPNVEX4UdyAx/Rp8sKOwVw15zdq4si0SmlQJtDbQOE53kqrtTj8jPj7KN9g7m+hw3
         htVW7FQBxYtoSr9dTEXX72bUW/uldUjJj6WBlKIAc7WdaSTmI5LHbmDEy1CGUZF/u3iK
         90m1Qwd+VegtCoc/xtrgBVHqS6sayFB2KGb5Rbl6NlwrddxVqvnx7lhAB82foj69ntip
         awGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855343; x=1798460143;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
        b=RczcnCipGnEqJHql32FLzSA+7ByR+ysyu0vV1ZDh0+lAFllUelhaLBUHRXcRVdiWOL
         wZ6gTG9kYOjk4KHWCUHlkNhHU4OiaytkjlYGlZwM5l4y8zy4ggR58RrTyGClGNH+VJQM
         baHpeGp42iD/A7hy8tEOryCC104VplUSy2xojCoqDijK9vn1iRmN2149eA3EwjVe4dP1
         ZY+S0DeXzwhUH6hpInuKBfq7EAEH9t2mW6p4V+Lzc8ARhDRPbUCmBI+VTZ0phdP/16CS
         CeoSio0dhdyOxCScoXnbYMy6iZ63DHnQU16o7K0A/K24G7mr+NGcD2tp+4ruqt7ZWs65
         NtyQ==
X-Forwarded-Encrypted: i=1; AL+hErGegERZ1I/TgawevEEEdSmphq9X0VJrzbvFvB6c91gAIGKXR0JJdPk/AE7uhpeFcbjxiKAcnRhu+sVv@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ4i4YThXOSHQKtsk1aotCig7WK/AUpFhDLXMi7hMlc8qiTUoD
	CoHxnnPoJsQCxHhIaQQXxiF+cG+h+IpNacqduVOb2n97Gq4IaBy5DMQtqsCi9sbiyrs=
X-Gm-Gg: AZFdTZeS284TO/zJzkyw7yGjGdaqNSt/n7Z0XzUJ+CGDduyH/37H0i6ybPqrIDhaoEj
	ttPyCQmA4Q0J/5vNhHEN6h/B19zdlQHJENzFZimd/Uv60OBdZ0baV4xEI14pXljE8Z3qEzU8+Dm
	lH52wdbeKrvVt4QrLuy5KN3s3sSx4V7jp0F/2l9Z/4X32b/klsiTYb94mNEAauibcMNV5bA5ds5
	AQVkuw460tNyukR7Mje0YBrUSKKrS6DSoBB+eLNkt7jTj7X7tLQMlCnA5t/jy67+Oz2Pdrq9hY3
	dVYL311pakeFXOvDS+pfA3qMQuA/l3p27BkcDvnwNMP45x6FwYFINJo3nCq/cwheRVghZ7Xptzh
	UzWfKz647l0gweYfyHK/UBMa6ndDjSkJGxoB7eidEBRK/+4UbflO6FWmKnBSuXWSK9aKBv2j4oe
	bRLiWyeumXRPf3n5L2Yr5RqA4UsJanTe5MYMSn3TKWUfLphOQrX1s29kXXukIRMVWxjn4ygU/Pr
	ciU55PkH5mbNhc1aqu18+B9bxfE6O31sUUE51S9Xqg6dtT74Wx0lABgmnnZ53p6HMr4NBuXW9W0
	nQVhw96FhZffpr+FFsKKQUWzAyvOHGdQCdv8TnLTDGCfGR8YIx7o8GtZ6l77bVupf2o1zcR/t8+
	A
X-Received: by 2002:a05:600c:8287:b0:4bd:c7e5:e458 with SMTP id 5b1f17b1804b1-4bdc7e5e57dmr20519605e9.35.1797855343064;
        Mon, 21 Dec 2026 04:15:43 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm130454635e9.0.2026.12.21.04.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:15:41 -0800 (PST)
Message-ID: <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, krzk+dt@kernel.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Mon, 21 Dec 2026 12:16:27 +0000
In-Reply-To: <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
	 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

On Mon, 2026-12-21 at 00:35 +0000, Jiang Tianyou via B4 Relay wrote:
> diff --git a/drivers/mfd/sec-irq.c b/drivers/mfd/sec-irq.c
> index 4286280..6f5d2ac 100644
> --- a/drivers/mfd/sec-irq.c
> +++ b/drivers/mfd/sec-irq.c
> @@ -487,6 +487,7 @@ struct regmap_irq_chip_data *sec_irq_init(struct sec_=
pmic_dev *sec_pmic)
> =C2=A0=09=09sec_irq_chip =3D &s5m8767_irq_chip;
> =C2=A0=09=09break;
> =C2=A0=09case S2DOS05:
> +=09case S2MPB02:
> =C2=A0=09=09return NULL;

are you sure you don't want interrupts?

Cheers,
A.
