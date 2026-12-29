Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573789;
	b=Rv/qjaVmsKyvOGqONJ10RqPr0Quc3psazm0U1Y5PP2edCiAhvmEbYo9UiV+7kCwTfV+s
	 5DeuJwErqQueeKt1y9K760PAMEgoSVpulvbrO02mXmnB3CnXJ+0OlTyTbTRIhuH+ixFbU
	 3XVoX9c1v+wNk5CHLlBDFeerYCFrYC5kfwbLB3veBo60AuFSC3qYGzAiPz6PLHicQ9LUN
	 OB5P7uJT11KFPIzgeURrkWMaPRbbQV85CEhsxXxc1CcASXt93zRbuEzI0W7La7BQASJE+
	 3/ED3/BvteqzCpSfRKMHVSlwz76Rv8Rnc3lMg58gr3M0v++qmFhtcd8OckdDHmdN27Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=APeJ0L37NDdb7eMWdrTqJPgG+wxn/fbgrLTNtlNS+/U=;
	b=O5PK9mw7LJPDOiMPdazV+6ibDNin9sUhZ7gRIlkJjCT5L+OloUh0j7X/SJ509f5lPssQ
	 tYxAKlyXmPxP/lxCm6KQhUY6c0/uboYBSy43tsXasjqiIyyfwVLaF27IZmCJzqzCozFjS
	 qglW9V7FjMCiH+MTWe5kay2EdJcOjY6lr1He5SqWBTRaHImB3GzORnCj4+XKiZ0GzxQMn
	 SZEqtMMQ2HPJwVLB4BwHcRNaPhUzxsopi6swPAx7qhddeGgc7tO1eb+mvEGYlFQA8/gRy
	 sHN2W4HI0Tz3XiXALD4P6Ppu63YHKonGZyRU7vCfTw1OpUjLErM16ONz01eyCG8La+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdLgYlDT;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3B2606A31F
	for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 19:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdLgYlDT
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso42662405e9.3
        for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 11:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573788; x=1799178588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APeJ0L37NDdb7eMWdrTqJPgG+wxn/fbgrLTNtlNS+/U=;
        b=OdLgYlDThvqn6qEo98SC3nHXmeA31Loqcdyplz9dzWnryDa/gBCzhj3DFAl9YKrIhV
         UXn7s5WscITLR2BYsyvamqF22HDh7Crj6MrzBiasKAYwf/72ms0JoSPOOFDpVe3aBry3
         tq9EsX/N821mxWYnqvds/lUKdp+Te+jOmDUt8iTxXM8TACe8BuV4kBCOQB/3hHuc8YyM
         EnRqGrjz+PFoJSPbkRoRbKpJDcLOymLdx7LutCPkr4DL1JB7Mm+ZOII4NuVlO6VHJj0t
         1xmBeh7RupfhhWeD9wDv+W1Sz5pVUXDk+SKRN2XgfW0GGeCMI6KA9LWZJM0q5Lp+OKbo
         NrPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573788; x=1799178588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APeJ0L37NDdb7eMWdrTqJPgG+wxn/fbgrLTNtlNS+/U=;
        b=pkh4pYH+rHAzK7+nonBiUL0VGelbTe3LtTCL0A+E/SXH0CT1YhXMBTOwPwWkpJhxDK
         28N50YT8lckTfIfML7pAGupo4UPi++pnP+VYNb2J8hDBXYPJF1ccNOA/owPzQ7zc8pB/
         GL6EKmgNnwydnI1nJ1tGccDXFgvNtnw55kYb71SNJqEjMOHEQTXPAmXryDO7/0EpwaCM
         dpqosEptj1DRfn/YbawAO8wYEGFxu9/Qdp7uwqn64WqWquux2zrStIvHGuTS3S/pObay
         SOTvpY6Dmnf8SZeoXAkRXtrRO/sM2jvw0JeMRyQn6zfDlXMTOt9F9Ob8cOiImgPkQvC9
         PI7g==
X-Gm-Message-State: AB4q+uERkHSymQ8sELJcwgidICwdiLEkK2jQZqomenv1CVIS8pvmsoK/
	LWg/zWKWFAswuJ5fgfNbs2R8qFfp8JcplWP3GPx3yBz22Tcb9Ij4wHmU
X-Gm-Gg: AZFdTZeRG5hYmbM++1tBalYpkE4R5AfVSwckHy7qePlKyBeccOYbnWcDym/xCkUuHz0
	AoFNA9Nhg67pZG2y+V3itPxt+feMoUfEeyddWlLK5weda/2eG7gnUcv31d3zpGjkjo/L0G8vT9J
	f4XZR9PZY70QyVpqQgD6x5ZeCMtRMgyQqfcV1HRtqppJM2utUmTtrS1RaVIiPh7DFqa+0fRruqH
	rFE/zCjoaN+lb3BxgTgVkolFKlqmDntlOGHZroIcHt3PkeVX3rWUsm9l82aUIDa9Sxq5ZUJStiY
	C0nxsLvc7GW3t8HmSWp7zDF2mS7eOs/D0nB7BUWE4KX/Q4xDKJvhHF65U9jSCSiSoEKyAT6x3VH
	mLfDm/1tvQe2mpV2+WVbovfihiUsCpF0rI5GFxKTc+irMfHmKc8byLE2Ona1stzLUyDOIXWHMsC
	lXrmy6XWemzWNFl/6yRRYvqCc0FhIzaS4Z83GngylDh30L4AAGVey457KzXOA/K2/XBnfST4aO3
	35aC2Zjt9p7MIbp5KIBFVcCsy4xBypiV69PpnsvMsfS6YyR3o37mN5bbH8Y/9eguhIY4kIaaCQ3
	xC2JZ0k90iyHtH8aHWjVvNQNVtBVjaWhxhZBZ5ebq+MG7xzWicLOs9AXfFvUKawKTbV0h2xCtAg
	NcBsO1vWfWuGMcz8=
X-Received: by 2002:a05:600c:e544:b0:4bd:b2e4:98a3 with SMTP id 5b1f17b1804b1-4bdcf8df17bmr280593255e9.29.1798573787817;
        Tue, 29 Dec 2026 11:49:47 -0800 (PST)
Received: from [192.168.1.102] ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm44458967f8f.52.2026.12.29.11.49.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:49:46 -0800 (PST)
Message-ID: <2d87bc1d-8c01-4bf3-a133-80254b2811a6@gmail.com>
Date: Tue, 29 Dec 2026 19:49:45 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] leds: flash: lm3643: Add support for the TI LM3643
 dual LED flash driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
References: <20261229190601.231571-1-rillian.grant@gmail.com>
 <20261229190601.231571-3-rillian.grant@gmail.com>
 <sashiko-outbox-291996@kernel.org>
Content-Language: en-US
From: Rillian Grant <rillian.grant@gmail.com>
In-Reply-To: <sashiko-outbox-291996@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> [Severity: Medium]
> Can lm3643_torch_set_brightness() abort or overwrite an active flash strobe?

Yes, on the same LED the last request wins. -EBUSY is only intended to 
protect the other LED.

> [Severity: Low]
> Should lm3643_regmap_config define a precious_reg callback for
> LM3643_REG_FLAGS1 and LM3643_REG_FLAGS2?

This only matters the registers are dumped through debugfs, most similar 
drivers don't mark theirs.

> [Severity: Low]
> Should flash_cdev->brightness.max be rounded down to an achievable hardware
> step before clamping brightness.val?

The value is rounded down when it is written, so the limit is never
exceeded.

> [Severity: Medium]
> Is the enable GPIO ever deasserted on probe failure or driver removal?
> 
> devm_gpiod_release() frees the descriptor without changing the output level,
> so HWEN stays high while devres disables vin-supply right afterward.  A
> devm_add_action_or_reset() callback calling gpiod_set_value_cansleep(hwen, 0)
> would put the chip into shutdown before regulator teardown.

No. I've reviewed the datasheet and HWEN should not stay high once VIN 
is off, so I'll drive it low on teardown in v5.

-- 
Rillian Grant

