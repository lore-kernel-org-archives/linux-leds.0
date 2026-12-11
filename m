Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990040;
	b=Afo6h/kADduXcT8wWTKCJbnheWREJeOXKpmASInhFs+u1ZL7w6ePZQY+TGb61QhNVj/W
	 eyX6s22hMR8yNVVYTiCWK3gEZKxAen3dpQGfXVSihS3ZzzBBul+LkMvRlJxyhdVLpfsVZ
	 pY4d7e9IEQgZnsVF1kdmFW8sfUwTuAN4vEDfQNNFyndO6qMxADWVW49esrXmiVLaQUOyP
	 sx/t1rzz9n+AjMXFBmb3H5SexdhKozZ9QjlJoYD9B/C51P1r8V2cFa/eKOHkTcWNjJe1R
	 CH0xMax/xFlBuhT7+LmLzSJFq4JLsX2d+LuSoA0dpZcMAXPW4QhgA1fmztCCto5HRXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
	b=Diff7isCC6O4/4oVpHADzwrMmlYxxhRGlPQEgjP5d1QVJzepcuqIFmTXJTTy5OmtyPSx
	 8cLooy2OZX4SBKpuF95rYhDTAUYRXOKRmpAz9v6YQlaZgpz+N9u8SKld3nKu5BjVweFac
	 J/C0xBx6dKSFNiVfXSWxSGeG1HDo497EP/SYV5RvsaqxCG1Mv5q2nPGhdiBJPwbf1qEuS
	 w4Kzs/KUaGI/zfuX/FSURblNBluk79AsjaiPES/LJa3nugWWjF9o8QlQ7wXacu9b1Prrj
	 SXeGDMzxWRXd+0LxiRmwh0dkIL/LBaEGNaHD8A62exL8YIJW3+T+bm+QZwuD5pvNk5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnEUpQ4p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1CjChRw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1419606A31A
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1419606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnEUpQ4p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N1CjChRw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4Ce1473627
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:53:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=; b=cnEUpQ4p/CEfn8wc
	OR11rQcRG0prVeRI0Gh1JD2+mlTs+MEFAACVlS+XNq4WCWB+76mF9Qz3J78mwL8Q
	uUYrmQr50Yy9QBnNYZXsRbx0qdnb7siLb4lpCALToN9s55ZmG2HQSLezRX4CF6vH
	3Z21H99xH1IiG+24CvGqRCTOqv54xj8gHLNe3WnG08dkKcbWV4vQmcq4LJIKTWaX
	umG8UJ/arPIx3kRp8xiDq0ZN/emxbsYB0tKYLT8Ri3ubGDg8biDY8/lao5FpKZ+p
	NkwLLvG4qbDs/8cmkKwFH42+Ak0exdCCw9oqJGpfQETLDQjV0herIkHvtHeCRqRg
	ed2xxg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf14q7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:53:59 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55cbd8c22b1so2134501cf.1
        for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 03:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796990038; x=1797594838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
        b=N1CjChRwGgBJpML5mgWmgRRoR5aCNZAfE6P3MBm/3j/b018GPaU/2KDmmlL5gB/mxr
         eFFIXhid8Us6Y/8xlPHuok0lHVu4uoqUt0zdT5bxIk3/Dc/YbfokWuZG2KVcsDMoUUxc
         /qYzle73jLoAF+zBD6gKZcp3C+afrDoW4FLg1mAAO6ZxZ+dCn7KhFSFEGJJoCU78gUc7
         a/J5lEaxXlgqoD48WzApwL19VYwiqnyFq9CJGbaLAryqDqmj4JKb/1yx03WXI0R6IaZ9
         PaULp9piSI4k20dSDt1Ioz1/r62ZogXWcIziSiZqfv0SgVJe9HgIw7HbU9eDb/Vr+XUg
         KBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990038; x=1797594838;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ql+ksyGziVabaBUVUAa72VlslBl3Pr9GDXzj8TeYltA=;
        b=rL8OFjRSZBYjrnN9o+gnKI0J0JV0tjaUsbn0tFIWEZxzjATypanvqu8/7j8xF55Wzn
         X5QhGOsLC58LTY2vciHfAup24rKCVa+TvIBHLbYqGyCoSSaD6o8+6lAJHejAtnZFJkGC
         5bIVmPiNhZHWhdzEcufJ9CLWZ5/Mz94B0kXp4sshCn+QPnFD/9XV53Gjxa4Rg81spZMQ
         hty/2RBm6QotIUKHxB55PPI7ByuKQcoKp9nokKVWTYzNYcyZxbFCi38riQhWdew1k3N8
         So5olb6KmOzC3GQmQpR81wb4obpkGaWzfRW+NqJ6TejjkjeQ4tXqxEVcMuq0JqN8Ulj1
         F0dA==
X-Forwarded-Encrypted: i=1; AL+hErFJf2lbj/s1+XeE+LpE79qKKXdx5uJlJGNhxWCEMeAaBL/IylFtAb53ByiIhu+KwoD9n3MxGhstRf2Y@vger.kernel.org
X-Gm-Message-State: APuU4Z9i+O2Qp1lw5oPeznLNg1/65Yu1B58hLR6kR0S8dcQiB006irfC
	lt/KIyVVVlsYVRwFHZEz8G+uaAz4HaQE9K+3HVb652dlXMhOhEUO8ddRM2CakUB0Uw1O6DTUuDR
	dUu4E/oFeNXdINguN1NUV0YrlxNzWOCYvscJ/MDKYAn8172kpeKle3LRCqtEYj9S2
X-Gm-Gg: AZFdTZdFVkWhtaRG4tMpNWIvRSrQ6xOgYPsMm7cFK5zfIxpkdOfdg9722F4Pl4eIvEP
	lMf92MY4eOXSB9mumqnnI8GcsI3cRA4EM9hkXfBq9n77bkhx/JBwrRZKJNd4ZmBJYwfvYxgl6sQ
	ECzl86QCDfzdSjrUJ6B+E9f1uFzCcHtiF8n6EW8Q//nlHZ4zM9G1Pm2L/ADbds31z6RIHvdD2er
	LGuxY98z904JZsFN1fBloV+1Darg7h1MdQvw/WGhtjaIFUn7IYTY1EYYOXDNX6JgAb4yqOKXmOP
	TGEKYC2vatV82nhogYRh7RQdkyalXKgxeOMqxc/8zi8ZLOaf/vKASM1s9Czxf7u40I+P4Ykp0G0
	FVpX/OPT71vI8BjPSWDkbqdctkuDo7ypGubnIB2DuCHW8cyL44Y81ENHaqmQUIk7RnQCGPEg=
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38376441cf.5.1796990038022;
        Fri, 11 Dec 2026 03:53:58 -0800 (PST)
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38376131cf.5.1796990037490;
        Fri, 11 Dec 2026 03:53:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc93f2sm71609266b.81.2026.12.11.03.53.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:53:56 -0800 (PST)
Message-ID: <416a4b5b-a2ea-4354-b34f-d48a4d31c4a5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:53:53 +0100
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
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXyidsWsK+s6Oi
 k4TOuqSH5R9/2DuCy3+0rNFXIPfd25KOEoQK9yau8f7aDuN8ngry8aakAIqUcB6xA5MVfFIoIEb
 wvNIM0e6FasIbw784HXcPHOSoSUSiBc=
X-Proofpoint-ORIG-GUID: kgYVrHzMi8nshzMsh65BM0_NjUVxeOHJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXzhsrwSb3Az6J
 1Atx0mVkIL3FX2KWbaPqXx1NKtReIqBcKnL1psBudjn9FUegvbZguxYyPnV+HQtH1tOR6kdY3ND
 PXSZcZ271GZmjPy1XvczQz5RRwiACNBenNs3YpeM4WdtHmBKbdChJDjQM8O6WAKWlVd5aaBE9oe
 k55yGhhIRxtDv14PaiWJ5PdmK6TSnCmf4Qwn9WmAdMqylfx/gjpaUhuc68i6ucn0D6HnrzlTgOI
 W4TBaPcCVIQQyB7mFQrp1rEiIoxWv+U+/geoybc+jMSbpFYhUxxkHlGSQc/uprASnhHYM+XERin
 ujMOfo35pR0QOkH0+8lkJ5mk3TZdSL/Tdj+HmmlT2MCNwb4zpuBtPVf3Qc1BKomjcaNP5rgrP8k
 PCKtqwKbCDSr2GFzAWtyhWYTPHlZXZVvk2gJGv5CQXVC3w1hq4lalHdavDjf8gSJK0Q6P3fsAdK
 u4/oyIEDLftJVu3JaiQ==
X-Proofpoint-GUID: kgYVrHzMi8nshzMsh65BM0_NjUVxeOHJ
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1be457 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=3WJdT_42VTS1f28lB-UA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> Certain PWM channels on a PMIC (e.g. PM8350C PWM4) support a Frequency
> Mode (FM) that can generate waveforms with more frequency points than
> the standard LPG PWM mode. The trade-off is that the duty cycle can
> only be fixed at 50%. Add the FM support and try to use it when the
> PWM channel is requested to set a duty cycle to exactly 50%.

Sashiko warns about issues that CONFIG_PWM_DEBUG may surface

Konrad
