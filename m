Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795290;
	b=18LovIM+uFORVyFn/meBWrxAolH8B/CqV3Gk2766ajSxMIrWp1yPn5Qqoe53p2ivCbH+
	 13wUUd4k9oPaS0CbEg1cqTqNqfj17nIMYoCaYes+ABXJWOm7SRaFUEOEsRqczqMqG5zkX
	 6gBmouVtVo9XXDgwex1XA3o4TX2FI4H8IimmvFmTNERLbj0oBvTG7jI2ddxsO6JWnIMgi
	 TygQM0TNGYq/yQgO0/NbLgOTdFVOZ3a7K4Fu5ItxMv/GnUGSG7csyVy6CAHwDvMNQG+cx
	 iLkWYxHLi00gFtCYkVOvz6gzu9jNBnjxRP0+a08ntOyLZ4jfnxBjUMFVSXL+bUaVMXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
	b=YIFox3YH3QD8s8LPwhZSpdX8uI6UEmA0gvmrIpsGIIlKF4xY54bcwldM/Fgoa5yTp9RL
	 gB4DgHLsQMXy4+7FYFB8kKepWrOZmEVJCZPOIEJfUilPiUoNNbKm1zeHRr3dYt93OgwQk
	 Uzu0e/au34cYTLoRmRO/i1KpTxSTYaeJf7E3LYdZegU9DecJ10q+YnPQJDoNRYp/p7nTD
	 KUAkb+5ihK5hjf0JJnPmvdkDBGUzx0cB8fEYHtDOXPfA213fplNslahoJWpeuAnC6k6l0
	 Bf1aoLJ4GYWrxTzDv9eGREzZBjDmfV2yLq9rNbq9YfBvuoEm6Z2Fk64qn0hSEz3ZDew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1a0He1M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jz1qU2TW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E63606A330
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 05:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E63606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b1a0He1M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jz1qU2TW
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B90F8kR2292387
	for <linux-leds@vger.kernel.org>; Wed, 9 Dec 2026 05:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1ctaUL/3UpYSlITWw+OAeYAG
	OdQA6Ot8PV49kFcTSwU=; b=b1a0He1MafIYgFjlC75wnZ18zCHnT+kIYrUfAtm0
	uVm7/oKUtjR9QXKa3DK8SkCzGlJdcVblE+0EE1fPmch9SS044cg1TUFUeTD7b5wx
	1PIXnjnICbNq1e6ieASrZ6BND2syZgOQDUZ4xSIPEN3egAKaI99FXfu8G7udfHa8
	UDbSYWYz9leIV1aP2iYrW21H3MDn+nlQfdrVV+ounUA7tSF1LRnL1wpyj82EhpUo
	zATWEz+6SNleJRZD46D+Si+Fbx3hOio24C17y7vxT9o/FibjvWKUcekiYyNFN06a
	Uliu8fo9Xw7eagpZwh5vhwFwVfryc8n6swmRvsM+jLi5Rw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a8yjk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Wed, 09 Dec 2026 05:48:07 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5e8574384so8179a12.0
        for <linux-leds@vger.kernel.org>; Tue, 08 Dec 2026 21:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796795287; x=1797400087; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
        b=jz1qU2TWcCnNQa3E9O4xkibJOB+jYsGm39PeizbVSBLXqoRthDQWCUoS3Dwq6UGbXe
         a7n2X3jvvKTffa0zGYD19mFvdDVvfd/Zy2PVbVx98w84enpVNUVvj1GciSQGgt+82fTU
         rz7Aj8ghJaedW3r7XLv698k57pCM6JI2F0dfo9+5PZa+xWSW1UiEqtXx36vmbEFZWprs
         y6Cw0k8x74ySutuVHVBt4+GeroKoMRZouJ2HTRBw/U7mYtuAntqksFbWQMV2IBz+Cz7d
         Yxn15Rk9kKknDX16lCDjzs3uCXMV99rKC4c2HIfxpdUNlUJNHoFXNWBg8vKuPqdYVNBx
         Dt2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795287; x=1797400087;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ctaUL/3UpYSlITWw+OAeYAGOdQA6Ot8PV49kFcTSwU=;
        b=EJqvMfOpyK2QkKj8mMs7ROlGzBeFMSBvFID9pfJx4z4DG2/RhTXrHlQUlGsjdYDFfw
         glyjvvg6woRSOizvSoWvpL/Uc/tMtGUxQBwA88vEBNot1Gtz+UVfelHFUOOdpKJYweXq
         WGIHtS+pEolAOtkxVtic3+F0kOvAqKj8j9pg6SdvFS/w16CFWZ+tV3kJ8417ROXgwGkH
         /nw7ci6QztaX7rxx+6hWi5y2KlLPUDbw8s5Ir/KoOoYv3l9g6wjB7AbhHbM3+yeDbqhb
         kUAxBxtI9N4OcPj2GsMCNl7BuFmMPsVnXen3iYLdjW4QJFgIsz5gmmuR3de53rJiYUbA
         shlA==
X-Forwarded-Encrypted: i=1; AL+hErGOXt3E2YeeGF69JTEJlus3oq1eXbpbI9OcTaEDy6hkam4qAKxyInJwF3dZTTFdlgq2sjd7V4QDZWKu@vger.kernel.org
X-Gm-Message-State: APuU4Z+HLv5iqhMEPMydUUnzPtH5kxuGMbUXe6mS+T1RC0I3ZhVqrAn6
	a1iZ03yGNM5+478QAtGejDCisFwaVxEqB0oPuXwSqCcyMP/JUQu9DnKwviaZinhb/w+UrJx8O1T
	EcOA9lAALWPpfSUVWWq0jmeY4s5TTy3OkznLS+t3XY1JjQaHiqSXjfmVWrD5iB1dh
X-Gm-Gg: AZFdTZfquiMEjTYv7Wz13VuRj6uPb4UhyWWIXRv76A3ac0JbQWBrbK0YpG3DtBtsH+2
	emE9ZcZxaU15bv/ZTrlpDTyidtX3ezaJdePTmbS7Qpyd+XU5ChQqcdAaY9hcYmi8Y9HOE/XnV08
	/1JILwMwnvZ/DQ6iEKLBRHpXcfcGjVPooEWjgbOBWyaeTyRDgA3MgFFy8FYvfpvqiEVpKdjEowG
	hUfRXLvb3Xz9OIzxMWld2Rk2+9BnscyIfsKe2UWfKvX1lDmBSFdqgyU4jJWTzSP0ys3Tj7zeZRy
	r/6uxwTNZpMLMPTZo+s0ChqeqTJUroiTJZGBEF5cAj9fGDYftwsofEUcdFv5eXSpwN/ExS3mKt1
	fgVktg2dFw5HYxA4JvMrSCeNB96++Cljy69c3Fcuc4Tq68jCNCN5cCm2fnvDL/Cxlxm2pnLLxBf
	ojCzR/qr+bt0MV4QIWFNjq6Ea0TCha9te7V3tGp7p51N9JFlEl+LKBv6z1AC79ULhVRYum3abIn
	ShtS2GRz1U2pzW1lVvWipn596P2
X-Received: by 2002:a05:6a21:e598:b0:3df:15f4:756e with SMTP id adf61e73a8af0-41cd6b95271mr814525637.1.1796795286911;
        Tue, 08 Dec 2026 21:48:06 -0800 (PST)
X-Received: by 2002:a05:6a21:e598:b0:3df:15f4:756e with SMTP id adf61e73a8af0-41cd6b95271mr814503637.1.1796795286497;
        Tue, 08 Dec 2026 21:48:06 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747951fasm752882a12.7.2026.12.08.21.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:48:05 -0800 (PST)
Date: Wed, 9 Dec 2026 11:17:58 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH 1/7] arm64: dts: qcom: eliza-evk: Enable HDMI output
Message-ID: <axjrjnbzIpYrt4Hf@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
 <9489621d-0435-426e-89b3-329b2293d565@kernel.org>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9489621d-0435-426e-89b3-329b2293d565@kernel.org>
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b18eb97 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=cSziVDP4AAAA:20 a=EUspDBNiAAAA:8 a=kdOmtSX-DK5Crf9sfIUA:9 a=CjuIK1q_8ugA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: uOAtUSitlZaoHQVkZIVf0dnlrRbL7S8V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX+hzpzHrKlwQf
 cLyOM4smwe5rO78PnYIW23pUlyBOotsDD4TjLuKPrLUAl48djncGcp1dQVymM+1AlJc1pMYkz0x
 999jtjfqKfCV1oYkjXMZQbnO4HjGYRt8fohq4CAxU22Iamr/lK0oe+RI0jMEMdZf8w2YL207hEs
 tS92T0pfxXE9om8sgDfyeU84ZduEHnPT3nVvrI5z6pUTEg9IdHhMOVZSob7+UFbbV2rccvZNWaR
 GEt4AE6ZybRi3up8hzwU1+xAZUKP9GaPLSwU/kI7SUrIO+U8bO+PhG2LeaYAJow4b3zYUBGamrS
 ZHy3uPn0FkVQGLefY/ExaHSy03fTQWVMN0H/JW3/119d/5Uz2PvIhJqxPMt3RQ+X5zKWhxg6dnT
 9Shp9BOKBDOT2MxxUWLbmiw7oHKr19cxFr95HSrFpTDqQeHsOJ83P/7uSvNAccjJlassdT607Rh
 nv15ldSMybRhFHOAVTQ==
X-Proofpoint-GUID: uOAtUSitlZaoHQVkZIVf0dnlrRbL7S8V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX7vkiY3fiHiF0
 Sjed1gpEGCjaPonipvyIZgz/k8Xn/ooW8mit4c3yJp1RFX/VEWW692n5Qtmr2mUApYt9zor/uB5
 6ADf1368PryaNB0Ns0qwfQQz5BwYVjU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090019

On Sat, Dec 05, 2026 at 04:08:20PM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 09:49, Vishnu Saini wrote:
> > Enable HDMI output on Qualcomm Eliza EVK through the LT9611UXD
> > DSI-to-HDMI bridge connected to the DSI0 B2B connector. The bridge is on
> > I2C8, with reset and interrupt lines wired to TLMM GPIO16 and GPIO13.
> > 
> > Add the HDMI connector, fixed 3.3 V display regulator, bridge node and
> > DSI0 endpoint wiring needed for the HDMI DSI0 B2B connector path.
> > 
> > The HDMI DSI0 B2B connector path expects SW3.5 to be off.
> > 
> > Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 90 +++++++++++++++++++++++++++++++++
> >  1 file changed, 90 insertions(+)
> 
> Why are you sending work which was already done by me in HWE branch for
> long time?
I was not aware of HWE branch, but now i checked it is not same, some peacies like mdss nodes are matching.
I received this request from PEs to enable for the ES release, they should have mentioned if some work is already done.
https://github.com/qualcomm-linux/kernel-topics/blob/early/hwe/eliza/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
 
> Best regards,
> Krzysztof
