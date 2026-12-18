Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590093;
	b=sEjfG/JtDs0OWBlVNxyEuJwHwlX+P/GQd4ciZlCVfkBgOcYUROtxe/0vfLQi1xFd6HUZ
	 6N5PI8/RwYqWmCW5VEXbTdHZnKDr4OzHwU4My402tkBd0bcFqA3XExiVb6uDVwq5qocVl
	 LIQfqvs7mPYPs4z6xDmAQPpmeoiU9vj9jBnwiNRKzz8m8V0YFoMSw8QBp/Mgr7UjFPzME
	 B3074+xFdVOEoh+sPUGKaoMScHwbpVP5mcbQWG0yobf2/lHUKFKKboXA6g9fHkg+ztkzj
	 sx9WNHe4CGVEGETptgyP9/TygB5S4y17HcpNICUXVXyw2iJO7+EKOmmyb4TRZVr2ElQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
	b=e5p91gxM2lLi2GJeb1LmvZvxhXDNKEmsdsYc96aMrsuQErvE98bTwS/160EII+mbLAHg
	 fkpn35OW2RAywUbVUE6phNx48na6Gck8JcJW0/o4IhZuRm+CdsHk3M19xKj9XRBwVAS61
	 ggUYAuyGMWtIRKFf/oeyJZVRtTADgyZxygRb5B0AIUVxDmowbOHb+F+AmJkLTkRjuj46d
	 xIM21Bt0l3opMRzUKow+Ab7f3/Jzb+71KDzW5iYfI0LEtBAgWgcU0iCiykde9Y65k0LR4
	 14KHkVQxoBTyGcfeS20B3eFjFUPKcgC2KfQ+cIYM6zYU/yq/GzCjn9/MUrVDH0DX/nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=diRCRNmn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IpI9vqQm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7FD606A332
	for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 10:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7FD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=diRCRNmn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IpI9vqQm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QB971837295
	for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 10:34:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=; b=diRCRNmn6+4UtWsb
	awM+8V5TIndxnJkyu3rlLY0QWVC8agjBkK4m592V9/cOX4jD1M1I/VJx/jfbw97C
	DhJlIqvqAQ5ik00sJGBxIMlLB+p+Gf1oi2X8B2z8kKvVx+Gho4pohTHfjl5wjgz5
	dcP02IwbbpxcT8c3RBAjZNK5Nooi03BDvTOURX3yk0WPxaYYNUyLbWEwJkvX4d9G
	L8BAaMXbp8UMC9/Y9rXCr5F8GJAsEV0E7MvBF+2AfOZA6MwJ6LHoDNBaUPSuC/Hz
	mQ6SzCq5MrtQaoWjw0inxaQQfPSNlwfD+skEG4o2jMt51Z7rsyVItqTnHwzajBV9
	AlKYyg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a25bj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 10:34:52 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b6202bd000so3394211c88.0
        for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 02:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590092; x=1798194892; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
        b=IpI9vqQmZ1S0W8Up7xs1Btr8OcPCwYMm5rl392tZvFCCJlNIAMytUVo6f0rttZv4PU
         TgCdByvcvMdt/x0kYN+IBoZX8F4J8sePGwlh/9jnwBY2RMA4Vrh3d+UvYzfReWga/O3a
         kQVaxOBKTuupQ4cdm2v9zA8ZJQnU8eSkQkKzwnX5eH1wKwhIZbptPtrRzdP8QyCmjQCR
         sX9igdaoWXEsTfxUo4YovjgC+o/iMZD3kfCMdZ9566YtYfiFjZnjaQS+M1VDvYEziM8Z
         z8aHTM4ZY1t8JkhChoJBZcTwQqA6U+sU50+PMUiOi6553fqcp1iC+JxhD4Xrc4zxkHPH
         mwVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590092; x=1798194892;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
        b=jxfh7SlZCN4dfr8Qic6O3/5cQu3z1Oc0S2naWoIin459SvbhD2Tmxo1VEMRGUTqOuy
         OGo79kS6GlJqiiieis3EQy0YZXtnNS+wZ2l5bl8aFd3hC8A2aqJB80AsncCKvyrYsXEk
         8ZDlKTMLMY+A5zgxI6fLGM8TZgCSKgdoGMpURTvHnM9VA9pupdWhvFjm8jtFOlGS+Y16
         0zlVM847r7iAwrL3puFoY0TWglSmWGWnJSa8vsBJ6gGIJHpFerGgM6hm5+gpFdlLZBmD
         zqv5mZiwokZP2VZTXZzWtHdGobHlzt3TDSQDlJmRDoU26IYV4LjDv+OTUis0UgiUBrqI
         WVVw==
X-Forwarded-Encrypted: i=1; AL+hErHQdCxQRr6WA79jpIagY+4Y9kvYrV5HWn5pA5eKBm+eby0GH6uJ5yt6O4vNReVjNPZo1isH9Og0PSFH@vger.kernel.org
X-Gm-Message-State: AB4q+uHBLrpVDcM1W6DQezYCda0Kic7l+6kMRw+NugUD0vSjkFLmgQdo
	QPX8i0P+o8Nn4oyge+ja11NQUzFJeb+djaAfhqU72jZHWEIrFcvVOQK+esKNAuMV7Cmo/1aWagL
	QZjPyP89uqp+zMVYJ8BL3l//DYNUUZq2MADW5wD5dCO4m3/xFyfYQTfIWGtx8ouN3
X-Gm-Gg: AZFdTZdiCH8EYD+ut+bR5ziyUf53Rvk0rczUQLBCyPvojuQ0AeGQLBb403+GjnmIxl6
	8NYNk8w6SJI58VKVTPt1k3Mmw0FYvGeWJokx46aEz4XjwNOWS6/JMrkIK17S9k/oXg7lDNigWvv
	4k6i3HpJe7V8KxbwlgcZjvwLESuoD/AuUT/UbuQdA0YoXQ25wGqN5VXPlJ5oHDWmaLaGw+wYbm+
	vnP0z1pxg0vDB0MZxO+F4pnBa/SBIWeoElo+YXvCBdkctLUsvRMSTN7d/HbLVniByoA+jDIdG0H
	jgMeWnNdw4cKixNKPSs0Hs1ISJMGgU6bo77FQ4xNvETjEXjWawZdh/bscl0oOHXdqRWSN6wqNbb
	INx7yqQP6pLk3M0GHUopbWJga1F7cQ4n+SXwi/EtZb4WyfXVX14It923R0aOp2jB7HHnLuei/N7
	gNRIEgbO0TfY1OPGJfXSeaAAAV6OJvmvgW23qk
X-Received: by 2002:a05:701b:4193:20b0:1b6:2e32:f5d9 with SMTP id a92af1059eb24-1bc0c4e6d18mr5077685c88.30.1797590091617;
        Fri, 18 Dec 2026 02:34:51 -0800 (PST)
X-Received: by 2002:a05:701b:4193:20b0:1b6:2e32:f5d9 with SMTP id a92af1059eb24-1bc0c4e6d18mr5077654c88.30.1797590091063;
        Fri, 18 Dec 2026 02:34:51 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bee8bfe156sm3687407c88.10.2026.12.18.02.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:34:50 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 02:34:46 -0800
Subject: [PATCH v5 1/3] leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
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
Message-Id: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-1-ece4e9005d76@oss.qualcomm.com>
References: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com>
In-Reply-To: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com>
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
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590088; l=1876;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=yep+eRbGrhC72QOhTHP5B9jJsZcmjKg04IbPtidsOMY=;
 b=JQmXBIeGyqRiq6ddT9lE201NUHEJfvAoSCFTLldRnQ8q7PtNM58oa5byeOSSvxWtxzJi1Iotr
 kra1D2DoO2DCQptyFxrMh4OAg0ggf/MbtzthB1HQmHZZMLB+TLnQcSH
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b250c4c cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D5s9qnzRQ8v5-tUEqgcA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX9DGo7lKOSX03
 HFgeeU7iC+lXBcJz55Tlu68ATnxP4nmKxxk1LzuKSocAeahzbeEfZQFMV0uzBBITe1DQ6qP/Bbs
 MDduVSBIdSma3MW1IZlKClswdszfMQ2WgFaWvC+I7R2RfVTHsZokNW3JOG8lnUz/X0Ut++qkpoK
 LPLDy4y2coYzTrwhZ3v/7vCnHMaSFeHX+dd6a7K9zrZ8DxezHCZWDADDdA7hJiih2eioK4KDdzk
 65KuugqAtmhAR8U4rRnmOihIJx0J4QETicdssiumf8aBJagQvEj2GfkwRnpfWOAnnmk8MDC8Y6n
 e2qPzuN0ByxjUiJ2BWX8eew3XmjYLQEzuxAuaEwpPBiNYUdh9fUfoxPLjcMl8fy1Yb3SZuIWKWr
 YOsIogt4stSX9ENfnbCuIyRSBM3l+dJUaXvpyTpqHaXGVvX4kIl1Qadg8bzGcOGpxQQe2Mpk9lm
 clcMXYEX2j0R5STmhHQ==
X-Proofpoint-ORIG-GUID: cdOrEU0NsXkd3nDTaz0AdcenWypMrRUj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX/wk5YS6PAhLr
 SYSu0knXUp+BaQYk3WCg4wlU/Di/osMTFq7MQgO5beO5YQlJ70xne4NTT8BDPPjzljsEd/GBb6Y
 Nx/eluMv32XFk5OYaGKGw32/5flhKhY=
X-Proofpoint-GUID: cdOrEU0NsXkd3nDTaz0AdcenWypMrRUj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

