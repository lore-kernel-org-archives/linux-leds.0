Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989863;
	b=tVNfYT/3WyyRLyAOsF8hUC8EWfi7mg4mKFHYzhHd4TAAdrQlcC/ex27iKDttWW0Fu33C
	 1uU6wDZooHTrFLA2Di896SwA8XdSF3qf5yJwfHv7UcxeOuf0vX+2WfHQRtBD8uaBruZ6Q
	 cTFGRWfs5rX14Gh9Li0JB7Hm4Vnvez7CrXx0YGUQbpGGahIxaNed0ia6WL/4NCjPTZjrb
	 IwzeXKz/xKO/SRmMGYcK9h3u9JbKGr8poAWgrjgUX6ZgsJ6sjpQsR3pFkILlwrR5LQR1C
	 hPW/C2C0FF/9szD4KOV1mdytkGiNl82eldJ1yeMKN+co9cT02TamTomHOFV2RhHzCJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
	b=FVHQjGybQE6KxdRRG2dDBttE4YPwIXyHb4yHJx5y4Pf6qCPSakuKYdD5ZM04GIUt9n5e
	 JHX82NXBL9l/eQEIlBynHrIgtSVgm/d3uqro2DkWCGiUdaeyqxO3OqK8piiAxeNuyOVsf
	 abFKVLVyM80WmRRGOIhkH7rZPzNl2BzzleS5cRGetoeJZAep+bjL9ZyDgYuQCc3DP+asV
	 Y84yP9wbjRS/Pd56pqyXv216DR+JlBTtOoukAsC1LUWAVQUz+J4tnp4ljjq68ACRbgAbo
	 9XoxAbOsBwzCuUR1+IZVEyT5X0QDZOgQglNydkHHm8KIvMCkbVVPOwCCktLppxUF3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFD2eXZQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSXay+p1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E6B606A31A
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFD2eXZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSXay+p1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p51E1483852
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:51:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=; b=aFD2eXZQmd2dqmot
	9uFnQYOcFCkWdTijGmTRA0yrQB7o1fDrpi2q6WGTGRgrVQFuJ4XuqDUD7DTriP3D
	LpPNADUvw136L3EGfm2StVuDi/qMNpv7Iylbwec347hqNabDU2Ms3C1Js7oHLmxH
	CEpiKfm+3SGGwkTR54CZIZiba5hwooUAHFEnoGsuGiQTc5fIbYzHdz/qEoKLYfa8
	zboN/H5gc/CRe4NY251aVFreMn2VFo3EekZnWj02OOoco3zFXtV0rRtGXHqThIcj
	6O4bTyuFlREvbTxZkV/5U1hVm6p5MuB6Vj/G9fXjISaWR2tO7qKsHoGubgB280m3
	y3HDbQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukh548-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:51:01 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so2567551cf.0
        for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 03:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989861; x=1797594661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
        b=CSXay+p1bMm4dBt8ErhEuIWFLAcqIVSXd+zZ/9ul3ZV6odEiYGIks/vyBfC2oMgeE8
         KoTmyXcMt0MuoVbXViP4ed5wPBsYQyVSM5lgnhp3nsii0k3G9Sq3w5A3yExScq9/nGbV
         cJQMMmyxOLs3z67OOH6cXu1rMu12PmCIhT/+ImH7WGcgZoPV+sHkuEEqcYmtBw0o+45I
         k4ztFItHv7bs5QFKev+HQzIAMD2XI4PvxVirgvTln6FFhf1LDYGC2poHyEiAB7MMyWVn
         RQl7qfXtGwsanZcQ5MsuOaFwIUtTOzMNgvB3a9r0/q9xn1Rn4teJEfjvp+FAEgDqeI7+
         JGkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989861; x=1797594661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
        b=O19GCoY0/UJdaQtKSGz/LgupA+sHsPJaK0YyumiOzVXTNrCou0htW4YsO1SuvLRssE
         fbIUvj9DTTmRLfEeLskWN7TO4UrSl7nlg1W2IizSnLf37twM2yh1CBuJFL6pOCoYeDn9
         Jw8B7BBbebfOm+8UkMkQTBAs2m3RtDZ8GEPC0aQU04Ga5azZIrQBxbRMY+s3Newx9Df7
         WmIqC3ofCfE6/mMyKpc9+VZFigfd/ftzPcMD4l/NxaLPiRcvQqjK7laZTX0yDYQVbxZ0
         Lte00fquTH7P7oWnMpISlAn565ClkET029fzUl5C3aXBS2E168VDy9KCeCEldCSoKHPb
         Nn1Q==
X-Forwarded-Encrypted: i=1; AL+hErHjH1mvUfIdrdGRYj9l2FtWGXF8TMwgUG9/OGc8tUDAcZ5x1Btp3CtZWsTbNr73/wVnPNQ/2vw1rG1C@vger.kernel.org
X-Gm-Message-State: APuU4Z+eqEV6qJp062zFolFMLl0qPRk3zjqTdZqpiA/KDk1+eBMq8mxj
	EqEnX+xVb2Khue4osF9gKU+UV1SWvTN5WZX/aX7uO8Beu/rqljYYPOoYca+EYaQfsfNrup7dsJ0
	vlo6R3YfWo/lc6d4F7DhRMbkY5Oa7VqiXeRtdu8TQshnciLmmBuKTXt24QRlzNHbY
X-Gm-Gg: AZFdTZccvZqkqWBAq/BwmJNfCFSlIrMPhlnWUMAWaHtb/3hp8K5uf18Weq4b21pAEnt
	gR8zOsl/xL/a28ppFk7tOP+jYSMAGGYRLefmMrZYQOT0vYwugWsIk9Ng9i3BmBssaYUccVyPBNN
	ZsLJQbZpOJgzln8MC7zsdJu4gHgANm6BdkevRUXrhJhmRvQ57qOpyALGRsLCNN05b6v00Pae317
	KCrd9LP+wkSwCpgdKLitFdP1ebUkXrBFOLusMaYlVCifL3UMbL6XGJ1o/NFkLzzqKX7Z+BL8tvs
	SMLTia/N3X2AttI9mBDdv/9jgVlco1vm2GNLzdT6S8gCKwkzymk/xeeFsgYANjEslJrcUJ4W8p0
	vC2k5Hyuz5lb9b4pCtOuDZbL1ka9tA/QOp02drQK6sMEiSwNHVzV9LJVvd11wKRF/EBHY9oc=
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr164523185a.3.1796989860725;
        Fri, 11 Dec 2026 03:51:00 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr164516485a.3.1796989860198;
        Fri, 11 Dec 2026 03:51:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a80sm72073566b.8.2026.12.11.03.50.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:50:59 -0800 (PST)
Message-ID: <0bf45919-d96f-4142-aac5-d202f69ebc71@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:50:55 +0100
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
Subject: Re: [PATCH v4 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT
 leak
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: eXpYgrzC7Yk4mmxJp-2jlc5qFtH_z8c3
X-Proofpoint-ORIG-GUID: eXpYgrzC7Yk4mmxJp-2jlc5qFtH_z8c3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX0Z7adS/nAX9P
 y1UdnBN/VyLggfCyV1XOnjjsDUPaGBGLk8RMM0h4EO8j34R4QkWhA8AqVECdySERNC8uDuG59hv
 p9cvIiUCUt/EClnSI73lJlWugqiUAdz2ciJ7ac9f/cRga+QPKdixyIRfQM8lt7rh0k2XG7NJYHN
 /qmsFbzsGQt5kqYLgn0y0tdUOqVvUE6qGg3WT7U8r43XSaw+AUecbU22sNIBXQwYnv4ez4tu38/
 sJ+NEK+pZY5Lb5irHTcoF3fSmi/raMJ9rnJtTinoZdaGER0n01CPXrZxAtLKXmqDbEaXNFRDuN6
 onIy2prYyN+KK0iEz695GJchYZO4tWFWk15ZXscdOdz+2wT9nIvQfCcOCZUdNoj6GvHAUFn8fJ7
 QwfmEHNiwCWbjKMIjI9FvwGJ92KzfG3IBPx1VNZ1Q3vX7FTtHovE3awtkqcUAEnUR2VYo8T3PpK
 zwucqoP+8Jcoo9jTZog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX/Fu+vGnAQZOM
 rSEYKW4mw3H7/NM9iH538px0oOOWsVdxWS4K64LNowLcHrIhbypecOHhDpu6cx28/CWOODkDJzj
 Z96XTJSlnTG7vriBhV8TMv7nRvziih8=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1be3a5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TNBR2Ax_Vb6X5Hj9ytUA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> A 2-step palindrome pattern is compressed by the "ping pong" detection
> to a single LUT entry, so the high and low indices of its allocation
> are identical. lpg_lut_free() treats identical indices as an
> unallocated range and skips clearing the bitmap, so the LUT entry is
> leaked. A single-entry LUT range is also something the hardware must
> not be programmed with, which is why patterns of length 1 are
> rejected up front.
> 
> Avoid ping-pong compression for 2-step patterns, so a LUT allocation
> never ends up as a single entry.
> 
> Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
> Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
