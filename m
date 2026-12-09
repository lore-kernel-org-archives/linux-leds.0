Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794883;
	b=QQu9IRfhVFoppqYt45Ckrt0iC2Z/RKrdbYqHs7OCvB3/WPEQgKClnl+Uhy7Dkn64OByf
	 Iwe/QgleIc6uv3M6r7/f7wwjSGjEN5k8L4Y2SvprXTC4DFL6IhMvNtITa7EQLHEl8MpyD
	 KoUQPNX6cpneXcE5c26xlwFEGYub7yZVawaxoSlDHok4syUiyvbUZWG2VchqY7SgzHlIM
	 TxlcH3Z3rGy10lFUZ5k3+JRIHxWEMnDNrIMvW4/d73C928B6YufNkmHomBc7Dzzd28yyz
	 3+33Uxr6HCklSg0FSBkxoEFmvTapMb8inQPl33xzbIBtQCsHQvOe68P/eJtTHuL4/MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
	b=v6JmPSS3WS/hRs2Zv8fWkdzw48fOzvhXsrNt8oed1T18h8IzUhyKZkmLiOs2N6SIBcOm
	 GZdyiO8LtWNrtkbLYMr9MTgAnKfvRoe8XylhKGRVt/1M5bJXjAXQkc5gP2bftVR1mbTKt
	 LzfMnzGfh55dinnqvyoSjcjQmTL/SJpI2xQPavsLheR/WC/2dCW9+SyWSjqf4emvdBJdx
	 WgupRgZoGxu0IO1f8vCjXrpdGDoSgL+QSixjqsmWc1SSgGb/XirHMqM5asGvg4uOKgv1l
	 kQFFrlKln3uaAoIn3lHbI6OSGpO8T2Yj/FdwE/BS17LNIKKEu9bnmKm1plpeai7JAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAOsiRmB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTz3DIMc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95243606A31D
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 05:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95243606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAOsiRmB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTz3DIMc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94PhG83769867
	for <linux-leds@vger.kernel.org>; Wed, 9 Dec 2026 05:41:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YBLGndzo57qYJscORFjKwZ5g
	lXDtVsLtGKe+D348diI=; b=HAOsiRmBCynMT7DgfPj2QuP1UOV4St4Nt0i6fnYo
	HVM/IYsYat0FWEa57gLbXZ9hE9m16+SnKFWfUkRsI1wlFDtrcak6siY10Fh35CEJ
	6G6LD/LeZrBEF8qZNw/a6Bw1gkiQHWMnDBnDg/VfoFJ6zHg+AF9soOi/HrU5B6Z0
	C+q4fPqgjrRJ5LLyjUWDFRNNEanwDwXRoFWiy4bYZmFdcbTOtIOGs3C9i5bAFp11
	R0BO62QYTIXrsuSj9UR7VMrMuY/UNR9AA3UIPR55mTaazcyAcBHdGcPgfoT/zpnv
	U4yIKvCwvnt1VKYigoz/z9u058oKGOE7ait+HjrkuZ9wSg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres9u1p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Wed, 09 Dec 2026 05:41:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58400fcc4so134215a91.2
        for <linux-leds@vger.kernel.org>; Tue, 08 Dec 2026 21:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796794881; x=1797399681; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
        b=cTz3DIMcCMLhU1gngE6mmjhGo/kuzVvMTOYFXabGZ7+8zOuFrgdH9kh67ZFDymxmCU
         fY5TZQLYLfxrKf76JLGDOSC1Y/gyZbPEcvP5XPEcVkQtZuUYMbH2i5HxFUvze4y9MDpF
         Id4bnUjC4AYH2NroE1hbvs9UUD0RtyywFebfpKM9drwv4MB5tmzPDcs6Xne7WibIsq+8
         yr8nhO6CuAua6/vBufXjMI+t6VU1mIJqK5DDt4A11wrDo1x6DKnTs7Vk5KnjUnVvbQkD
         zqtZS+42+uJVtYT0os4PTy0hf/ISVrUwzwMEqTr6cZuKmxe7wRF2tkdSq5T+v7r0rQH2
         tXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794881; x=1797399681;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
        b=Lc+4YwqIEXHbU5oZquIiMRkJbU5GqYrGfAsx1vFxgsd5gyVKXtsZWdQYkPbKhupFx6
         ziVYSnkNmr3s+op5h4jWfv8z+nqUDxSCr8ABegqFOnxsrPD8e0DBdyXkEucM1dJLDyXw
         hEgKYEbSYbx0RgptB/6Wq5cU5hGXeI7DSXy3npL6CCmSEkCv6WUgdxqArFSCh6/sPhpl
         vKFHxrk4HdsMZZmdupC+itTQBs4jJIqZJPdEZIH49afGKerB8Q82QZ0rHAdUjGQqL1h0
         yPKJxQCNjJpVt/xIn+ziwozLhqVY9AQgHg4R2qNwtqE8OhGKQ0eGdXDiGDKqi+clT4Dh
         oA3A==
X-Forwarded-Encrypted: i=1; AL+hErGhCSsPKH1BB0aqHbTrX+odDT//rLzLxD/q7KnDoxHAre2F/ebyWG3ie7x+imTSk44PNCo1b8fY4XCS@vger.kernel.org
X-Gm-Message-State: AB4q+uGCo+bq2glgD5nmDUjn+isIKqI7IP90fBQGYAl3jzCi7bb7CFab
	23HeAK2KnDHbT/nrXHogWQrFO94gohdX5ULFYlND/Ji5s+aemz+IID8T/bLzkAr3Kb0EToBS54v
	adFao1ryC2Tv239OenN9koAuLDnGy7rZCYWiDlpfvTyf5WWEnh+qByD1FzSPNMooc
X-Gm-Gg: AZFdTZf2REZzn7cK0MIsmCUjfV8Pl9gfjFDO//jRd5iQAIpw6T9pcem+fNV+qm9M3kh
	HF5Yt+8B/z3cVs+gxzVmlbREFq36fa9ytSMrfsydSRHo/zS71cOSO6C1fa/+w1oZPfNxZ05vyXA
	a9lJAcPfbmMiG8SQfAAQdPtKRTeuP9Y6rGHXh9j9d5uLOD1WYI7yNPV8V5x/LQY7wj1iPBNZyax
	YLtbz0UpF3rqqX/FZ+at7SsUT0yvbAuB0HIs4j8iswHN1ytOqHs4mpiR4bDpOZSL1PwMr7RIJhR
	9dLpsBg2VqQa/IZQLMiWvt5dSj+Bfm3g0+xw3R5XyYiho8UEn4T3nr72NXaFmTdwNzUfpmHGSZy
	DX5T/ua6tf9WnRQQotS3cSjJjaaFfInLnZmR69DnpGKsWDgi4zboBcpOaR+imxlt+vD8Edikh5q
	cu7HSIlnZwPdIButWyGkGqJzTspPMQV81iRcBf53IpRqFkLWyDWlvVY6iE/wFNLEhfen6/yR022
	9YZ5x27hjTa3xfYeC9YIi2H6Zw=
X-Received: by 2002:a17:90b:3bcc:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b8708bf19emr3128299a91.3.1796794881120;
        Tue, 08 Dec 2026 21:41:21 -0800 (PST)
X-Received: by 2002:a17:90b:3bcc:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b8708bf19emr3128262a91.3.1796794880684;
        Tue, 08 Dec 2026 21:41:20 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm435792a91.4.2026.12.08.21.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:41:20 -0800 (PST)
Date: Wed, 9 Dec 2026 11:11:12 +0530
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
Subject: Re: [PATCH 0/7] arm64: dts: qcom: eliza-evk: Add display support
Message-ID: <axjp+ISCgtXipvKk@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <aa5d1ce8-9078-4a71-9cc5-e73a2d81d15b@kernel.org>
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
In-Reply-To: <aa5d1ce8-9078-4a71-9cc5-e73a2d81d15b@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX+sXI8eTvRgy6
 JddOlA0flT4SXKjSgufM90ty0q1D1giTXdqgm4IallincSndOfFkqB6wYsAa1EdyBFDXZzavK7C
 r1XEHaK0HZSvajFPDUr9Xzncj4RWW88=
X-Proofpoint-ORIG-GUID: m4zsadNsJMV0pDM4gyzkHURI5Qj6IBGN
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18ea01 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=NEAV23lmAAAA:8 a=cSziVDP4AAAA:20 a=iE-JTsYvWRF6eiq5fEkA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX/RVcV1PO434U
 iLpSrQJRqEDiD259g4j7h48uJuwyexqMPk+AVJ8XvsiOvzmqRnuTgpUUU4YRPubp7M1WWBku7kT
 uPEX/nwLdn5k/OnuwWkTyIBHweh9oe/R2pnpCTvVPfEMTfnOUrkVFEejezxechZw8oA4IvV1RcN
 thwlvsxBj7is6OxEq90oCgl5PF1FUxfFKQTB6BFrcabvancMe018P0lqJkCzuXdsQQYvpyuSt5p
 nb8lSpVcugWAhD99qa1DlmTJkF2gvdp+bs98jTUytaYbWpbGJOLmfcW9HOZtGwSCDyPpoFzdGHt
 3wo06CJiifYETmRV/JmOLhF4Il9DY2cYGBSMDux7HoaFaeFN2zIEqTSSdBgkMXrZ16e4WKkXJ7X
 nXsJGTiVdPlqM1f/rYkEjkRJghz/J5aCJ15zA1Y4Gk+VrQ2U2eb9/qdYiEoY3GYWnjMNhrT2Yi8
 ifiRpImNMwOCqimrx9A==
X-Proofpoint-GUID: m4zsadNsJMV0pDM4gyzkHURI5Qj6IBGN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090019

On Sat, Dec 05, 2026 at 04:16:56PM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 09:49, Vishnu Saini wrote:
> > Qualcomm Eliza EVK is using Lyra carrier card which supports multiple
> > display configurations through the DSI0 interface. The DSI0 signals can
> > be routed either to the DSI0 B2B connector or to the DSI0 22-pin
> > connector, selected by the SW3.5 hardware switch.
> > 
> > This series enables HDMI output on the base Eliza EVK DT using the
> > LT9611UXD DSI-to-HDMI bridge on the DSI0 B2B connector. It also adds
> > overlays for the DLC0697 DSI panel and AUO G133HAN01 LVDS daughter cards
> > on the DSI0 B2B connector, and for Raspberry Pi 7-inch and Waveshare
> > 8-inch DSI touch panels on the DSI0 22-pin connector.
> > 
> > The HDMI, DLC0697 and LVDS DSI0 B2B connector paths expect SW3.5 to be
> > off. The Raspberry Pi and Waveshare DSI0 22-pin connector paths expect
> > SW3.5 to be on.
> 
> For more ~three  months this is in HWE branch, yet you just took pieces
> of it without any coordination.
> 
> https://github.com/qualcomm-linux/kernel-topics/tree/early/hwe/eliza

early/hwe/eliza branch was not showing to me until i see this link.
But now i checked, the implementation is not same as what i did
https://github.com/qualcomm-linux/kernel-topics/blob/early/hwe/eliza/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
it is LT9611UXC, what i enabled is LT9611UXD.
 
> Best regards,
> Krzysztof
