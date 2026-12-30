Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617240;
	b=fwmclQIqC4BZwN5U3H4/cqX5yovRX80hm2Yz8ur8DAetDzyr7wQYO0OT91EBsTZKTPx+
	 oyEFr0PY3ABuNMGyl8U7DhBRsutYcejsSpdtJVWKj31r3zIeoogFvU6o3tiIcDEvVlMRi
	 ov7diCCVKoazYIDDKzgHFGLaacQoh5mf8fN8lS/EIkwnpzGW6QxtVSUMWipf9ZlOYl/UB
	 daTFU91rXeyXzSyzv4mFvbVQsLiDVt1jzEc1kSwFpukLe51KGZyrDy9ctRc4Ict3ll4gR
	 NGycXSBhF4zwWqRsjTZHoaWN0LTxI0PhGArgFr9NhiE0BU/E/MJ6jau27JXHNPHO/RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
	b=vTkG1T0//o0BIPTDYs5sm7uR8cLMCZFloNCodD7tAQERXV+3NL56U8ZK/hpaeJODj/+E
	 I/sJyS69GC4YVnMxxoxwD6YDJ5WiV6BE6l+tJzQEqHIdDr7xJzZDVTXZyXMenB/DrSBfD
	 gxjpS/VUXVa3mAaeer3UhPNPLjNy22EZ78BPycZO0I3dgcVQ9A66stPWZ3bcr9uYS8Rks
	 IlUJAr+unOuR2fIHDMYUTZl/vUNXqCwoPQ7szKL3hZEuWU72ur1NhzAE7V++RBSngfDOK
	 7JJaImq0Ogv+twkxzROOElKQGi0Zq/vPH6wNrCSXK+XpoxtM+IcI4CcM9nzeankAJmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMJobYin;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQw5nrQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15FB606A335
	for <linux-leds@vger.kernel.org>; Wed, 30 Dec 2026 07:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15FB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMJobYin;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQw5nrQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a7981201297
	for <linux-leds@vger.kernel.org>; Wed, 30 Dec 2026 07:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=; b=IMJobYin4z6smkfC
	POFnpMGfGbV4FjIxUZBFsG8zh4FeGLcCu1NcolPMKCDKds+zHNKHb8srsaHJXHpk
	zevHDTkbxSpqbaxM4ARncJLDJo22BSwZLbbfk2uszxKrhwWOw8UvlfiGszVxN620
	SwqEocOdonaDIF9kt3m9wx4W2uvfZ5e6cOx13OV0FRXha6aBKSJvthoQrzwYKbkv
	Uiq1M4vUZbl9b/ne/cwoKUurboE9y+R7G41mKoocIK2u1+i2WAIerTVXH7g76Bt2
	v/i9dqPmHAIaq2rey7vaSx4aQ8J6mcTmLUDDSG1GN381DkaJG8kZqFxVb7RWVv1G
	+TRQvA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn89xca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Wed, 30 Dec 2026 07:53:58 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so7612572b3a.2
        for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 23:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798617238; x=1799222038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
        b=QQQw5nrQj4c+GlIX2TfsKvX7ir2/c2B9keaROLwuGSNbhV7ljDSbqvXtWJav4likuH
         Vv6xiIj5AfwcFbmc6Q/6Qf57pGPaeXC+cYFmnQqYEqq+Rnoo6yKqRb36bLagtz2EQvKH
         mZoSBj+FGAjHeDz1RccGgL+TvtfezWP0Nwmot260ddmqiWGqyyF5EQd0kU3L7yuySGL+
         NbJdHUjAuLtlKUoqQ7MHLboFD1h9EHMpPmmxHlxGelMZv0NH2WdD7P7Lvy9A4tNDHTVo
         7qpz6MfdIYQvIWtT7B10RU8GRL7MDJkPEzZhHsWq602yywSXQ8+UIi9BdG4cldKxPoF8
         +dvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617238; x=1799222038;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
        b=lPQ0XnTSjP2eC13jI6GpQ5vl7yjegZaGOhxWSDU4Dld+RxxCwHM91ZbwSskxCg9Dxx
         Nrrg/3eFlvI5vT7ov2AEku31DlSltvifco1U9SUby0im5dT4G8EFG6gGW7WRTuN1vPAt
         a8udK6dYyqW6vhXJOVRZ1jnBWSGB3N5L2Anpek3k28NN0BJAOtK7DQOUpT346buHZ4kh
         wnONgXvATM52rjV3+bbFw7JEENemzWSh3Em4HDNFLH7JpcVtQ+5yphv6S6r98ZGsY6KW
         huEYnC9BVQB9RUESy3eu07IWPwck8Tdnme82QgqhYWmq4gGiMozfWVDy4cdj3uQhdu6u
         4gcA==
X-Forwarded-Encrypted: i=1; AL+hErF92Jy3D59ipXynuljmOVJX6EE/GqQ2009LdizrP2yYGCEnGB3rt16iFvy2XwgoKrfuipGRBn7DDc76@vger.kernel.org
X-Gm-Message-State: AB4q+uEg16fV3m+TpouLQmtjKW0o90sPHjFYpH3c2mBbo/gIcrchtBoI
	hzhhvGeZdE/uX1JVnP9SUKH6I7uxBNUk8feQdlKgpRCTSpfwo7o4v/n9wIfsdGCBJunDU1GuYAt
	+VHvzl6X2CvqjbaLTiV09UM6/Lr0u9NpnPcMrDjApCXM8bZsCnARutT4TajHAi7pO
X-Gm-Gg: AZFdTZeBegKEtTxYcO0bZqQB8pOwKBQmr+q//HPBVvV495utXHgLxulCLg40dVLmRIL
	9CaA0q5AVh9v95uMK8UyWDOK61xQINhw0RRTwpx7lRvF56Z94TENVU1YWkIoOjOfeU1YUt7ZeBb
	Tt3YxxYJCYlgQu93joNTCYkP/WbByjuWqr+MXMG1xC98klB6hXO0hbpU8IilzKdYx51PkfUCDgR
	qjdbqMoGlu8h+Yhi1QUAJ+kvrs68Fj+IlBU2Hrolk79tAvjLu8xVQtoszYhZ5KfQCw6q9Oo2lbf
	sss3UMfkaIcWJySVYQGhjMhW2VnxM9vrYLfMy54hMbpa4hdy9NEoJdXNiNFZz9Nuh2VHr6Psthz
	HIcJfdxIAzhLZmYjnz9MGxcVrTpoc7/Kjh4gag6+ve3Lc256mBebTyPhnOwFV9mCYmMfn2UM2cc
	u8FO6hVrjAOAhEDeLhE2Dwr+JRZVk4mJNbI+hDuPM=
X-Received: by 2002:a17:903:46c8:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f7722f8c7amr218333165ad.21.1798617238086;
        Tue, 29 Dec 2026 23:53:58 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f7722f8c7amr218333055ad.21.1798617237588;
        Tue, 29 Dec 2026 23:53:57 -0800 (PST)
Received: from [10.133.33.92] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f756f6f561sm188281315ad.20.2026.12.29.23.53.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 23:53:57 -0800 (PST)
Message-ID: <6ba496d8-d255-4f02-92d3-16f13f6dcd6b@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 15:53:52 +0800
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
Subject: Re: [RFC PATCH] leds: rgb: qcom-lpg: Keep glitch removal on for
 active high-res PWMs
To: Jizhou Tong <fqwqf@fqwqf.xyz>, lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, andersson@kernel.org,
        abelvesa@kernel.org, ukleinek@kernel.org, linux-pwm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX3C6axt1dr/JI
 pxL1cpztz240ZigVpsL2q+7aR39nzvc4ZkfWZYvTyfvUBszWQ3KLUD7xE4dGOc192smbeJWWSG7
 cFOT0Q03OVFeoOoNgzor+8SizVv4nucMNR/rhMM0EBZ0Sw2b2mNE5KA4v/B09WwDoMCRiewWhtV
 DFR+lGwbyBADMz+aDX+mEXyt72HFseNCRTq6OiGS2wGIbXTT7N7cjkO7NBIwClVl6ye5oGiOr7n
 2vMMG75FC6dsB74TIXzo9ofYiCa/L2P9TR3VP3jeRWtjgzH++7tOQFa+l1T5qXH03HK42aDm7YD
 UDRCdLWkeRXQT6pR5gKRqx8iaFtlhpFdHGGFEE22xPYWCCyK/YYufjmpPXUDsJ2frkzHFH90VxB
 WYHu/58Xri4+/ZqexgvdVy5LajR9qLP9+TGk4vCnre/kXSmZJIKXPqf3IaGe7J5tqRNfSD44tnT
 NzCgpwCbQrWd9wPso+g==
X-Proofpoint-ORIG-GUID: IEy3JiXcBa33_zffo4kbldm9MUvc7CkI
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34b896 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=LZVrzZBjqlptdMPy3MAA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: IEy3JiXcBa33_zffo4kbldm9MUvc7CkI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX6MnF1LoTi6At
 DS9tQ9+0dfWw9k0R2JaIxm/1Z7LTu00dJOwZX3Z+g2whAQw6TKhsAxZGDx4iL1DJzro6LkCUoLU
 EhG4z70dDc+Bzyidf3RjwU9kcDIK0HA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300029



On 12/29/2026 6:26 PM, Jizhou Tong wrote:
> @@ -796,7 +796,10 @@ static void lpg_apply(struct lpg_channel *chan)
>  		lpg_sdam_apply_lut_control(chan);
>  	else
>  		lpg_apply_lut_control(chan);
> -	lpg_enable_glitch(chan);
> +
> +	/* Keep glitch removal active between high-resolution PWM updates. */
> +	if (!chan->enabled || chan->in_use || chan->subtype != LPG_SUBTYPE_HI_RES_PWM)
> +		lpg_enable_glitch(chan);
>  }
>  
I guess the expectation is, always enable the glitch removal feature
when updating the settings for a PWM channel which was enabled, to
ensure that the output only changes to reflect the new settings at the
boundaries of the PWM period, regardless of what type of the PWM module
is. You don't have to check "in_use" flag either I think, it should also
apply for the channels which are used by the RGB LEDs.

Fenglin

