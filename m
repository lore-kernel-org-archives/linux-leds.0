Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128931;
	b=l7TUfYneF3HfMiSkaKiCBbFlZqAassu2kF+yCDwviU0ec4A8wRystER6H8ReDaZQEkz7
	 0HxEyJFsnX4mwjApcymEPPvKsHx6kALMybme4d9927Clu6b2OWoTl3fWMwz2QihJb6g76
	 bC5XGXe85jxaepdSUZjdalkp3tJV8ZQmAnnbPQi2VEKiiQUBxsy+Kot86Z2/sUQ/U35fg
	 HazxqEsiC2YLXASvE2R1HV1PylC74PNCF4KPh/1tUIhfjMvOyo9QwX75fYuiMk7HDY+A/
	 UkSbrs4GBKlmUGzldOoRk/GtD0/s4rS2VaPxHgcIlBexWaJ2jvlmCrwhVeyzeGYMweA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128931;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
	b=3dNao1Ud+XgUeSGtzJKyulcafhrh4Cur1YNSZszDBE5YyEQwS8O4+coIsFTX7c3MZ9Bz
	 3QMKwUV6dueraBwLtqOsEnvZOn+xAL0nhWQCHcDM7FsLgObmqd00VZNcI7ooE+UJW90OE
	 kkk1PUywAtJiUlxqZWtc9ZW3cj/yEiFWO7lUiHZ8nNUuhSAzAsb+olnSum7fj6nLb5cMI
	 L4i7Zo2tUNG1xqPhYbUeApyDpVcu/G5gD/wnZHnyqnaFzKGk7EOXNndjDMHMD2BeXQA6H
	 sw1DGMHxxAXGe55cmu3T57bJDNDXe9VcFde08Fzu3wjKfFva1Wh+it+gd9x8ZT/v6yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KSKqkStv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eV7GVSAg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0310C606A332
	for <linux-leds@vger.kernel.org>; Tue,  1 Dec 2026 12:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0310C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KSKqkStv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eV7GVSAg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ARW2h3032823
	for <linux-leds@vger.kernel.org>; Tue, 1 Dec 2026 12:42:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=; b=KSKqkStvMBY+Z5xd
	fsp+yinA/0X2r9cOJS9g02FJ+S+g25R2bgJ2GjnzN7WauTbIN5zRQxj2vRStrIb4
	AbWLG9OWuoNbGB56XVFLjlz15jGVFE+oVxQ+oWFyNkUazIXq+o4Nf9oLcogd5ZPF
	5h8OihLiP+8tsVW4y7scc+76k5EIvuoUjKqUD5CrxPQGp7FbYuUbAQ4iM8omLFLd
	snu8mqW72C/+E/0WuOVPMBljmc1kZGif8OnveBWS7jjEUiaRAX7BT55Yt5b8jc6f
	Xne7gfQg4lvYmzZfjXkToQDGp9rIKz63FBC787ejPowAQdJqbFzTQmhLHgCYUiJH
	20kaBg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1h5ab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Tue, 01 Dec 2026 12:42:09 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5eab0ea26afso467975e0c.1
        for <linux-leds@vger.kernel.org>; Tue, 01 Dec 2026 04:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796128928; x=1796733728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
        b=eV7GVSAgkdN8u2gCE9aCryUkv6WnQwNmp/OLtsQ8v1Cb3Nr34nUmpv5CoMNIjMMMUf
         ENVXQbGxkBfcQodLQ/YKRw1xGcLZNe/gk2/FTwLJRUb126J1ZKR4JRkWTuHxW+Axn6CL
         QBf/8UJot1QKQURez4LlcZNDWJuumRFHp1lGpib3/rfymo2lWQEtlKsXkJ9gygaQc2qz
         DzQcK75l6Se2K997RkHu8zgsdM42wUEVFdHD7y/Na7LzIhE6aOdeMUuwnX81d+gDFdEm
         LQTcdID6myfPONnL9y08sCjvgEXvgtwG8QY5Tx4RJb6FGhwSzliAgubufqJDKZ+T239x
         +Vdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128928; x=1796733728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
        b=iekkFXkA+h1H4HVSvbQkTRz7JfWd/4WOhyk0FAH9yM6wQgC0cttJmWKOKtrUbiNQpa
         ZDoH019CY8l6UN32KIdWraKqIjIY7BgVmhJOaGTAAMJAejStDOiEKIp24GPGX+qlteun
         ZXnP+3Z2gWmlbEJr7s07JJ30GrO37AG2p2kOJROnLOGhdViN55ZRMDcmnGUtOUlsLVaH
         7mNmFgrdKSQnsjCyhksTtzgRW5DOK5/0jEiKdSd+8C5q0C9BE8ZxNKz6XlfgVugtOXGa
         34XJGX6CGUCg4gg1mb96yfr4xc3t/QRWoEyPOS7/e32RPxptbHWUq6SDbVDoGkbg2uVJ
         kqjQ==
X-Forwarded-Encrypted: i=1; AL+hErExW/LtOsTBrlK6hYLdctWOhj+rpF0sYkhM/jNC1bSMSNx98FX0AtkYCv7xP/axNwUFg7+eIySW/6F5@vger.kernel.org
X-Gm-Message-State: APuU4Z9z2LLlCTa9ewtn/aWOVdL334sXCSeuQUc79TZ5UobrVyHYXLsq
	xoFX9VYZDD3+dnl5IUA96mUledusgX7Sb1wqo9PbcjDKrhUSDDEv1/GogspXjRboIZP7TkgO/x8
	FHrOBy1W7SjbCMFeKpd7RvzfE3Xm1Z3cjcQQo3ZPi2QEC9nNhEzPTk2bTHxcXRgqy
X-Gm-Gg: AZFdTZdfrCbKSODvYDanAvPtUCPlbl5aGopjYxrBb0lZTzDpJuMId8mFNh9ISIhHQ8K
	sQ2DYlohA7d4W96jEAXwUU1rmIRQULkfqtAEqSI9mY3b4PTlEloDDSVnntbh/DiQw+OoX1ReVNC
	JCb2EP6yFGwvFSue+LiV7wC1wNPo7gc2uD26sQ4lNl/RO+PvI1aFKJE+kQgUHplqYaW9TCijRDu
	CY3GIeayg4tHBioETYk42zpNcA7TbY+RjeG3H7LIyGCy6p8Gi8DlT+eQIRFRTzEQoO5G7YUguz6
	MmZbOSPPJ44S+6x4P3258rq0TKAiPsKpDA3dQLv6Ps5jjySDohZbaYKHvq/sRo+WhHDoxJMvdf5
	82rApL82q4D77uu3uRcY2jo/+bqqqjk5WG/KzxYFYGifqlhrQPzQNVwClqqZanlbmPDIuxQ==
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27190534e0c.2.1796128927946;
        Tue, 01 Dec 2026 04:42:07 -0800 (PST)
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27190509e0c.2.1796128927404;
        Tue, 01 Dec 2026 04:42:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm745302566b.47.2026.12.01.04.42.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:42:06 -0800 (PST)
Message-ID: <8a09362a-9af9-4bbf-9f79-0d9e0b97e9a6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:42:03 +0100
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
Subject: Re: [PATCH 1/7] arm64: dts: qcom: eliza-evk: Enable HDMI output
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
 <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mY-q2tglGxds6tnJu9WXU86WwuzygbhE
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0ec0a1 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XAHeFqa5xZcXBYcoSkkA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX3gkhBYrzT0TK
 jFyo/Jq+nrFmAeGZL+813Pd0vk4+HO1I+4Hg3z07i3og3ESyclAtJpERDF9CRRD0e7FTRh05xDc
 0VL/nhMeGGU3fcUKU+2e+y4zyKHpRos=
X-Proofpoint-GUID: mY-q2tglGxds6tnJu9WXU86WwuzygbhE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8N7AuoabJ4H5
 OhDj7OB0/JAPFtMgWVtfCvamsop1GiEpm9+f4tyCU7w8krYm33cyJ3B8ReliWmFFwYdDd/E5v0D
 G2eICYHd3MXml41KlV03nOVoe7rGu9BauFMs89OWRNDru35qRM8VALgxwKx9iZP1Wb3avq4hAkG
 IPh7x7eWKJ6rbqCQH4zbn9MDv7treZdPddhiLonCXrIfbuHC2zxKk4OvCnevEZj18x0nFVf55vh
 GOg6ooLHFRcIA0e+GdsFIEE3nUE7J//d7y2hrX9VKpXI/CZQ9OV2xVDPD2nX4+7xNlnwsNTrLf1
 yjBjh3YrEO87y5ToB1hSewvGWqVo+JJROMZCKGGOtiex4vuyKcbrBqI/xLvbd9gZreMMCd2tlZr
 v/Zfi81x+lw/HRpNBGgF/V2SHofe0sMf9sHQxVoq60O5BVj326KhxFVwk5bxx4p31GvBKubpAzj
 R4pkOsAb643kjDG3VeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1011 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Enable HDMI output on Qualcomm Eliza EVK through the LT9611UXD
> DSI-to-HDMI bridge connected to the DSI0 B2B connector. The bridge is on
> I2C8, with reset and interrupt lines wired to TLMM GPIO16 and GPIO13.
> 
> Add the HDMI connector, fixed 3.3 V display regulator, bridge node and
> DSI0 endpoint wiring needed for the HDMI DSI0 B2B connector path.
> 
> The HDMI DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
