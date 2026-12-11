Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970903;
	b=lkhY4dGXHWkw0uL/Ld1M7oqMowO7dkgfHI8JH06/nveV6DrO5pXJxIMUfrb3b4lCj1P+
	 sQjOK1vd+RNRO319HX3Dec55A1OMIsFylyb4cpqrfo+NH+CgQPcLcSYJpUlYf6dxjFC/8
	 5+s3x36+yHP1DZ8AAePrsI0gO+VnbZdrHSgJJ372IRDltr5FG0nOJ27kOtYyLi/Ct605a
	 Z3IYO17kgN4MzRvuLWDZ8CVamnFZK7J1rHdVotg+1kv9vbK6wvy9bjdKFTsl0p9aFO0vR
	 YE2GtVI5oVCX9YIf5i9DsXSsUTSZ7ZKJJQeUA1S61DYQLPLxT+Q1aD8zDeWQunLnc3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
	b=lNKePRlUlLxvikzEMDP1+07ubvrV5eO5Ria1A+wVnNeHt6gEvxJnrtiIWIbj2jHHU3pv
	 X4E+oKi0jJIL/uP0uA1Vgq52/pPppSS7u1N3bvNFbjLXzBGVMiQCmcQ1P6blm46zo96sZ
	 +MZkWYYlM9bFhmGRbMxgosHJlVMFdNq8IBxdZV1iKTyTkgg9sxR1/Jo3Ypj4dYKjWBmJm
	 yX4JVXl4cAC8wgtk8tSbJyDdRQayO00euoiV22JroS0q642Y0KVj4ytAF9cedMRpk9WVK
	 /DjKa0Bhu9viAITG67aHb/muwYxEaKWQZKiuaiQAxGYwcfkRluaqUXpeEx9O7tJWWmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMh+gqXr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YA8zwMUE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C11606A68B
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C11606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMh+gqXr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YA8zwMUE
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uVQn2576700
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:35:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=; b=lMh+gqXruu/Z5fgf
	Hr97PYfdkL5iOhLmYsnNX154qfJXi2cxOVzZtxAORMUBKP1v0Oyf4cDRtqZyiIn6
	Pb4lxSWmiiFrEEk2bzY4M6qeUYf/wl/9AZ2uyFGH3tFOyHH398gcq7LyObUUvQNu
	qC6ih/PQS3IRJxx2GwUSlXV/31GnQxHIYDADxNVR81eOUjuTXmrnYl6rM2eD70NB
	9y/Kenn//FpG+VdpZJ8h+fvKJo9RiHaBiXHbtXS93f01aP52aWJUximXp5kqZ6HI
	r28LQxlKj4TNBZiVPquJwpE3tjkUlGMezKpklQchNLmIv7lIo0mJLXkh+obOLurx
	QlGPzg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hthru4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:35:02 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso557039a91.2
        for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 22:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970901; x=1797575701; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
        b=YA8zwMUEJMOY+mVubBkZmCkDctvQgE4EdRAH8nHQthwwdPkMxqp+Cw7yMqERNNkzd/
         JjGYDbhFuGYeBoMMm6q0kLxF4H1qoYrGIWg6SlIiRHO8DrLY0IuB79Ma/jlz0UKWZYYV
         hO3gA8bj3EM1UIWhVbOWJb/t0HXwsqlVaKnxd2/nO3p9+pa6M25/b+N9CDJkqiXTo+9D
         rPpaSHlQ4YybKZVQdT/m30Z1PHOEhBw5ox5V5mpphfmi1/wvHheGyRyrncuQEhms1srb
         enXHHZ/NW9HmUIiaUDJe67JH8I0+duqm4GDP04Opboy7fT6wGkd/Z2+xNoUsOa4uEAMw
         bs3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970901; x=1797575701;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BK1yJcBG2EvojU0KqDzT7OCBqxhRg4fTDSVaNSVS3f0=;
        b=XSBwQQNqf7Injnm5UListCgGgcopX5dTERVYwcNIGqXjt4+sJGcAabu1dwOFd/aUQz
         EZ34/E2jX+UDF4Qvdp5hxt3KEp+LL9fDeamuW9jqWhtpyAreIqEP0HLGYpDt4IefQ2m4
         E/kxL96xPvHDsv/mphMK1Ag+5vO8oDQFXxNXLOPCb5Aj7io6eoAWe0Rt3MoHCMybBq7m
         Alon6A3cYg++9jFFgKoHpB7Sxt4e+7WW4aC4Q3cFWuiaSA/EHS6PeVCMKcWSYKDeE5R3
         ERVs1deF01z+ZK1fZYmoyeXpA773DYpW9vr3cXB/bn47sHnGsb6i+ehLBLRhLXDjoNcD
         JeNA==
X-Forwarded-Encrypted: i=1; AL+hErEm47KasudENkedP+HXvGwixsP2K0nTScPdAryHYBLkLcJUpTVQq056j0E/TbweQIVqAV21yRF/J0ez@vger.kernel.org
X-Gm-Message-State: AB4q+uFKVqoF/ev/9ODOiPZf1b1Y9mVJ5jTEZpzIQPtWXEjgB/mueLxK
	slx79o8pSmtOD7+HZ5mdBbFkyR0nBrCfre1BIW4nAYvpfXK7gDTE4EHslDs5r+fzuY7LLL6xR7e
	fXB7p4+KnvdPEG2z3Jfu1eXzSHeEESSYcaZG+Ez1r0Z77SdL/9Kds5GnvO7GjpYjT
X-Gm-Gg: AZFdTZfhSt7vgMnCF9FudOxdCgJEk4QN/bHrctrVllWYunqeuFvgFY5p5ZcVwA6bKYf
	0vaQ0lYLKd62RKh+TY09hxfMw/SRdXPrL51ej6Yw3fZi6W4Bk+KVsokG6VFR1brEiyRH2/n0DI3
	HUZuGvqAvrGF1TdFvtxAXcGe8I9G40y7I/kvFgHL/ONLUHhD3ooOfVEgJ3Emy1TflTjk8ka4bcV
	iZwi61QatrD6lxg53P6k/ifpwNfV23nKqO0r4IxTFPDcEkSVS8mqBcIjcOOc9JehBqWRj+Umfl6
	foA4EH05phsGD+fgRW9hKSxf+C61lj4dm8kgSKayWJYwBQfmJk8S5OZ0RTrp3c74T47GhSYWJhA
	77enDSNn3UEaPTQXjroWNnJN9b6TofY7h2IPVVaP95IHwIfTFvxLHIsJ3BNLI3TgLg6eMgTTTDa
	ep3B2OMnF+oknvmLLJdstlGdTJ
X-Received: by 2002:a17:90b:4a48:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b8ba695659mr1355222a91.15.1796970901016;
        Thu, 10 Dec 2026 22:35:01 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3ac:7116:434a with SMTP id 98e67ed59e1d1-3b8ba695659mr1355191a91.15.1796970900372;
        Thu, 10 Dec 2026 22:35:00 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:35:00 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:49 -0800
Subject: [PATCH v4 3/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=812;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=ROITpTafPVHHbnZl/ZU8n8MBbCqvEl2f1M0bY2CJGqk=;
 b=qvIF0XGHgd+pAVfyxI3EjbhbHPX7h16ary87cZbk2MYVHI0CdaeE1Wge1qAWmNxyWcPbWVLfj
 V7UbDlYVY+FAsvZP9nu4ZmQcE/5KHiUQxsAh7b2oqxSyX5/Kx3WIhwT
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX1FpQWlfMod5q
 zXuHlRRWxJvKJR4CE5kU9HgO+IC1GYnPJeqLuQKtg9QS5UcmN9nBjyi5JseiLoHh+HMl1+nJ8Ju
 RDwo491utsduPt+iNqboy6XVOvKNt/jw3kePUFpwpj/2MQfJj7InyUgBJpkojcp5xOT6gn9jHd9
 nEMQguDQP/hPH9oKWKcmooju2rX8YBezgk4qAf3wXRjmOrY2EGY4deJ20qnVAjlPn15xkiSTLCA
 zJTIdfQys1z0MZHjXyj50SMC0Gut5qp10jGm8cZgQh7O7kpKvMmuMvyouCM8HfFiOfD+M/g9cu8
 FhClm6oYpX1/mlr3RxnU+bIeMtISIubaEs4h8wbCvM/KGez63tut6T6ztZyNgU3HdnDaJWthZHn
 PXE8OoUUgYvuynGhiHR6YsREeQMMd2z4LVeipXFxxzW3I8uCnCsRccAEPKKV8JVPa7YF08a+85v
 JoreSMiWf7OelMrn06w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNSBTYWx0ZWRfX5+8ZSntlQDah
 KZlrBPzGpH+e1NflKHXUY/OO60g0wrZU+EyWjrd2bRQNdwsTjG+Smh6HCHrkWiG71W9O+QJSVba
 WDLpFP+VfhLTF+tVkSbxMubIBYuPtZU=
X-Proofpoint-ORIG-GUID: PXuZ8Gxr_pyg2Zh3c7noSceW_7Spx4A8
X-Proofpoint-GUID: PXuZ8Gxr_pyg2Zh3c7noSceW_7Spx4A8
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b9996 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110025

Guard mutex lock at the top of lpg_pwm_get_state(), to make the
register read atomic against the register write in LED callbacks.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 109b32dd4227..8cfc9a304471 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1512,6 +1512,8 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	u16 pwm_value;
 	int ret;
 
+	guard(mutex)(&lpg->lock);
+
 	ret = regmap_read(lpg->map, chan->base + LPG_SIZE_CLK_REG, &val);
 	if (ret)
 		return ret;

-- 
2.43.0

