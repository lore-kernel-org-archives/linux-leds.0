Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034905;
	b=yzw/2ZS6geLJrABLMbrlnrJJiE/W3Qp0GgbzO9uzVEfFkJB7VASqNjVMGeKb0g6ZSRWv
	 7F2Z+h6ySWWAYZ9n29i03zCsaSKZzGbBm5I15riOM0moVnK74AkJFibjkhMJ/08oQdBFV
	 Z0ykzDEeYi6UizlN+smhtXq7juqWS6XmN+6kBP/zk+qTDHXwTlrOx9EDpb6LkzSLZBGRN
	 6osgxkZhg0gbMRA2571zjTvaSJK3WVvzz8kjWB+S7EQ3lmyGWtzkvj78B1BViE/+k0bAK
	 oaVTuJSTvQFXQBxZovdPXlCBJvfneschB7cMGASFe518qqwqCHzBrkaMt3NB+e2TNZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
	b=izZlEL0Txs0O5zRRypgC17DaDHpWBvx3VOfPtW8VQHTK6gyOYT9WZTIKVeyy68m3QM5H
	 zzPWKnS9ubM+MwRHr78XY28Vx/kZX1FI3SVNRsuQq7UiNmBq9AkjWRKblsZl3KLF9Ol3m
	 eyATmOIkbnj6Z3iQCEqYRQ+OLjtdeogSaP9fwY6/fT4mKDkEbgNuJR2+z/JQ659cwHMSz
	 5dzdqLZi6G/j7vOoiagkaeErNmY1AlVnHbDwTS3P50jNgB5MkLDEIqlHH5Z/NPHNkwSiI
	 FcT2rL6JGnxjVoeOLD4b+w/Ch29vKyb2XmSH4AlfbtU/qyJVlzxJqmgzO2M41ERggIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MSuRMBTO;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D34606A333
	for <linux-leds@vger.kernel.org>; Wed, 23 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D34606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MSuRMBTO
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso13881025e9.0
        for <linux-leds@vger.kernel.org>; Wed, 23 Dec 2026 06:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798034903; x=1798639703; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
        b=MSuRMBTO4BL7k74OeRTc/yLHkHnYaOvbY8hFPSh/wHcnJLZBtA7FihWG3DolGw5Fdq
         xHvu0+nt2r2pDYL9cbj/0RYn2REmJItiDoEmqDWkijyV0B6BkyGwwFt1WR/2Lv/smvAw
         58o86PGz8ve2Bur+JDRUIrUr55oz4BBTCjLPqPNGsnQI6pXuoLetlBAudL9ffDY4kxpd
         YNp+qO6AodrmFOPDZfD2JY4QJW1C1va6lomLg0i2AFG42YkaDye+E4muaCOv4FENoWxw
         zY0+MBmLZxzvTnN20Bgx2VvFE675uddHZI0ROMzN7Z08tqEauw+FkWEVwCiDT0eoaRwi
         8YgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034903; x=1798639703;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
        b=jCOusIXFlQb1IUhA12JyQQOyGLBdLiQDDOeXZoDspH8VhhuQQV7HtEgbdpWWRY1YjF
         URPmznckeqcsIQ8USEIR3AewBvaOdDCOXR5XD8eO5WcA1+6a6QmPoB/SOpEiTFLswFjm
         WSBoTsMGUWnrWEMvKIMdxdntfJa5a23tAxr3B3sWz03jyuuISHmWlbopgv0zazdfvAD1
         1+mIaB8s8clBkhVkffYjoOlyQ4AVC69wXofzvR5GtykVVtZL+ihmx1IDU6xlS8S7E+2I
         VYkq3aiWm7q+lKyzAf7fl3aJyK0zEZEI6sK2E8ax8MDMh6copri0Yd8px/84H1g+qako
         9krg==
X-Forwarded-Encrypted: i=1; AL+hErGy5Wd8fPMaC5W1i/eyWUPh/kpSxv2lpA+CdwEqPFH0MwLNNtsGScb+YBx7aY2F5J+XpsEyml4jp0E3@vger.kernel.org
X-Gm-Message-State: AB4q+uFF1NH/7T6eHDjmxf+7QfJC4OeepoJoaABt3V+9Z1MLbO0gIqjW
	tU49B6VwyDGIEKY0OoumP+ss7QYmXGlCwf5uvZMcs6fkPun8w7tPtxwUVbcIF8NtI7g=
X-Gm-Gg: AZFdTZdr4uIsHPh4bJT83eaxOgKq65A3Y4nqoj2OQqKsdosen9FqKlAUmRaneJ1KSth
	Z6lTnowGQrJyvuAU6pOkMRkmej+fBxVWecgua+oKKNjjFKay4ah/f3G9QyDBNCErqSVr3pME5cA
	KTcq/d4zxNzqz/FIcvKVPNFNhbNhh1GfnxbrUPvD74OYqZL1t/gQo8YCyzqenPrRSEn0Kyj3mPc
	MQcR5T84ZW7rt8ddxUM4pWvpr1OdYLZCBPv+WyjZIJ8zXwqubuZfHhoY1wbkjvEjwdoGqmAuhCP
	kjR3GySL22y+06gcQkDjsU3HX4Pl35R4j5SdMdlTDOy5YqFcPajF9yepEOigvKe0mYsbY7X6otr
	25Rl03KbS3FWsWELx5VJx+7t742qClFZSUeZ1PBOoWYWxwRrnrYMuF0E21cMWqk8ZIMrk7dEU+U
	NUUIXKhQyMpnQydYbNwgDOramfvAdH8slJdcznCIMxIZe9gMY1WkocpEqJA/IUto6qOBAzp4BQh
	pagxcUdJBwvG8PIv0Zq40xKQnTJE1E9EdZv/ux8a0u8jh4dP2w3kreFbFw9HP8wJ9e4HtDdgWWH
	T/OMfaUX7iVlwsXIIWnb3Fcs61C7WMJNa2oHGMJklFEQ5WUSRq2FCH+b
X-Received: by 2002:a05:600c:6016:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdcf8b9317mr74964775e9.28.1798034903492;
        Wed, 23 Dec 2026 06:08:23 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm21902571f8f.6.2026.12.23.06.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:08:23 -0800 (PST)
Message-ID: <4f47f7c134e9184df8bc10056172a8804e83bed7.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org,
 broonie@kernel.org, 	lgirdwood@gmail.com, robh@kernel.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Wed, 23 Dec 2026 14:09:10 +0000
In-Reply-To: <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
			 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
		 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
		 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
	 <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
	 <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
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

On Wed, 2026-12-23 at 05:12 -0800, Jiang Tianyou wrote:
> One small detail: since INT1 is clear-on-read in Samsung's vendor
> driver (so ack_base is omitted), would you prefer setting
> .init_ack_masked =3D true on s2mpb02_irq_chip so regmap_add_irq_chip()
> performs one initial read of INT1 to clear any bootloader-latched
> status, or keeping it omitted to match s2mpg10/s2mpg11?

Yes, setting .init_ack_masked =3D true makes sense - it avoids
a potential spurious IRQ_NONE during probe.

Cheers,
A.
