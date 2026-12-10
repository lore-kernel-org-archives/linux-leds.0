Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884889;
	b=QH1ld/bucM3H99HkI0HkTBC6CAycFZb/RiD6zGUVyx8R59/y/AQQ/La/EnyTcqflHb2L
	 mnxtKTmuAuWgH1EeRo0sjYnzUznYiGI/YDNLUbkMcQgezq9DfHDLJ9NtN65ktcPz0EwYT
	 Awg/HaDySH2e8MYn8ynDizzUpzu3WW5MrMGwQknbj+gKM3DlbyeGfUtMYGYRCbmPKxKTe
	 gWR+IhKCVyPlTsAUrP7waIS5YcGwiWHnrzkAc/Py7tFl1OD3SQoyC4bEdPd9dkXwZLCrp
	 HXMj6IHYXIu7MaorJLtHDhDtp9+DPlSqgC2KhSghCdEI8XOS2ORR7Adr4n5HkrfSBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
	b=q0FG/qJOfHqi02nuWeoswyzU2cPWTKbD0NRxUSAUrVSlsr5x/eNhliWTWP7sH41FFgr+
	 6sAFZV/IDHpkyPfg+A5RMTDaAPqW/r9cdecPQ9MCHUhYqISkWbl7MxK37BPj+QSuQYoR8
	 jMri3xgpu9yiGXq9xWfaOHwf6FqhqytqGHuJavkbLEmaKInuKUhmzGJSlo+GAeyj/c1zh
	 IwxuozQ9O/Nugi5zDUaHBbT5ZtzA07W9o/jk62+8VXG+02ddNLTuzSZQLwtWifpF4Wdqv
	 sbQZJF4kkPb2QaDTBHq9lLmXczjeqxirhsrsWDUPFd/C91FjFnQ7txGavpMfCvY6OHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2EaxpSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBvWjiKJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445C3606A31A
	for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 06:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2EaxpSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBvWjiKJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA0BRHx3135487
	for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 06:41:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=; b=T2EaxpSb2iDWrAdr
	922cXE7iqdP3hMwf3tQqHaHCeo3EW3MYebrUnnZW20pCXtp/sonKjuK6SS4wWi3E
	UqOi9WLTFj2XztA/ZBt2fr8s7473EfZF9Xnvl2+jv5Ytzv1a+lze9ZPxVkPvmnMp
	lC7xVg2VmiUuhZTMZGK4yNKyDDtjP6xFnETJHy3BFdHglszo27SkidWtnSUzxamX
	VRRGijXymn1TtnKJRUb/SriVvoRs6IVbLG5Ebf58vrnBujqjNst4Iy2JNPASmmKO
	iNVpDhqBOrYt6fk1ZpbJ4L5Edx+r4qvFJ7gUuYYqk39SsuvFZ/dWYbfLW3K2j1uo
	84l7hQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb522tkw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 06:41:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1853664a91.1
        for <linux-leds@vger.kernel.org>; Wed, 09 Dec 2026 22:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796884887; x=1797489687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
        b=jBvWjiKJ5rSh1i4vUleKk0zt22Tcnb4Z4ruhUaTOW9YuEhe2yvJ+UaNL1EEhfuNGZz
         bjFTzC6LmpJoVX71YXcyadE8oGacd5bS/2NScjtwvjSJcLa4MzcIPrbwR6J893qxHvkH
         Bap5YZcMnfNFi8Tsyu9+1CO2PRPibDaVYbRuhPJRYGI9OifeWli/Z/gPt/Txp7PTsal6
         6Kve5U6PmYdcEpZHd0h962DF6iG+ws7005j5vDqSAfahoaUPDm3OysCnphbWdLHulgNi
         Ztz+1jXrb3LuQ4irwH1t88hidKWpJOELHyYu5KO/myUscffBhxH7w1H81glbsk7oqFKr
         lwKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884887; x=1797489687;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
        b=lYTVScTO1QQTwA4kUPDV4YvPgF/1HmaS6JqiSQgp0N0mC+BGZ57+12cfb+mMLXW8sH
         VsYbynXX94IzwccE4D5l2pb1mp0520ivJoNvLgoI+BEzqBuaBTEADuK7tuF4v35v39GC
         Rbh2PJy1QqzaT5+2nKqFWSilCQrhRvZ3sKBaMPeDLBcNgCXQpy8l1B2e5qOWQCywSKCt
         R46p+wUqC6LD1Q8ZErNTVkhYpIYBR/8SdVg2jHL3TuZL7D3yaTYiDWmMZAy/9V4MO59P
         ZJ6S9DP+icLNh8xROO2Cv/sXHMyzjfP+yuIhTPKSlIoheRq82u8j/Q+/JyZNL/z6ICrU
         s3gA==
X-Forwarded-Encrypted: i=1; AL+hErFkwSEnyu1+AHIk54B1d1/1okypCs3i7uF/Yzy96F9XX2tIUkCVeYLFNJwC73racuLVvFWnZcrHIKGp@vger.kernel.org
X-Gm-Message-State: AB4q+uErC9nWlj7v4oAHTgYbsE6vvAr6FPKJ7fA54oeFRYo02hDguSmo
	fp0B1RW9CIO+zEE4V0XLdF/r5T2zxkSOqyEfBZ1iD927cwWZuuy8q6JuHX3vQRsDgiawq9izyyV
	00WQ5jBOVsilEvJHQeGJXSJm1Gu/g3i9iG6xdoMvYPvApo9FEltAXsSsHkOlVwjiQ
X-Gm-Gg: AZFdTZcSs5ji6bS3ZeGRXHuf0zCebozkrhmOcEDjhOEjUA9md+gHrRuWz5Q6v9GH3HU
	+DAkYcsGNoRjIAVVqjDgCI3epQMpI3LhHvy3b0YAlo98cC+9Icmy84qXMDhrYXUSh6o3REep7I0
	KfGBLsJnP5S1FyfZDsYYzdLSm5ValrIyi68WqgR8QSC8scWml7+1JOSgrryoBnnk1nnMvz/kR8j
	zx2krGkOGOzLY+uq+7Y8e4zugbyFj4gTaGirTtS4V11hl4qyCIUFNV+TGanv1yEbY3k8W2soWus
	KhYHYa1zNbnKws36J1bLVrVQDi4VFxhcb7S6Y6UAbHMf0KDT5KzbIV+JewWjEobHMNd2cFDRPVQ
	jthmvCgX3S/b4/rs4IGjES4I143NRLmlKHmAo+H8qNTCFJ3Iz6I6WW6IgqJQGZDEx+wvEzfOpE3
	2j
X-Received: by 2002:a17:90b:4c0a:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b86f35a6bcmr5716007a91.15.1796884886734;
        Wed, 09 Dec 2026 22:41:26 -0800 (PST)
X-Received: by 2002:a17:90b:4c0a:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b86f35a6bcmr5715975a91.15.1796884886233;
        Wed, 09 Dec 2026 22:41:26 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7aed95sm3214811b3a.25.2026.12.09.22.41.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:41:25 -0800 (PST)
Message-ID: <262e632f-dfe8-4504-b6da-3183d3a9c9b7@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:41:18 +0800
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
Subject: Re: [PATCH v3 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
To: Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-0-f911edd40a31@oss.qualcomm.com>
 <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-2-f911edd40a31@oss.qualcomm.com>
 <179568561811.32537.12779758747288611716@kernel.org>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <179568561811.32537.12779758747288611716@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: lZsw01r3xnwNWRGNxfxg5yb_ZgPdmDNb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX6FRMFm8OkLAj
 J88OxGfgP4zKCsCfkMDEDQAhv1gmpltO+7kbaq/QvjfxYyv+6YiOApkyz6i2yQXQUNrHGASj0dF
 dVURihVsfNR332eXC3DPu2zQMXxNqCTmM+hIT4xQ/tTViTNy7cmd/sq4V6Vo8Hqk8qsJ6rBj/8T
 iFV9R+D31HfwyhR89QnCxFLx5eY//wkhVn0/z39LLxpLTo2E29tBs2mk53YJBzt+9fGGs4Q3NMB
 0ZWHRN2iRvdSC29jTvkJd2OfeZJUz+XZaXWzNCn3GWGlb7zHZm+3X9FpO+dmW9cDQKFR5K9RDKt
 9Z/wp67W5irDNb+hqx+l4sxrI0/9coes+FDB+YZGMe2fS3VyeOupOXad5RzQcgNsx8dt0s/PNxu
 1tE/x+TtZpYnjQLiu9InuCjXW2CBu6rWULYg/mlbCM+S/K/BtTbrsXM0WaTYIEoH4meZz5S5xAj
 KeuuWhb5HdDEXgcYgbQ==
X-Proofpoint-ORIG-GUID: lZsw01r3xnwNWRGNxfxg5yb_ZgPdmDNb
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a4998 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=oKQXMmSqJLTsqkdCn-IA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX6wS9P6ZEwU9p
 v1UfgmS9PveuqUqmI3N6sch9LJbOShP5Fcf+gtrJu6PihAjHsP2dVlv2VQejmJ4gXvSP2S8hZcW
 kq4JO9DtTtrHW89B76Nk1ArL6FXuS10=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100026



On 12/1/2026 10:24 PM, Lee Jones wrote:
>> +	for (i = 0; i < led->num_channels; i++) {
>> +		chan = led->channels[i];
>> +		ret = lpg_sdam_configure_triggers(chan, 0);
>> +		if (ret < 0)
> 
> As above, etc.
> 
> Below too:

I will change the rest except this one, lpg_sdam_configure_triggers(...)
function returns the result from nvmem_device_write() which returns the
number of bytes being written on success.

