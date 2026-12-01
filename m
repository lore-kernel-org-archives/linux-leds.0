Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129005;
	b=Otn2p6kyyI+kfo+vL1ip/qp+yTpwq0x8TD/asbP9ph4o+Dnmy6mRzald+QFYlKIvHfew
	 hxi7PGzc2z4i5wi0o2LPgil0wFQ9NKda9/2FPF0UPNShg+LMZ2Qh1prE+d4Ix1k/DNCFf
	 D58NGd3JmLerv0u+bXoHSoVggx1sgmTjHMKfL3FUTBS5UcKKI6MKKMTjMS5g7kOeexhA4
	 dfIQAmBjL67rxyNJJMKdBUPUUTRxTZc6WfJx2X4L+D/QU7eGKR9b07zAq0cspnDBxPH1f
	 QjN468KFHCsqjrQWz6WfVRBXFw0fjpAt59a0Qcb7bAW5QXAOTfcyQVEp5MB2yqpWsjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
	b=dyH9kyWuzniPDEwb/Ghv0L2d4QXQzwcE5TVkm8tOl7LEmB7HLV1Ub72JvtPRAwc2zLRz
	 ULQzc75HjPGY+fZs/ZhKaUXzcQzIGJX+3fMf8cFZQImB11fqDMeFk4kEiCfH11y7s/xDt
	 tZyfB6zckfYSCD2A0wpoOdfqyEpn6F9bgUC2qWrMV9nw5lrYzy7VfyaU9YaBtzpAjeA2c
	 8T3Srvd2i/Mt2jyIwounIm293MXeeqt0jP9t+aJS7/AnmdjaHuFpF57U2h4/Bot6DAUpk
	 gbfj467ao4qBOY4/SLI2i7e8mb2L+58JSWJiLh/MjObKpL7BPcMJyEV1S8YTSucL8nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IB8SfMW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqfLXWiT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77E8606A31A
	for <linux-leds@vger.kernel.org>; Tue,  1 Dec 2026 12:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IB8SfMW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqfLXWiT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsOVM3716704
	for <linux-leds@vger.kernel.org>; Tue, 1 Dec 2026 12:43:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=; b=IB8SfMW4gIROyceP
	1V4KIQJKrp0fDLlXkfxSeTDOtx0Rv3W4Jh89/UovXXZVD9y/5Rrmtzz39aqcrJot
	QmRPfN8oGqGywX/v/KUpwDitehdbxD8t2SHHniORvbxKpRnaDld9w5eUsW8dCfh6
	bZk+bbTCIceV/lbiUnp2NY9l3wM3sPOJdoDBrp9BjlWxucNop9MASImIgnx/mIve
	WyRsao74y7yK7sEIDx0bKeVey+7E8ieKvv0fjPKIyzc4zCEhbrC2kVUJccVVXU6V
	++ybKNv9QiHSIR9W85m+cCJ5BA3cU9EyLgLSnnt9/RdcDFE47gJK0VeyZtg7HI9o
	N7lYUw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw78d3n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Tue, 01 Dec 2026 12:43:23 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5eae4d7ebd2so409279e0c.1
        for <linux-leds@vger.kernel.org>; Tue, 01 Dec 2026 04:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129003; x=1796733803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
        b=MqfLXWiTu5SscIAcDhAozAPwsA/PZq3CGLJiYxN9wESV/ESFLYed8JJDUMof+TnS0B
         jRRbnu/J7BCYn8WZH5Fk6e/R7EGhpdsHnuic0RwkAA3mfH44pdCV5vynzzKoALNH3Csc
         mi0pivLnjiISO0E0O+RYJxdVVCeS49sLiNLoPz5DNpZPQDeRqwJE2JnyCs/8lCINDsiJ
         1otEWDmy1GUwjjMTVAIHQMQggzhz00lhllxgjQdTN9izHcjlJ+Fj8piPDBM2w7Ysz0AE
         VRhCgQOKWLcGR3AOXkQRb1Knk/JmWWbbcOmjLFZWBIl3GL2KMd2w4HlPCngBxX4zpr9O
         XZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129003; x=1796733803;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRhsQ1F+sOdgh67RA7x2I5gXSDm3ty1VmuI0OzxLIvM=;
        b=gjtlRY8zuRtYiMsI7NoVM3UyWpX2fXDDkKo1S6Eg7j4YXXM9OGIZsWL42/2uo08hDl
         gSmuGupPqQxm3/vrMLcAZHhRIfiPTezHjYjf7kPRx0ruYtRbEKhXBjwBZN+jT5kFsNBp
         hiEiJviSjVl16uV+FbX0bDUcV9/L6sWNvo/mJGveC8G2UeXGzNbNFdzbaglvZZOhulBe
         guIJW7/j1tPJi9Hcbv+6mLg1ZtNvUXU6T4xhZj3E1sjsjnRdIaGEccuFFOHVfuymFpqZ
         mJwcY0wWQXgK1gtpSug5bahglhu+fhveXKtUvSHbkBSYh+p/n54aNfBhqb1rbZfeDmkA
         AbLw==
X-Forwarded-Encrypted: i=1; AL+hErF4nsD1JvnUaLdXNZPNKFjImqZC/KxyXiIHgODFfKXE4AbsnyfD0SGwY8CVdKg5TJzQv/4xegNCJgK2@vger.kernel.org
X-Gm-Message-State: APuU4Z+a9ECJ0nSlOsPMoRcmxG53IBRZ6X3knZdJHzvWBRf5QNRzArCx
	a/8SXoeFKPqPMRmi0HZ7WjhfKKOvGZ6xc5cABbobx3ROKUaQhQyPrG/Z6PLFFLpFFJhWp2dKZMG
	Jm0UZ5oMMtUOrHOGyb9jzqXJGgXnz3g5oQaUunBv7d5/A3uK+1i1trKrvXrF5Nm+I
X-Gm-Gg: AZFdTZe46FPUvlGPgFFOONgYaKKlgRhy76t3FDdtHux0Zb46xgn5vP/rFz2QbRHBbkX
	mkQ6TWoHsfAxxE9kgvZX5pJalNjcou3YuVIqgpeBB0T2cQ4HuXB2+RGmjJ2YaSWQdAepTGE2dRM
	C+QAQ102bB57u7MHF2ADgiAgMTQO03kW9U4avw+biWQl0ehPmZl2u1sI7+/C/2snz55deEs+LnN
	JC5UTFgF1BwnVumu9SHdEbXmt8u+iIc4rMNdDihmqDZ8Ge/g8vseRcFfex5mIcIFnZQHPuY8XIC
	9cnQbEP8Anb7tVlNtF/860474i/LeBGOL58fohTn98rME8AenVVRh+q4J9OibmY+A4erMt3nsoa
	trxIf1a3azSyr7Nwp1Wo+Z7HyDpOtSGNnY6vheNl3I3BBZBCOy64WWeCnoXLS32h5XytT8g==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28100437e0c.5.1796129003199;
        Tue, 01 Dec 2026 04:43:23 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr28100410e0c.5.1796129002797;
        Tue, 01 Dec 2026 04:43:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef9395sm602135866b.17.2026.12.01.04.43.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:43:22 -0800 (PST)
Message-ID: <1e46938e-a3f6-4708-a74e-3865e53f2276@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:43:19 +0100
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
Subject: Re: [PATCH 2/7] arm64: dts: qcom: eliza-evk: Add DLC0697 DSI0 overlay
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
 <20261127-eliza_disp_all-v1-2-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-2-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzZErn4cKqnzQ
 mckrVHGg0V3i33C1QH8gDmsvAImGJSsLjXJRZyGCIi9g72/YUoVYuSDdsm+PWEGrWRipUHXuoRv
 N9qre6Wj3LxBmdwrwd1XiNR2EpVg+2vyru0iiCYMFCOj1DsJwv/BsWUP81UoXw5K72I7EtXTct4
 zKGAKQlKumTGRHlZNch1AnmvtR1eUh23NzVsy/pFZaerM0Qlryc0bDSRh5WNWukgubL85oukqGN
 5M15BZSjwDNHLwHGXKtsT2MR83gyBzmdJ7Qpb4iWEm4+2xguBfacqSd/WlZlLL5gCNrvC1eG4YQ
 BZs+SZCdbHNCLFpa2Go0iAOhN/acfvq7RTOQsKOQHtRd8aXaE3cZ0HfteJH14VbyGORAowBIcWQ
 QT6f8LcOLppyb6nmtnuVCOT/xvlTgnijWcxzeUXeiqOMFB/7q12PDE6QMlimSgxKJQSNuE6nopa
 XJcdcP0dKL0bIYYF6IQ==
X-Proofpoint-ORIG-GUID: i6DUyDUK-8tOMGrhS9L5sPGZSwba5hqG
X-Proofpoint-GUID: i6DUyDUK-8tOMGrhS9L5sPGZSwba5hqG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4/y/5wJXTDWw
 oRj8eK0OYbnf4uITDFOA1nf3X7BNc3KxMYZLal4H1b4F8560qltTGOvHPaONQdFfnaxhJNEIP6w
 jjAVVXz5IAygRxMA3xRIUlSoEfMryDM=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ec0eb cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=LTjeLOiVVxEq4A0mtWYA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Add a DT overlay for Qualcomm Eliza EVK to enable the DLC0697 panel on
> the DSI0 B2B connector.
> 
> The overlay disables the default HDMI bridge path and connects DSI0 to the
> DLC panel. It also describes the panel reset, TE and backlight GPIOs and
> uses the display bias and VDDIO supplies provided by the base board.
> 
> The DLC0697 DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

Valid sashiko comments

https://sashiko.dev/#/patchset/20261127-eliza_disp_all-v1-0-a18be7f65fd4%40oss.qualcomm.com

Konrad
