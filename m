Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515258;
	b=CQAn1AyXoldPaVN8RaXVkzz9oNXve6uS6DKB1e/pxRHfUELTU+C6MamivZXz9yu31Mio
	 UQgyZN2kUd6K8Q2E/hHNxCQfxmtwkXSqpU74NrF1oh96gr419/g3nRXJd5nac5G7bGYrU
	 QjoD9EYI5h4v37SBzN5Q/VE9saSuY+oyZY2eQ+/FTfZv/4sPjRvH8rMypmqBk6oNaTq6Y
	 o0yjxWW8BBZ+Bte2ElVGZIQze5so983gCrSzBUEEZfIW0AP5Wki/nnur1l/00fsZkmYQ3
	 IhNoaSKLmvuV34bU5TA9NSeXRtVw5oqtT5hB1kb91NMEYKrNm2LbpDlXqJtfpjOJ21g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
	b=2N5CLKICH2Qng4Rf0pdNC7H6FE2E/psIBvBibIBwW7vYwUV6tlzPRm3aGDUy0DTQi/4U
	 c7nKuQt6hCze5p6qJex169ITe9UAhEwrdj96/2xozSQpLCZmCQQLeR41a3xwfuCLlWnnT
	 4Ln8zYWZalBbPQ5A49N8pErJXg2oa8KvvIbxHm5TcEw3h/W5CFPtTWNOD3fOC7+4mdjyX
	 PX88oseF/815fOApg6F3PRkW/cU8cNzN3ZsgseicYotqEewAUvWnkbyI2YT0JS794lprt
	 +F1bVMIGgsI2zP1Xzscp1gefikboMMZXL+gwpWjJED7ErsSoPC7fsw9L322qI52LLqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jC2wZSmO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdNFIcnn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497C4606A338
	for <linux-leds@vger.kernel.org>; Thu, 17 Dec 2026 13:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497C4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jC2wZSmO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdNFIcnn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBR9tK3464914
	for <linux-leds@vger.kernel.org>; Thu, 17 Dec 2026 13:47:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=; b=jC2wZSmOLPB8Uqy6
	9EqF+4jRVh20F9ma1zx4QYds5kFHUhEAZGEPmq9uy918MTweXr2TTrHTzmx4OS0B
	HQW/K/EsSI5IVK9p5fGLzjyTj2gFwZY+zS1+eSLv/J+cvB4CQUJ8J3K2xK37fCtr
	D9gkZQBTWABPrKtBby9xU8z0wpyeHHFpFMujEnR9Xd+k1vlz3tPMcQh3KdRcDtFN
	iX7zaabxAx3kyeLhWizEKRmDxsavi0wLA5bmjnmTWl4xC1+455L/4UBWXFB+A3Tx
	fHVUPkj6SiijVO8KLY6hfuKpFb6gUhhlkUYxn0fAnjdSwNm0FuI4fkNrHmsVl4fh
	n0Rhog==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgjb58-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Thu, 17 Dec 2026 13:47:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso8649755ad.3
        for <linux-leds@vger.kernel.org>; Thu, 17 Dec 2026 05:47:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515255; x=1798120055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
        b=hdNFIcnnimKiWlBmdZXg7wOdbMTqGDM19aRCcd4zEZU17p6VetNIPH89hsyaxQTqQl
         022elamqvWGo1o+e6+lx2RK7vBjZ0YvHII7/rtlsonnumpZ1QVBAfQhxWZV2TXJKcvHF
         J3FyBYx23RAAyewp+tUfKkzBUs66lp13SGpOQUCtvzk48G11fTaynCTfl/vBfN5faJgz
         l+c/mzpxG7Vax0QBxqz45Xy+Up691awzANRLRSfGxxdu0dVwa9vGtbb1+7hmOt+Fuey/
         RgWuA2WDkyyziKnc+U0umHpwzD/7bL2ZkzH0q4+GZx8cLIq4ldv1rd0S7TiFVv3xVvpZ
         ICeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515255; x=1798120055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xsH23yFjyZAK09ntKr3kRtGInPKeiqfzfO7NWmQYbs=;
        b=cUa9e5uWJPWV1u96YcSP1knSUKL1S50p8Tb7/9TPeL/8A4XzFWHMV4COelAWVgtKe9
         UoE5M+W+1HW7EhtvxY1T9vyu4f0xejWcK3UkwO/Kk5mIbjR+ig1iMMgSpbnBfNeMC/r2
         WejbJuJtALmm0feyHLz/XoINnbvs11ABjB5x4jyaVHYBHJjIVLOKEHeUbQfn21toHF8v
         1i7SZwdWe3/ZfZuzVBYdBhbipQlU0loZl1gZ1qHr7xIwcfX1SJXXsJXpkEl3dXfqt4AR
         l2MqS2TmXtHGWLp0AJo7jPbSgLlWPoYOvUKJNKHUISI2SNhTlpCrz0J+gw9n4vMsxMuJ
         roog==
X-Forwarded-Encrypted: i=1; AL+hErH4duLywUzBnTbV/A63jPa2ddcKGAguXXQK6QjDDUElR4AZ0vKtdKDG7D63brpu1JE+85zPr5nAQe52@vger.kernel.org
X-Gm-Message-State: AB4q+uEk7GpGRkU4Uh0zIpHSf/iWLf0jWsj6JjeEbXnVcRSa0RvotUdK
	kZH7v+fxvnCn65KvE3ONqF/LimYMs6jTEB71iamsCv4pxEYsoPU1Ts93iV8bA7hieqcqZWpMpjS
	Ig0bF3b3/DrCslj+BifBBpW4hZSTotrKVdclH7wDDNyfVZiwYYexFCCiHaoyqNU/C
X-Gm-Gg: AZFdTZdM/ZeL1jQPj9OTbHNGMwyK4tkv/NiwuIdd6dPo+Jqx8rzsTxLenD74lvmhs+h
	1XYPXrhazvyi3xeCMwScuSTeuSMDQwDrcU3hKGUzLRop1d1zmf6QXAe1yoM+M/Jn93usATDNEZl
	PL0VXRaM9gpnYwo7n0O5VFcCinOKc7AoR8VW45NrO96ZI7T5cI8HJLUGiuSmHqwsSXJ3oEsU4YA
	ky7zF6XIzbzliJEr9uwHU/+h/8Ew/fb5XOiit1RxVONNG1jy1ZBLlR5IafflRoqhncUIbe3GYsv
	UeQnhOamWpuBwSN/Pg/j1luCOL2jOUAtJdnFWZZGboO6wKVwGCNbp1frgyPw8IBaabdSZa8wmg3
	l+DQLJeE1uBEO9S3Lv4acuZmLnuBqdz+E/NXS74kHSufSBlj+t1SkMKVHzib/GsBu7fDGeLiMXl
	G0Ik93Uos2zyvZ
X-Received: by 2002:a17:902:f687:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f548eb9538mr17621155ad.14.1797515255426;
        Thu, 17 Dec 2026 05:47:35 -0800 (PST)
X-Received: by 2002:a17:902:f687:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f548eb9538mr17620745ad.14.1797515254844;
        Thu, 17 Dec 2026 05:47:34 -0800 (PST)
Received: from [192.168.71.28] ([114.86.41.194])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm75258565ad.64.2026.12.17.05.47.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:47:34 -0800 (PST)
Message-ID: <65d768ea-6bbe-485c-a90a-6a6700770c11@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:47:27 +0800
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
Subject: Re: [PATCH v4 4/4] leds: rgb: leds-qcom-lpg: Add PWM frequency mode
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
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
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
 <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qYDBrVcdVMCU8ZWY7hciCxui7ysDiOLe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7BQlhJCHjo7l
 KsfQqPHm2QNE/nF5p4/k+MxH38zisSaIHLrDSrKLhpIWeVNsznZh0vlA6vN3yvYuLBFqldiwk4T
 ET8zNzNSkFLs5ebmoiscbLJNbYHQ8zIQA6T3oBBSmgnB0lqRr7O5A9gW0Y8rKkW2jvN7eDotOh5
 D8SldAQdtvdnUSNPfBdwVELLuLRUHxIol9tdqeMdTYSZQi2Ovb4PRFTTcf+2yPxzq+Zz6mS03vL
 DnsqU+/7WK8Ki2zhbVHahmoz87lJ98qtAxarGbl0y6azpCArcHw3iCcSpndsrJSIQpg+8AHFVl4
 SuXXFuyyFYE7/5qpR9jjbPjUQy0LyW2Tz+JxdVtTV1D1+ls2aGL5ScOJVuLZm4oaqGvWq5nqMao
 UReU7FWPKhvDR4BbZD4H9CNIBXmaKtBbqXdV9cJapHICDeROOIg6I/mDyBxRw5EP0rtI/RwwCuS
 wBlxazjfJ6ow1IryoJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX3j/oen95bH1w
 Y7gNd1V6GO4jSZBEKwYcNbYRLlxyIqgi4mIRtJN8vkQM5ZDWmuEyc/Af4Stlt2HGZRVy07O4eoY
 jjcVS6v47WhfCgaTbmhYm5JZR6TU0U4=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23e7f9 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=14Z+uvjUFvAVHm3tEJatig==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=i9ofsdO374xpHJJDMUAA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: qYDBrVcdVMCU8ZWY7hciCxui7ysDiOLe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054



On 12/11/2026 7:53 PM, Konrad Dybcio wrote:
> On 12/11/26 7:34 AM, Fenglin Wu wrote:
>> Certain PWM channels on a PMIC (e.g. PM8350C PWM4) support a Frequency
>> Mode (FM) that can generate waveforms with more frequency points than
>> the standard LPG PWM mode. The trade-off is that the duty cycle can
>> only be fixed at 50%. Add the FM support and try to use it when the
>> PWM channel is requested to set a duty cycle to exactly 50%.
> 
> Sashiko warns about issues that CONFIG_PWM_DEBUG may surface
> 
> Konrad

Thanks for the review and mentioning the Sashiko warnings.

I will drop this PWM frequency mode (FM) patch from this series, as I
don't have a good approach to fix these concerns.

So selecting FM by comparing its timing accuracy against the standard
PWM mode has some negative effects which couldn't be addressed.

1. The period is no longer a monotonic function of the requested duty
cycle. Lowering the duty cycle below half of the FM period at a fixed
period might fall back to the standard mode which has a shorter period.
And the output duty ratio maybe not monotonic either.

2. Any request with a duty cycle at or above half of the FM period, up
to 100%, would be rounded to 50% when FM offers a longer period than the
standard mode, so a "fully on" request may produce only 50%.

3. Switching between FM and the standard mode would disable the output,
and caused the signal glitches.

I will drop this patch and merge the other LED fixes. I will revisit
this and see if there is a better approach, maybe only selecting to use
FM according to a devicetree setting when it is used for a fixed 50%
duty cycle and frequency-controlled consumers, which is the original use
case when the Frequency-Mode being designed in the HW.

Thanks
Fenglin


