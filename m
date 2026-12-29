Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563961;
	b=ql/Up5XjFG2Ulpq36ZF+fWfAMueVNpVCi4eCgzE2v+UQ6H/Xh3DsZ2JJY8PhWWZXz28B
	 HPTJgjEnR4qdq+QsdP4jZjBMCCweeSglnUIeQWvWN5e5Jb0zXiQhdea4x8arGJsDHafh+
	 CTHsGPQJLOdRG4P7EVPK77mzw2gkvpnuPhfj283Uaht5Jo1oZLpUYoH2QXBAoQm1bl24R
	 g25JROHHd37m+7IJFWHOpMqlz3YDIgcU+XUBgxJblMpxabpFGJLVXAgL53xt2WtF5KHul
	 NqOujGmlFFGI13YP3AXG4iUSDZVEg0oaL2ODmIwEcHl5Bf4XfnIuz75J+yMOQilHSBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H/cHNZaMj4XmYpoT//4x5MgOW8fWRxPQ2cfNsJNQ+HM=;
	b=KjILD0ihRZCJ8Tj2KR2yEnT3cX0jrnaRa/RnBNcYIwpAIEsKQ+bIvmygFLvIE4vz7OG7
	 8vLEANXJg1kXxK5l/FNuNbp5N5WFEgau8l1LGjBWku0fh7QTPqyfaCh1rgAS/8j7dpTPK
	 qF2FIV/f2XwVlU4Vtm6d0/srLkYI0x4gRLyNl5iGuU30zx2Kb5Id/33rPFwDnq6mfrzzU
	 d7Eu504yWjO55m769kMMXdn7gNn/47CYYV5X7X0LcSS3DcYansEE/d7gsT0HT2205MgbT
	 Bbkqd1ixQjqxQW6Ppz8Xo93aBzs5MjYUGTH+LJSSPp1zbdLnmnhCNIxOBqN4v3WvPKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrMYjm+7;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5CA606A682
	for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 17:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5CA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrMYjm+7
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so52860825e9.2
        for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 09:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563960; x=1799168760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H/cHNZaMj4XmYpoT//4x5MgOW8fWRxPQ2cfNsJNQ+HM=;
        b=OrMYjm+7LYLSR5o5TAO2i8BsDmL4SNk3dBjutHKXTTrGQRqEGQiBWZQlWgBkm8nA0f
         TlFNfOh6XzlyelRrUjeImuuB9qJtPa6oXBDNpfrW/rkvmBd7CCrZraqn1MPem/08D1gO
         C0Z9xS6iN3a/IkCOdGB3w4fNdpSecOmIN0srqQwPXfda837xe/ChLnm2c8/zD0w5l6tu
         iwfJETm1Jso5JIlNHWPVSfBD5GHnfg3a362TrbSYaPLOw8T5Yrf4HmtyeXroac0YsrVQ
         2HbQyveJlicgRDCoa5uHmnOFoNGx2eAPkeLS7lnxakoP+lpvj2FnGkQYveQompROBg+v
         n/zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563960; x=1799168760;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H/cHNZaMj4XmYpoT//4x5MgOW8fWRxPQ2cfNsJNQ+HM=;
        b=jreS2yODLfLj9c2sNbfRQVROph6Qu++8TjS2oD+ijUb1wycCCDN7jZpxLol9zpKPaV
         PbCN1GGBYeXciGOv/HCUAEG8LfGYaViXpBQb6P5jORgxNK9TaYv1GQ9Zl7QyVAt34xNa
         Liw2tbH58e5xddPkiSmtvIdp65fJ+SH48z8DDvwM+tg3v1ne7gglLlVkcKPIM7iMUm1K
         GAIRFfUD20SZHpscKXX/xxcxKCmIyMXIy++/pmv9Pic7+sqYcMUw2GZ8GCXun8gp49jI
         7Ew5QO96iXW9tOSTc85bMIRkHfLUlN0h6wd2HifJ+7cl3lxvChP58ilEIGWhJPYSMKoQ
         TAZw==
X-Forwarded-Encrypted: i=1; AL+hErGBuktKWCG/KaFq81QnEhubkA+oyxmos+yno4fesz7P0fiDaX/A2+3wSF0jJKLBWG4Ako5MT2WykphY@vger.kernel.org
X-Gm-Message-State: AB4q+uGbURqT4ZaR+tKkxKSavlAhauVslDsmGYdZ4kjkjY4bPRQuIizv
	pDv07/VnzS5yiJHHivbEB7et/BB9/gR76ItdmPtGXx2XsUxmTYOYVmpxij+T8vLX
X-Gm-Gg: AZFdTZeGOxgiVxRCW/4B8FWWg2C1dAawhBZl5BooHA34Dkp5BCAqTsC/qQCmVLUzzRw
	DTUWcGH70SpCnKEsvnrmpz4WnGzKt2LGF2sXnAU1UeKnJcjTWg6luYYTyHqb73xht36ZpNEk0Wh
	GVKQal5DYqToBBn/guvkZvT+eE/RDDO1eDnO7WuBnQWeXjyCkn0OVQrWBxBluzZOuMfL7TYPMjn
	nB1y1PEC7lXmzLcVLqEZ1/iJleTHeziv2bJBETPtzccKrCP0vdyPdhumcyDO7DRip4GP39osWDO
	b+NA0LKHofzAh/Gas9SBiCRb8CJt1/F0XsL0EVbtlVOt81IE1+X7+Nqm2H5vBgpuUHs95HC2qnZ
	4Sk9P5T2wxRNyfDUlgUpOdG3KSDDsWF4uEwt68n+Srn7jgBlV11vmW5xwkvmu7geEqZJPIMavxV
	5wymXnvHXm9AuPTFrzDWeeG4L6pQrImi9L5869JgI2kOH8L6Y9ZqCmmRR+9hAETtfWiKeIBbyCK
	Tm6MQfkCc4WhhNh0j33TYfKjBTX2+qKyoGChu0SknWmlf24bae0eEBzgTSvw/OOLDuaQw1w5Mjw
	JRBvBD7nCJ7bzHgg6exDlvUm6fuGkZpICEWFZcQ04guIhTY6RaQ0ema9hmufpybg2H4x0tvsWGZ
	M7YteHrhZeBXtNg==
X-Received: by 2002:a05:600c:1d07:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdcf8e3456mr378770365e9.26.1798563959822;
        Tue, 29 Dec 2026 09:05:59 -0800 (PST)
Received: from [192.168.1.102] ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm542992455e9.1.2026.12.29.09.05.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:05:59 -0800 (PST)
Message-ID: <b5acab18-6e12-4fee-9523-69cc67f3e8ff@gmail.com>
Date: Tue, 29 Dec 2026 17:05:58 +0000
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
Subject: Re: [PATCH v3 2/4] leds: flash: Add support for the TI LM3643 dual
 LED flash driver
To: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ruslan Koreev <koreev.r@gmail.com>,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <2f081600-58a2-47b3-808f-b578bb07d41f@protonmail.com>
Content-Language: en-US
From: Rillian Grant <rillian.grant@gmail.com>
In-Reply-To: <2f081600-58a2-47b3-808f-b578bb07d41f@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Roman,

Thanks for testing, and good to know about the OCP81373. I'll add your 
Tested-by to the driver patch in v4, which will be just the binding and 
the driver. The ACPI board descriptions are moving to ipu-bridge.

-- 
Rillian Grant

