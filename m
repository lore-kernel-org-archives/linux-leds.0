Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424664;
	b=OHnM7vdHuMGtWdXFHmwv6cNUSsWgLERGiZsLbfNKoZVUvuhLaTLR1h+dHdBjpt2HZrdi
	 LjN68DbIYeQ29r1tXWi29/Y91ccrfoDb5IWd7MsqEw5w5x+ys+q87X+Rw0FR+HyVwUXrl
	 S3NVmT5hT48sBq9MWTxx1bTOH3nTlyxzxb6btzf9X50NJtLVU6LiA4UYzGGCWrnuQF8O9
	 SEqJm2ttVexn/Za2Glmb8eM/1rvihsBI8Stqvn3c3aQsC4R+mY0jDxf2BVdPasDRGdkP8
	 kVZu47c2bpg+ScMzbuwlw8ig5a6NK5DXudaJbaxpsbspGPuAYe9JvNcMabmCb6+zYFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=SjGVfGQMuW/nj8J5R2jnex5MJHHmgzgx94+KenWELW8=;
	b=c/+X77hv80VjhG/VrWG/c0j2/BS4pKucvNH9pCthqfGPICuZS242hk3wPxxeD4N0uhBd
	 1NiEIBgVPQU5dXNsVoD887pZiuM2MaOVM0DMxvZyDQKMGL5jSNbcHzPK2M+w0pe4LSKzr
	 VcnwpH7+VBaCRVYA+YEVe1KN09KulkNoxRji9D8DTbAOURCtS3IAiMvvLPLrgz0uV7ZJA
	 9QvH25Wgtb3CP7mw4HI82igYSGxvF9aDRnnShLD24VEtEelqL3wDy8uGVhcVJ09qKxh+x
	 rUs+DAD2lbi0BjZh7tMDBDNKtjk63PVcF8R97ewHH/C4HwmzzyPzIxyMrz5yp0BYz6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zJks+HrW;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34AB606A329
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 12:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A34AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zJks+HrW
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so2608062a12.2
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 04:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797424661; x=1798029461; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SjGVfGQMuW/nj8J5R2jnex5MJHHmgzgx94+KenWELW8=;
        b=zJks+HrWebWpRZjY9yTqi/55n3T9pOGQNDg3fR5yWg0bJzyF987OOce6kT0AcorFl4
         5o8CM4LXcWV0/Vhvc9XAQXB8Yks9NKHg+p3WndgwO7oCvl+QUlXWu04a1V8fExg/Ryrp
         /3Ohbj0Z74THey9M0oXepu8U1smhABk0SYJBGFNyZJ1FGgxWRSQtswJ4qzK5/hvIZbr1
         jVpGXuJ+f6GEAPsSMrAUisY1emFSTg2XNHW70/eUZlG1M7Gk8ehsGkjEVIUnq9BWdevB
         KaUHo+0Z1oGtG5lYOZNyuG3JXyoBAVW4dF0vjg6E2XMHFw7smm+RiXgCDIlb2dusPFpY
         vH5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424661; x=1798029461;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SjGVfGQMuW/nj8J5R2jnex5MJHHmgzgx94+KenWELW8=;
        b=d8D2eVIFSOY6oL3QQ405QyhPOEcyqSPiLnzCY3k2qGnnmP8SSZzMJd0jACXQQV6zv4
         jQ1O4fVRN67HJs8Qrr6VR1KiXQALalx/93AQI0tWerBXZin1Nv4YzlkWFXTjostCrXrL
         lv+JSOzpsN2d4gb6q2H8iCQS/+B00qrh1lNzQ3gW4WZ7H31gQWx6U1OML4Unmw+PJoWI
         2L/ZhXXMbQ+r4k/dZotVSQdAx7Tv5LZGTgwZyUTXJkCj1LOEhoWqpRgue8osZQrI7yUA
         6B2Mtw2nYZhI4gmEkO8+y7lNFcPkb8q5+jNcmQ+IbrmxS5DpLZr8yCAgc9nLmUsvhi5m
         efqw==
X-Forwarded-Encrypted: i=1; AL+hErFCCBP14J+tp7PX4KUc4yHC7IYa7t9bLqcVMI0QjFTVPrjjLCg97Pendgxsp/U4yE6aA8oiZGO3xRQq@vger.kernel.org
X-Gm-Message-State: AB4q+uGMT3Od8McqSfgIvjZf7aBdt9fR2OHiSJSfRGi0j30PsxXhNpja
	nGx7qGSDjbrLybXtifHWZrHiN3y0OBezh8XomA6WYr4RYzOtDUbInIt17X9k7o2KH4DyO3+KKkW
	nsnIS
X-Gm-Gg: AZFdTZfyiiSJs51N+0VnzvZKYKvtCCtwIOL3JXj4GAwlH+32U7mSTgBMb/XJXC5ubS2
	4KP6MvrWyT0od+AzHlyY8iITVEBuu1Tu+V1lUvYBXhDLEzxZbblv+OndvhFI7vMk25zUewXaxhd
	yxM9db0mVSFzTR+VvI26k9B15dYkxwEKjr/PsHYg5B4I9ieRE+DVSSon1Wh5AYwqaMSatum5ebm
	K0C34NCDrU4xjm5lt3WHgIcOnJDv4TXCJ59LXzKhJSFb2AITRYuBmpmkK9HHJDAtmh5XgTKIbY/
	Rx4TXOpYFIte+gdmmuOez6ioBu0+IO5g37A6rpzefCFoVZ5OmaKqy/e3K0A3P6OU/YJUP3zUcBW
	nH04KLm5EPdRxGb48TIhuIoBNutaO3l6+/94R4jjjBrJDozZWTfiNFbAzuUQfYz89k3AYZGiZQe
	/5OkU9ekvDaHhPeE66zQwDqYL6n4XtAnpsVNapVAAAdscR0GiVCzMQokseUoBC/r0YdgU1KPFdH
	4W0zzYO4OzLiW40rmv5o1v0qG9yEAH+QX4VFsHhsEOiR78yhWAlGK+jKgf1BNTO4wV1lo96YokD
	VHU7db/GagSV62nVoOa3bdpTaKw1yg9DKycKZViQx0adSEJPvh0Ltsnu41tw4pAP0rkMBbmuaYe
	ZNfmAxxhKxHPdn5T6X5w=
X-Received: by 2002:a05:6402:c50b:20b0:6bb:a807:c915 with SMTP id 4fb4d7f45d1cf-6ca76518842mr111700a12.9.1797424660945;
        Wed, 16 Dec 2026 04:37:40 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm1773053a12.29.2026.12.16.04.37.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:37:40 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 13:37:39 +0100
Message-Id: <DNM5V5CI7I18.8OEMS240JX6P@fairphone.com>
To: "Konrad Dybcio" <konradybcio@kernel.org>, "Lee Jones" <lee@kernel.org>,
 "Pavel Machek" <pavel@kernel.org>, "Griffin Kroah-Hartman"
 <griffin@kroah.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Fenglin Wu"
 <quic_fenglinw@quicinc.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Abel Vesa" <abelvesa@kernel.org>
Cc: <linux-arm-msm@vger.kernel.org>, <linux-leds@vger.kernel.org>,
 <devicetree@vger.kernel.org>, "Konrad Dybcio"
 <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH 1/3] dt-bindings: leds: qcom,spmi-flash-led: add PMI632
From: "Luca Weiss" <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
 <20261202-topic-pmi632_flash-v1-1-b4a092729377@oss.qualcomm.com>
In-Reply-To: <20261202-topic-pmi632_flash-v1-1-b4a092729377@oss.qualcomm.com>

On Wed Dec 2, 2026 at 6:00 PM CET, Konrad Dybcio wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>
> The PMI632 flash block is a two-channel variant of the PMI8998 layout.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> ---
> NOTE: there seems to be some connection to the charger in downstream,
> seemingly throttling both the charger and the flash under high load.
> Implementing this may impact bindings in the future, but doesn't seem
> necessary for the immediate functioning of the hw.

Hm, I'm not sure if it's a great idea to have this without these charger
bits...=20

Quoting downstream commit 103b127bfb9bde7e65e3bf49e439d88eeec36822

> On certain PMICs, Flash has a requirement to limit VBUS at 5V when it
> is active. This is to prevent the VIN_FLASH from seeing a high input
> voltage. Add support for this by forcing VBUS to 5V when there is a
> notification from flash driver based on flash_active power-supply
> property.

So when charger is active at > 5V, then the flash could easily get
overvolted? That's my understanding at least...

Regards
Luca

> ---
>  Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.y=
aml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> index 3bfa24ff58cd..fe72588e0d24 100644
> --- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> +++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> @@ -30,6 +30,7 @@ properties:
>            - qcom,pm8350c-flash-led
>            - qcom,pm8550-flash-led
>            - qcom,pmh0101-flash-led
> +          - qcom,pmi632-flash-led
>            - qcom,pmi8998-flash-led
>        - const: qcom,spmi-flash-led
> =20


