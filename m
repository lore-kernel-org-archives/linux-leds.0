Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989932;
	b=N9e8bEwuQPfD0X/ufPVTc8hzbsBEDjsFbSKdaTmxz1aIdLeZILRWtMMtpEQ2Q9eCWIz0
	 PqZYXkRmXFxaKYY06t4m5NpIaP4eRjWOYa6kxAukfkw8yrKkwknz5pXK7iMxPIifJ8Eog
	 A+XO/Ge7NA6OK6AV8ni2feIr8/DmSIGqzP9tJFPVI5h1joeHLIpGd5Qf0qFBkN2fZXFng
	 LWEOxHKDoUJom1kjtXMGT3qEOaJW+wPDDLEmfYuODvQGaNVHPqL6W1qNGAn0NNM5tG1eX
	 K9Yh2sa4m9alaexs01YNElW44U68eYBzDwdG7QGmpdqJgV2enUjO+DLRxpszBahyERA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
	b=KP4s34yLGCyVQYAE0xrxV7PBvm+3iBpwXgyfH+zfA/ukLQtJemv4gLEMTMoVS64YKrq6
	 9ScqtOajSEYdMmZDnVpOuDpfBqOhTLb/kli68HuShtgKmshbZ2684tltU04kW184TSiKf
	 hpt39JiNdwr2gBgzZCUWS8ECP+V1jLL/fV7EyTXKmAP2zTrhkvpOSwj2MXKXSPYrRnV8k
	 eWEbKgbvpAZm9o7tqSwd04/KBY2gi7TVEqIHepnk15ul1XH4r+4kpG84zvXt7K+XvJMk0
	 vJjnaYPGrsaFP7+G7IVkv4c2L7w/cL+RyAHVrFKue6Oi4m3uWyoVGJ8QkeigIDJS9qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lb9vOPRT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUsEadOk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2ECF606A32D
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2ECF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lb9vOPRT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUsEadOk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pWhS3406030
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:52:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=; b=lb9vOPRTCFjNJG6w
	yBj4xEYHpiPyOHfVf352dPjF+Y+KqlP8F4DjBZzjMLxsZBF6FnyPQt/OwY+YD4Sv
	QuLXM9ezJKBvJ8/+ab3GlY4NLAjytCWOjGXrnpAIh4lmT60Ue+bV7+XpnnacwZMr
	pD8XnpFDuyElRYOfiSz+z1SzZgU0meBbPvZ+qXhtmbtKYSrfECO6OUC8gYNRkfFV
	SF1mW3bkfSNKoR9hqm2+MAor6XJ7gZIZ/plpqAmdcgdfjNijN27pPDzUbzFmNiwH
	QxD9qfjXB/Ucy/bjFxFybFNxgMHELn/Hc4QDXSdKI+T/05k10e1OpvQeh1TLUqU/
	24E+Aw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbac60-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:52:11 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53635fe2335so1866201cf.3
        for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 03:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989930; x=1797594730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
        b=YUsEadOk55C5s4p2m7f082r/v1ISRRAK/5tu03McsksxDRNXfDllhaMjM6y6dNYN+x
         uQrGT4vfkJoVAAgChOJMpPp8wn+8NRSadS7zFmJ8Eg+2kwo41p+HxdE9epU2Wc4nI9Vr
         tIVsN+mBN1eNOvWWTLzqibWcqV1avgJBKC96KCgUkgyG6q4F3BsaaYRItFSnlYnjcGdy
         GHVjgzQWxudsD20+b+WPTSj6ZVBTQme2BstkGx7LUrvRWJD4YmEjYu4GcQwRWBAsTw9O
         H9RpyIivnR1QYwDKBFhKg/599g/foQeU8gd/Vw/9PWuKZv3lDGGgDY0QptyVGFX4WxcK
         vccg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989930; x=1797594730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
        b=o09dM5QRTASc9GTegK5oZL101XmiHEY7Qohjh5nMv1aeYiBOHbo5TMqL7MYo+Mlo/s
         jQLta4+9OHX/+FsFe0SLr//p7qwwG657dYf4GiJ9Er4O23OaLlI1Uz633A8PKgTaTE8c
         I149dtiRB56O+zlFDglpwnhx4tDIlEzFa6GEmTrp0/mN4EzHQj9XQEUq/68rdjJ+mQ/q
         owV+fRC0ObU9dwG8lPU6vQBAPA3rVfMwbjxrypxYM3fWPdnDy463Fo3kRLexpO5i6/BT
         s9oC6dnhzAS7OteVPH7e0WSqomVzg55y7PJkQRyCA/tK5pC3ueJVX/UjSRQE1pI1bclv
         Sgzg==
X-Forwarded-Encrypted: i=1; AL+hErFINqB6Jrg0Ws6a/PsfhcK5rbs0a7ot1y6njnJXo+7UK668JmUgzsTGLHeahqVTEiaYoS0Lnd9P5t9g@vger.kernel.org
X-Gm-Message-State: APuU4Z++vRWmet5D02+HtkgzoxeFt3y6+/RfXiGyyEx0xSLiJO9znDxk
	Z9MJX464YXZraNyh6XVAcB6GXkuqj+3JZBdDIZSbD6xbdQi3yRwYsFQnTHcuNrnmot3pGFc069F
	bzGsB7jAheS8gMuVkDp9t10610/vjjt1HMHB3Jf0VKLqW8wD8pz5PO+rrRTyd5ojN
X-Gm-Gg: AZFdTZfb++6bLyUqOzlDknsCagstCMRaiGOab+qhzq1HU31UOm6UoL/MXOB/1Otqq83
	/IDqtDI03dJ+4owlbDGNXdkO6/is0MTar121mvYQkA4CdU4ZDrw9WWlPP0h/Kp9A4utCPZ/ajzz
	ziXzcP3/dKimJD8rvbX+T6eWjROQxon5mArNgsNwhNpAdK2yByeO3gDNMEAmLJbNk74J3BxZfmd
	HnwmEx/uTTPcmU4b7DxHA4v4AkcPATMxTUEJCKnj8AUEbDteMkqInPIskRdrspqGuLDsbi12L2w
	rMz+uHQA1xM46foqkRNBrkKrs7zVU8NB+NfeNywa96evLbTJVVMBz2Qac/r7LC+lNRCMFvPmWUG
	soYorYxS7rqBZWESRsHWqW7L2V4UlOEtt20VoA+y2jHt0jGsfEa6AWpk+6lwkUIRw336+NzY=
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38329461cf.5.1796989929896;
        Fri, 11 Dec 2026 03:52:09 -0800 (PST)
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38328971cf.5.1796989929341;
        Fri, 11 Dec 2026 03:52:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm72353566b.43.2026.12.11.03.52.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:52:08 -0800 (PST)
Message-ID: <2dd48696-ad11-43a1-a873-5d06707c97ad@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:52:05 +0100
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
Subject: Re: [PATCH v4 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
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
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX9AVnaYEsb7DI
 ZMbyjQPnuHafA3qp8AuCBK12D0QlawdLyiTgKqLocXNxscC1pVBFXmIiG5AcIhWKCM34jFDHzbR
 VAjrCtyMzm0LY3jfAwAw1Pgpi+MTzLw=
X-Proofpoint-ORIG-GUID: bYzipSh0GHSTgoQ1m1ufveNwE5Ykslym
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXzKud8uKCiZUT
 jl9l4FM9jU/1U4stLXRhEetOkhWnOjKc/Ia2kT0A0X/cNtuh+IhS7IRWIUkLigAVUkJqf8LMFoF
 Li+1fLj3D8OHppq/xfl9dvowBTP5+o+mbvgt1NnQ+ACsW4kSQ3TTmzrx84i3GbtQKmKyXOFur5a
 OUQ0WhrisRFd0ne46h33pkj9DzTIVfuvJYx7N7Vs2vh2lpO7hp0ilMdWzBM3A8SC5iZvlaTSbp5
 t06CEm0RuyRuLo6VbzDLtWa5NauM0lAYURVbygxQetSZMtgCe2u9vgmaEVOgRVdpZCbpGjoLOg1
 83+OtYTjwGW+Tp9/Q0KzQ0WwE9yozusQNwHR0iS8qZ0Ll58IRCM7hh/maeA9IqPGRy8OZ1cVcpT
 8RpKzadaaEnJCzOS9j+gu/+B8bQxxA==
X-Proofpoint-GUID: bYzipSh0GHSTgoQ1m1ufveNwE5Ykslym
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1be3eb cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=TquoZpFQlUlflV0ayeAA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
 spamscore=0 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> The multicolor hardware-pattern path has two related issues.
> 
> First, lpg_pattern_set() programs one unscaled LUT and assigns it to
> every LPG channel. RGB and multicolor LEDs therefore replay identical
> brightness values regardless of multi_intensity, making the output
> white-balanced rather than preserving the requested color.
> 
> Fix this by normalizing the requested pattern once, scaling its
> brightness values for each enabled sub-LED, and allocating and
> programming a separate LUT range for every active LPG channel. Stop the
> channels before replacing or releasing their LUTs, and roll back all
> per-channel allocations if an update fails.

Sashiko points out some lifetime issues

Konrad
