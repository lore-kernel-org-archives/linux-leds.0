Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129150;
	b=bkEwxRSqJhvYbhgeynlDgByfdYR8eedMntEY7IChL+Xq37cOQYI4AScgu8ce9EXt5k+j
	 qZBhiHWxApWN/Mz9ndl5lXkmY3pKBDcPwwaGGns+M3bdWspCVShUeib2antDyb9Ldkv39
	 1nOXSK3vhCKm2Bkj4DQP1duIlhl+C8nAt4m62MnC2aO0dngr4Jg740h32DPsXrz9htPvS
	 gzC52gXj6cW1YA+nDhqdU9pznHhXoMBrTRPpYGMWT1kdJ2kZWZxeEfErxIeo27tAHBcjS
	 WogAd+HV4zvwypFwJiSeZpPHmj7q4pTrGeB/jZs45JNLmcVvAn7ZKeLt9Mez/O+7I1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
	b=ZFewUTx25mdJ5FvKh86x6pIpYGfT7Z15B6djf0sETQuZ+9+Z022JDOXgx9ZVdY0M4o1x
	 ULKLJmeO0HAsHJs4m1NHje3bZu2c5gwc7l9qTwM6EbYdWvDW0zAeARw2gu7N/NusM9y8/
	 0AU+mK4BAsKXPK+/GMzCW8zwKeaAoUyym6CvHnUnvSV0Pko29gh8fIB3k2vxEpS3LlWSN
	 lKhzSVmi0qO3RBSheyeXk84vaYcc4Dzf52Un+/IeSTAHnp5zDcPprqSn81blJSSh48pHl
	 MRRymqKKpVecnrpAFpA3w+1ikkoq6cPXXNxIuGn1M0R9D7ebT7CLwlGaD760hGufPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR72rPiw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJAUjqk0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77890606A6A9
	for <linux-leds@vger.kernel.org>; Tue,  1 Dec 2026 12:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77890606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR72rPiw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RJAUjqk0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsOef3716684
	for <linux-leds@vger.kernel.org>; Tue, 1 Dec 2026 12:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=; b=gR72rPiwvP0FCT9p
	WnHyNS4/Eiw6VVkGj9KQbfx+ylERA8cJdnNnN32pIGJtY6+8p7jF7fWp0dVeJxYl
	EbIuDsv96k51c6ievpdYw28etOPTPWfo8cc2NhCaeM6h6D8m6vkbbj2a/2YQgitv
	qPbSx/fCREiu4uv2CJ1fSFKoTnuEGgs0s1E3hOAWXTeKwRFnOnsoOx6R1LpIouno
	VGkL00OE3TMuV71mN7C8UNXGQf+XK9s1DSuDb5CwaLQjZ0McdM6PYAj41Wymev8U
	v5m+fCgVKkEQkJxWOEPFfRlgRpw4bysYZLVJEw/UJvtmhR4dSfbVQFKfAmOC9Cdm
	dtIR3g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw78dfv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Tue, 01 Dec 2026 12:45:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94964828890so113520985a.3
        for <linux-leds@vger.kernel.org>; Tue, 01 Dec 2026 04:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129142; x=1796733942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
        b=RJAUjqk00B1GJ2bQTvUL60d79HtQihHlDCqOJF0RebBtPjuG85V4qLi5DVv8X99os3
         ACOMmytnWZX2WBawPdqKHuAIV8729B4JYiGCKDkcd1TRCV6sfa5HFi3/e+tWt7Ihc70b
         ylYmqN23HaqlhjdcsYjBGN33O4Ls4pKmjAHVz+E8G0wzyQzKyo6pgyeBKkwPb9qI9kNO
         29AnMCQ/yRs0uTWYoaOTnH0KNOjPo/DmEcxPoYpGXEY2Tnuw2PtsYQ3XuNhZQjk6EgnB
         XrC/Jc9KKMTTRqMJl5Lsbs5EHhgj8R8DuXdbn19enks4GiO4R4NuJUu1yHvMIe/6ulZ2
         3Bpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129142; x=1796733942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
        b=aSkg4R5tyJvWGQQdrezXx0SWXsO+zd3RrS3PGm4SDK/NK4g/ixT2ECq78LxhRh4cj+
         ZbjiAEFpLVHCtOQG1tmRAflHidvLaTICW/I6j6B9LuG3oRAzIRHsnG/yIiVAGSa2Bb9m
         LPov2biNsnoab9jjnjhOhqfBOAYjV05hcg6wq6F55T8qmi4ADegzFVIXppNh1YZaWHgU
         k+4Ks0Wy5UEybDbUkDW58O/1msxYjGbMWuXX3OKYLbmxy2pGPCriuvim5h/y7/OQPqtY
         u0pE35az75YrErLOOUiMB5FH9oZATV0rzQxRdTu3W7vFWSEvsjhkP+j1bRdHlJlWo3v3
         t/5w==
X-Forwarded-Encrypted: i=1; AL+hErG/eclBAfH0/Yb3zNoYJ86rx23Bbg3uhfde2+Djk5S955HUb+F/Vawc4hCmOqo1gp5oEjgBcOFShtnG@vger.kernel.org
X-Gm-Message-State: APuU4Z8hb/0F+0rKbDcbyqBfyZ52jgXzqcNPBtVj1bDmsHZNEwh54H9W
	Fl69uii+jbZB4ruT33KjoYZQ/Jz0p0SW+6+5zdjNzBJ8GVsytBG+YbCm+SNJtGkGwF4EeBVy/AE
	p3InKoSamIkgBrgul90zetPsQoAPitp8mp0Op4R8pB5NIFgbrhu1ec5Ln4jputTtU
X-Gm-Gg: AZFdTZf97j/y3ouI02tmzYxhqZxit4aq9WEHKiTdeYEPaEBfUwC10gGFmJrJ4XjDOP5
	rMsdR5KMIbj3qlW63C7tTl4/j3JfqYkQ8raaFiVeWQ+egkkQI3+BrpUyk2bthhfv6s/5hh2n3tm
	sGxcYuCqN7q72OmLABgkyC9pBqLKIUzCZqDnrHjcGRHkGT6I50UCdZSj3k9cYhTfTBMVOWQP2jX
	kJ6GertUNQhZnY9LzSOXZeHigD+7sI2i9ABT9BTd0wr1Nvq7SVxvZwwdXzdJBroYYWEIkKpvZym
	oRPw0wPFSu9yHKU8iao/YOU0mOZNS1F4L+N74jXHM1f0l/Kn8CaWXS0pVjk/5Nlfo1XKwxB8Ml/
	12KjFtuPlkJr94afFQ1IEEmb5nVWKYSn4QDwts0hwPK8H0HL2hFNv7ZYT7huB36ooeRP2eQ==
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr339809285a.0.1796129141631;
        Tue, 01 Dec 2026 04:45:41 -0800 (PST)
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr339804285a.0.1796129141107;
        Tue, 01 Dec 2026 04:45:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc0d3578c9sm1952762a12.15.2026.12.01.04.45.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:45:40 -0800 (PST)
Message-ID: <3944e781-fe8f-4b1b-8a13-e88b5f7322dc@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:45:37 +0100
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
Subject: Re: [PATCH 5/7] arm64: dts: qcom: eliza-evk: Add AUO G133HAN01 LVDS
 overlay
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-5-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-5-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX69IuP4zh4Yrz
 kjjiHL14KoJ1VsBUDWvs5F/Qigg36tYwb4psa2YrHq4WefOirWnbrKdoFjghRHWuFham+p+Tsjv
 CwnuvvSwieJcrIRzg9oNJLvE8xr/oLefTXCdpkwAPsrNguwhUbJFOfG5IItu72yH00U2z0SzcGB
 usHNP5JUoca01wnInI9e80Gq0MxPk4Em2m1L3aqg2ZJ9QxB/8BdJ+XUZP0zP/XKx3cZ/fHdYkP8
 hLX0ZX3Sh2C3kvH1JIBI/szbVgYeFRkwrWgK43TMnZSAqm2Lnzw1I1qVMC5wAxFP4NuALs70SVG
 0CAvZo6vmfVUkNeo8a+Sm33ZHv2TIiuKWaUClywJaTQocw0vKvFTZyp6b1X8wwqMepF587ZupuU
 nveFZbHGTM+1PRNYrxQ4p0pCBF07yDp/cEIp94yFB2c2XT9xk64wi8Z6WDQMfce9rYs0SVJn03o
 oA1mgIE5YJqb9kNfKxA==
X-Proofpoint-ORIG-GUID: qlmddLWU_THz-ZwPQsWI25q-S86v1NmT
X-Proofpoint-GUID: qlmddLWU_THz-ZwPQsWI25q-S86v1NmT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX6220KJEDncPD
 IVvEH894ctGeNum7WiGhzVVb2RrowShcP3Y7pHsWhOAUcCRY4TlPRk1vMCnqJvbvaDlfceAnAZW
 AetvqSSkaBpMhi5dcyZE8tDEhYj34Ec=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ec176 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=uD3qRHRxFKUBt5stC0cA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Add a DT overlay for Qualcomm Eliza EVK to enable the AUO G133HAN01
> LVDS panel on the DSI0 B2B connector.
> 
> The LVDS daughter card uses an SN65DSI84 DSI-to-LVDS bridge on I2C4 and
> shares the display bias, reset and interrupt lines with the base HDMI
> path, so the overlay disables HDMI and connects DSI0 to the bridge.
> 
> Add the PM7550 PWM node used for the LVDS backlight PWM output.
> 
> The LVDS DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

[...]

> +&{/} {
> +	backlight_lvds: backlight-lvds {
> +		compatible = "pwm-backlight";
> +		pwms = <&pm7550_pwm 3 100000>;
> +		brightness-levels = <0 255>;
> +		num-interpolated-steps = <255>;
> +		default-brightness-level = <153>;
> +		enable-gpios = <&pm7550_gpios 2 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&lvds_bl_pwm>;

property-n
property-names

in this order, please

Konrad
