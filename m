Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970898;
	b=rIWuJ+EB36TSrKT8zkgWRZnPqqeSAkDJUO9u9ze2s4hNK+fBZD2mEC7VZsZq94/vCio4
	 86/zc1y73pv2HZwkWEKPuB0xwzo+6xrG12Z/j0oZzTiyvobo5xoGZs6G5uRvqzCoAin5E
	 K5FRv4Z2Mam4Hdk6n0IANxBrwPBw97x/DHlmZ5Ca1YW3pTYDRdGKDR52Z/Ic6F9ScrPe7
	 PjZJbmwrDYn2iE+BeqWCNoYTw1k+uRxiVidjaXHtw7LahwDNimInLvv9umKM/YjZNMUz6
	 CoHm4T9HUeG5CHXGPeAM3G67Qu8HfzRTeKouOQpJdra7ZOq5/h5uX+o1o2Ads0jlUmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
	b=mdvyanotOyJ7NE8LMQxCTZ5dxpursMAWtZeAP5nw/K9n//WXiAg2/yvbd6riwNuV08oL
	 gVao3SYpn9kn1Ps3ER61G6qiwZL38AckHLgx/qtTI5jdcBw441r3CtkjxHbsEVcppU60E
	 tzBrV2iHeUEwRQfjyrSqIz23MeHjmWpVD3rFMGznkhF/ZK7iJig/vke8G+pPOoWX6bAk+
	 mupvb9IPAEkZjAngPqSfQPr8nFwoSUys20T6w5TsTSImg14Kv5VLCDy2IVX+XwoqpADRe
	 YSjv0YCza16ffYuut6frbyjJF8kuRmQUF5CknF9TXLaHtmu6vD6EJe2j6LJ6/LOOeDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nYeCC/qX";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBn8zWD+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03165606A33F
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03165606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYeCC/qX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hBn8zWD+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6Ja233981771
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=; b=nYeCC/qXODwKS/Hw
	tyJmQrHWWoiGvJRqnyV7K+JfCQ0TdFKp20lCPRSmXtCLnKVk+LpXNULDrNBOncpu
	58KhL6RR0qfs3K9P6MoMP2RSFKAfrUA0dPSgVDmcZgVl9CLfui0vjLomTzJM1xAr
	CjxrVsKwdOkJWOaP1MP+Nr0Lzx36BW95k+KpFTV9FTW1yP4sG9B82pLBx8xMIXJ0
	M9KLBRZbZ/EsW3U9Yn55cb4BniEfgiYW6GauxwrmtwCwALoNQV/7k8LoccPreoKJ
	Epg1kX3rb7z3i2+0Itoi6UVsoPcQBA0ca7MsNwlRj3j7JOEmFgSy25Yl58R/w1Gg
	gHsRNQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8g1vt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:34:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso536284a91.3
        for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 22:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970896; x=1797575696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
        b=hBn8zWD+WgQXZqnzEZplq/WRcUR1GqjQ2PCy9VIbrG+O33h7lBP6y5Ej6Nzy6hzIkv
         +/Lbzm9xRyT0pNI0x/HvbvBcivfSQT3p7ZstVN9L5iXUn53/sMMkG0I18s7/w+MIVxnQ
         nnQN11TrK8L3JiAw/8Uk1oH/HUioAcLcT+/u1mFwsOPYKyW8NV/g364AVU+y0W1kTQBp
         Ff1HXjbVkQaihJFoqkLRiqso+sCUt53Hql6NDsExO+u2qlM6HmDk+kLByQtE/OVTAhBr
         Ou4ztFEiqwntKFZBZVMa75bQexJW3MOYfV0yixAotXU5LuIoEBewYy5v9fuv2XCb3Aj1
         vdgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970896; x=1797575696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0NDgLhoQRqApxiWe1Gk/sJN/Bpktj2XRDsHlgO1v2RM=;
        b=Ki8hHJNg+8EwFMkGzu7B9pZS0NLoU7yt+GkpAnJKkntazpmJJ1HK6WvZVZR1JB62W8
         h6ov5u5aNq3Mcv2Rh3r25dXfkxqYAjUbgemIMTaJ86LxYIE2/EtDwsLHzmLi+H3dyeHj
         bCPeM/ky6S9iVSOhIB3i+pbvsWbjcHL+2tEl1Zvvy3CHTIi3K8QE8lb6G7C8UnWsH9Iq
         I7ktpu42qaLHXjYBZS65VV3dD/t6N44RU7L+9fH/+i7dpLfW3cTIqsgjUHzF6LyNvtTi
         1tAnHTiBbW9934bBJJz4kBfBe/PoI4c6WLi+/Q7x2I7+jRucrscXH5jY678liD/VFlKl
         svTQ==
X-Forwarded-Encrypted: i=1; AL+hErG7AuyLR6oZI5Qjp/wQulrQbL9GD8zkwNOgzl6yB57CVbr+99FXe6G3gwmSeld8ocit+Z7aOyFLPnWq@vger.kernel.org
X-Gm-Message-State: AB4q+uGv4g1miuiaxR/pKoUQZXzXUKzTfjN2WyPaSegtdqlpGBvtAth2
	x/FbV2OSIW+LhofOdivLIqlPTyNGydoL3tlLh+6yRpCCJ3VX+f5sk1j8672VkX9MlCq2+Sy0hnI
	Lz2Q6NM0hRrSNfsEvVxSDYfsyGiG5BFsYkjIFtcMWSE7qnbBDUy3Me+0AN/sRXQa7
X-Gm-Gg: AZFdTZfq4tGzWjUXeg7GHvAIn/fjLrHO3c5Ug6GOKra7wwMYQIJM8YmEPnmzEwR8NgS
	on4cbnqkIklQNI8CSEVbZg914ao+qXrnlLyXcBBL5zAE6tucchK3FpLQnkmLLYv7LuBhnaAMwaC
	AtRi9HCQW/f1XHwToSUNLcXYF3XzWpK28WmY+Kz5gZVsJo11KLEeQzIRcnaD208Hyxv7Hc2ywlR
	ob4ElUDa+uex8X2nZ0QK2/0ZLdp3nk5ZppPre3vsegBzyf4keEr3khNsdwF0jszsfPSNtwfchQ1
	UM6u9ePm7uzTHijgy5xR2d+AHVcQS3xu1dLADTt+z8eIVEnxzrMjOYFJo1hs4LANn4tlV/JW4Z2
	ckB6CUSb+1VzEfXbMjI1mbdmE1dg3rxJ+gDfV2aCWbTfGJ0VtqCFIQBb420WVkuvR5H753pG8GZ
	ib715HKCFintY5Z90KIMY2MHh7
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr1434401a91.8.1796970896100;
        Thu, 10 Dec 2026 22:34:56 -0800 (PST)
X-Received: by 2002:a17:90b:1646:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b8ba1c6699mr1434368a91.8.1796970895443;
        Thu, 10 Dec 2026 22:34:55 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:34:55 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:47 -0800
Subject: [PATCH v4 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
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
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=1815;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=YMWRIDXyPBG1SSZb3nKSx8QJ5tuY7K+AmXfS57hQb9Y=;
 b=a/1UxpLl5sB2eQC8JpbUEG0b4xpRAoC/rRtJb6JnAqTNHF03zvbeyqu6Nmgwn8EY4t2wr5+Wi
 4KCns0fma02DT96esGlN4Fv+nQrRrd54wcvtD4X1U/DxibB4wl4Tq6o
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX3BaAIY1IVSLE
 JTFWzEyo60Hvdf9heKRJeNcAxLVSNvXAvwvUAkNasmDw6lhvbxOPz7JZJoOZOAYDNnn6ymgP7sK
 9nGduuACpPmlY+jEXy0wx148w4G8V94Q9OIASyN6PbznbsMe2nZvJGgGyWlAM9HKoU1khKDg2mf
 LhDnnta0o7zsUptM3KbIzZdmTcjHeGQBov+fpq/thtoJtYowcApOE3txoFeu03/dsNgCkPExt79
 NBIm0CCoeX8bYqn66vx9590jziwZWcCC5fMAtgs4heifnrcnIz93F2l/9Gwu5XDx2ikXJUqLitJ
 9d0jD2HNUbWBw07+y1flCCDzgfNEQrryC9crVH+4YqNLB88QhIiWhUgY1YOdAMLwBlpEeBCdgVP
 vaKqXZzEsmWjl94ea872asIlTBDiHrhG6llawNxsXzRcBbXawFF98k41i7iB434WSHAhAD8ojWn
 2DGIxTRY8rO2rzxjobQ==
X-Proofpoint-ORIG-GUID: o9e_7lrGI3ZO-N1Rq0pJfxt7S7t6rYR_
X-Proofpoint-GUID: o9e_7lrGI3ZO-N1Rq0pJfxt7S7t6rYR_
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1b9991 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D5s9qnzRQ8v5-tUEqgcA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXzmQtptM2U6pW
 jV6ZUcwlhkxa8q/2iUjx7/2KMz7Vf/zhqqwWU0+ixWz6D8wa4IwrfBnVwBfPw3BCwbT13chK5FW
 n5NMwG0P8kXLyOMwwM2QmBuKkG39WwU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110024

A 2-step palindrome pattern is compressed by the "ping pong" detection
to a single LUT entry, so the high and low indices of its allocation
are identical. lpg_lut_free() treats identical indices as an
unallocated range and skips clearing the bitmap, so the LUT entry is
leaked. A single-entry LUT range is also something the hardware must
not be programmed with, which is why patterns of length 1 are
rejected up front.

Avoid ping-pong compression for 2-step patterns, so a LUT allocation
never ends up as a single entry.

Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 24ffe079f221..653391c6f893 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1042,8 +1042,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * "low pause" and "high pause" with a dedicated SDAM LUT.
 	 */
 
-	/* Detect palindromes and use "ping pong" to reduce LUT usage */
-	if (lpg->lut_base) {
+	/*
+	 * Detect palindromes and use "ping pong" to reduce LUT usage. Skip
+	 * 2-step patterns, as compressing them would leave a single LUT entry,
+	 * which the hardware doesn't handle (see the length check above) and
+	 * which can't be told apart from an unallocated range when freeing.
+	 */
+	if (lpg->lut_base && len > 2) {
 		for (i = 0; i < len / 2; i++) {
 			brightness_a = pattern[i].brightness;
 			brightness_b = pattern[len - i - 1].brightness;

-- 
2.43.0

