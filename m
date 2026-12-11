Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970901;
	b=nUrIUZgaJ1kljGZoGAAWygfGSfspy61u9PZ4OKjdh9XV26pMJHv5TQX2YxiAEzZHM1md
	 CjZ4JlhdEcMr8x09lDSNuUmmJiNTqXFG/GizxiUojctv7en0zJMbKSghe20p5CSwRvuK4
	 PdTLQWnjjqTZRkLiM2pz0nkgcqJLIEwAoC96jRk5h1xR1742LFMQEaV5ApaibtBUn2oZa
	 A5UYPPZ1yBY4467nr/JsQElP2dJF6Xq+arS2rW6niGbzNnX1pPXxhF7+GfD4UeZbLqM0L
	 8p4tsClWQF9GpsC35QYwjC2dbFTHqU1CiJXyVQ/I1qfxSEXsQu5HmPLFTuNWQxWl2PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pN3G1KybUjF8ykni7gKDBgfUHFDvK9Ed7aX+ai60tMU=;
	b=akJcUzSkBWPN1MKUR7vlv1ntDF5fJXkSwNKfohknszYUq7qjHesKhtHgitNfy4YxFmKG
	 4EwGip4QBA2RloY5g/xeDA64wFst5BRYZiCixsEku/HQPdygd6Zzl/RkF6wQYYSDx5DPw
	 uDz3ZIkaWCjr8PwmJWdDZtp+U6NnvzGQv6oMii+GFvowtGgEoTzPaDtcdkG7s2V5x3lHc
	 VDdNp96ukbVtgCyeeXw4VoKJeUfdrgpnj2ouBg1ViUXKmGVqUQnPtxWMVU8FoOo3PlAXa
	 D/xMQHOYLfyhCoqhY3tM6SYHJ1pNdqzNuPg+UT/wul8ndfzgno+i32bYbVDZQN6bFwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c27Cu9+N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCOAYXiC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826F3606A331
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826F3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c27Cu9+N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCOAYXiC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6IaAW3532949
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:35:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pN3G1KybUjF8ykni7gKDBgfUHFDvK9Ed7aX+ai60tMU=; b=c27Cu9+NoI/nUNrl
	m6WcTyFwH4Hc1Q8nzqLZtpxh44ErKVZ4iNCfJDHei6Sd8v9SJTAtqRnY5mYl23Ac
	C1KIUcL2gCnYJvwvBg2ovZpde6btxBlFhgyEtqWu4ijvLWL4WvzXBtWLFJwJql3K
	NeFKEWzgJVepXtV+WXscEvns6lCdBkweEC0psn/A6wHfpsj3bF7ZGrrXeEq0FXEQ
	QNMCo2bOVXTlzPClW4GZWJ4mRSMIk4Un2sA0MYgdmmvUmjX86JM7tPLv0Cls6WOm
	pGivOFyHQDGuqMGycIJa8JSsrK5FTWKGYfVIiwq8PRU2Ry3aVNVrntxrSqezaMkA
	OEwW/g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv01x8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:34:59 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso584916a91.0
        for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 22:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970899; x=1797575699; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pN3G1KybUjF8ykni7gKDBgfUHFDvK9Ed7aX+ai60tMU=;
        b=NCOAYXiCopIBXV2ZnH9VmwQVHimGQJmVlUepiNxjPidrDLQcu4G7v8+LvYJQuMCf0k
         l5vGWXfhmN1T4XLG0AuCAubdFoPQuKVdChJGWaBfgGuQN2utytis8dZ9jZVtUh8x62Tf
         fpyppyNd7bMUffPRSAgjBNWrQZx38D78JSrJz+rtjryTvoY+TOtPORcMqN0su9f9T9gx
         4VhqQL+g8MRwfhpealjOaqdTXn08dOqFzf2oTT+zZV5nh9+CCHVPnoMb6l7LbRmvl4zW
         6FfiyCDe02+ZHAwwlTLM6NVi9XwOwwHkR3dV3sD3M7wyavILt+vtQF5KbE/9nud4MSbI
         V+vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970899; x=1797575699;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pN3G1KybUjF8ykni7gKDBgfUHFDvK9Ed7aX+ai60tMU=;
        b=aBeef6KNYlJlUWGTzBZZR4AGQC+6U8r6YrgSv4Suz1pxmUswOuhBuHN3hVRWCK6Dat
         gxoJk9j5tMu+N9Gx6rpgs618YCJzltaDXS4tAGcvzPXAONe1U0RNmyj9aeWARfVpzYwZ
         GKqmliorxfHWCp9VLsmXyBGm/6uOiCnj59N44Z1yXfyJGzx8zqHqN9z0sWA0RsLhjrlG
         0ancdMI72JKAG+Zq4hxPz2cBuN5AAWVJWPdHFCYbSHN8KUBNt0kPBaSt3UG9MFKKwSbW
         PWLoKdGJ/Gwvq7idK947sra0NxI5ANMe7jEjH4XIoQntP5GlyYNpJO8PrCmVFtiCb9es
         UqaQ==
X-Forwarded-Encrypted: i=1; AL+hErE7XHIFGdKPYQ7UNhRSVN8w0J/MMUt02sUXK8fjMBvwtd82B9FwTvgzOSFLT/ZmJodFwDBRJ3f7O8ao@vger.kernel.org
X-Gm-Message-State: AB4q+uH500LqS2L0ev7yuRmfBdbRknWNeldXm97a/Ql6ciz8CEZLsCQC
	RgFzPoOtiUz1fHFyXVnhmlz0y0bCZHD0bxaTZQC3IP/YEdzdToltMA6S1HlYuF0okzvPGQhmwkj
	PbHV+4SqYfLsQNW6P+3Q/s48JfwA1JJPS8mqjqEFr8ZvD8DZoRmOPvZ+330UigRxs
X-Gm-Gg: AZFdTZfqHrJQa9rXV4zpwTFG0+fhx1WmxOW7xnPBcebe73G5FFKBaG0rOZqPMrriJdd
	mCvRYvsxs7hTO5OPOXWVVc2K1+fRPGHnzN3L2d87iOkBVVCftkqhlw5UILUFXiHNB6yrRttulgt
	bTVrSCs9pAIfbhO6E02rVDqmRrrk0w56vvrEDOiXH05AKRhyssHt4i7pr00yi7e1YhT6JbHUB5s
	Ze8w8//7sE3y0eJ+YKo3Ib6fAWMJF9XD2Var9STqQ3Qi7Y70CoOTXQtMlzRLxROZBkotR3vU+Hr
	OnvTnR3vGczijBgFxtTR/YYXG3dSUrwg8douQ597x12OIKk7kROysf+3Ve5DlPHQ/1vDu5cvX03
	BpAFEMQJz4GITNxdTS7W565uMDt0cor2inuxmeByxWtb7I/zPOENnQvjG9QprOHCECIO7BmzRdn
	gOEd0QNbdoDWWNXHhcKeoQrhbe
X-Received: by 2002:a17:90b:5188:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b8ba825772mr1256103a91.48.1796970898630;
        Thu, 10 Dec 2026 22:34:58 -0800 (PST)
X-Received: by 2002:a17:90b:5188:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b8ba825772mr1256074a91.48.1796970898016;
        Thu, 10 Dec 2026 22:34:58 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:34:57 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:48 -0800
Subject: [PATCH v4 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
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
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=19602;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=EswJqh2nVcueSW5OMyJs7jeaWrWYlUjELuyOZ2uQG54=;
 b=ui4K8U1az3uaC6gTkzuSiLq/mc/bJ/WS6+pSVIFzmDOLmnRPy0+akzy5Qiooe0eyM/mlL/x3u
 P7gFk6EB8i9BeiMg7GCB5Lk+A481ncvqUwlExqq59sHV/2iBGeGDOVy
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-GUID: xltc7IqOXKn6vb4abVLvKsSB-0iywzeB
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1b9993 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=MLUr_day-6Xx3TAs9DIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX3UWcpyH2hr/7
 HQR2ggxOphAieTNiIIRcZP7eQCZc2Jgcdemsjc3LRCyxUhZlqYGyGAYTDGUij1vuajngHUrFytZ
 JON5O/62YqJKwHjS8EXR2/cBn2z/ZfuIgZVIo2n2WXvNblnWsgzLG2hRg2xOO6/iagfs147Vopy
 BNrqHGPwi+zwrg6+fR+UWpkHPDphUnDRcqTfGRCg6iwIj6MkXnFmLHMdsiNsbpYvJpCpuCRQgxC
 jxCn25JH0mi9G/1mxNklM7oZyaGLkjjQZtrMX/nI4y4Lv2w5WaYmSS6i8+F5phmiLmggSvp+Xkb
 Izot1yaa/qH5+110X4UrcVB+NjTdLkYLDHr1ubbfFFhTHYF0sGXrFNsNiKALztAISpgYv39svxB
 9zZmDwyfeeEVNNrhVI+zIebWY8FXnBBGvkfyzIlioEM5PTQrS72Ql4xpaSC54x46xhEEvfYantU
 itA/4TlY+G6xl3f5Ctw==
X-Proofpoint-ORIG-GUID: xltc7IqOXKn6vb4abVLvKsSB-0iywzeB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX/x5TXxY15C9/
 GtZLd+V7/AItdJSWC5SmOG3kxXSmbWNFCqvYsJmEtBKa7snM3y5gmphnoa1BRY75dg5U3hm+NAx
 XQC/uIwKCQq7ZfRxQfPXB+o03yyetnQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110024

The multicolor hardware-pattern path has two related issues.

First, lpg_pattern_set() programs one unscaled LUT and assigns it to
every LPG channel. RGB and multicolor LEDs therefore replay identical
brightness values regardless of multi_intensity, making the output
white-balanced rather than preserving the requested color.

Fix this by normalizing the requested pattern once, scaling its
brightness values for each enabled sub-LED, and allocating and
programming a separate LUT range for every active LPG channel. Stop the
channels before replacing or releasing their LUTs, and roll back all
per-channel allocations if an update fails.

Second, a pattern is scaled only when it is installed. Updating
brightness or multi_intensity while it is active leaves already-enabled
channels with stale LUT values. A channel that was disabled when the
pattern was installed has no LUT and falls back to static PWM when it is
enabled later.

Fix this by caching the normalized, unscaled pattern and repeat state.
On each multicolor brightness callback, stop the running pattern,
release its per-channel LUTs, rebuild them from the current sub-LED
intensities, and restart the active channels. Clear the cached active
state when the pattern is removed.

The second issue was identified and fixed by OpenAI Codex when I used
it to review the original change.

Both of the fixes have been tested on a Maili QRD device and confirmed
that the HW pattern of a multicolor LED could be scaled and refreshed
correctly whenever hw_pattern, brightness, multi_intensity were updated.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Fixes: 6ab1f766a80a ("leds: rgb: leds-qcom-lpg: Add support for PPG through single SDAM")
Fixes: 5e9ff626861a ("leds: rgb: leds-qcom-lpg: Include support for PPG with dedicated LUT SDAM")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 Documentation/leds/leds-qcom-lpg.rst |   9 +
 drivers/leds/rgb/leds-qcom-lpg.c     | 379 +++++++++++++++++++++++++++++------
 2 files changed, 325 insertions(+), 63 deletions(-)

diff --git a/Documentation/leds/leds-qcom-lpg.rst b/Documentation/leds/leds-qcom-lpg.rst
index d6a76c38c581..e83d8dde7eab 100644
--- a/Documentation/leds/leds-qcom-lpg.rst
+++ b/Documentation/leds/leds-qcom-lpg.rst
@@ -39,6 +39,15 @@ described below). As the LPG hardware is not able to perform the linear
 transitions expected by the leds-trigger-pattern format, each entry in the
 pattern must be followed a zero-length entry of the same brightness.
 
+For multicolor LEDs, each pattern brightness value is scaled by the component
+brightness calculated from the global ``brightness`` and ``multi_intensity``
+values. A component whose calculated brightness is zero does not have a LUT
+range allocated. Consequently, if ``hw_pattern`` is configured while global
+brightness is zero, the pattern is cached but no LUT range is programmed until
+a brightness or intensity update produces a nonzero component brightness.
+Changing either value while a hardware pattern is active rebuilds the
+per-component LUT ranges.
+
 Simple pattern::
 
     "255 500 255 0 0 500 0 0"
diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 653391c6f893..109b32dd4227 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -149,11 +149,32 @@ struct lpg_channel {
 	unsigned int pattern_hi_idx;
 };
 
+/**
+ * struct lpg_pattern - The LPG pattern normalized from the LED pattern
+ * @data:	The pattern data array
+ * @len:	number of entries to write to the LUT
+ * @delta_t:	common step duration in ms
+ * @lo_pause:	low-pause duration in ms
+ * @hi_pause:	high-pause duration in ms
+ * @ping_pong:	true if the pattern support reverse
+ */
+struct lpg_pattern {
+	struct led_pattern *data;
+	unsigned int len;
+	unsigned int delta_t;
+	unsigned int lo_pause;
+	unsigned int hi_pause;
+	bool ping_pong;
+};
+
 /**
  * struct lpg_led - logical LED object
  * @lpg:		lpg context reference
  * @cdev:		LED class device
  * @mcdev:		Multicolor LED class device
+ * @pattern:		unscaled active multicolor pattern; zero length when inactive
+ * @scaled_pattern:	scratch buffer for per-channel LUT updates
+ * @pattern_oneshot:	whether the cached pattern is played only once
  * @channels:		list of channels associated with the LED
  * @num_channels:	number of @channels
  */
@@ -162,6 +183,9 @@ struct lpg_led {
 
 	struct led_classdev cdev;
 	struct led_classdev_mc mcdev;
+	struct lpg_pattern pattern;
+	struct led_pattern *scaled_pattern;
+	bool pattern_oneshot;
 
 	unsigned int num_channels;
 	struct lpg_channel *channels[] __counted_by(num_channels);
@@ -177,6 +201,7 @@ struct lpg_led {
  * @lut_base:	base address of the LUT block (optional)
  * @lut_size:	number of entries in the LUT block
  * @lut_bitmap:	allocation bitmap for LUT entries
+ * @lut_bitmap_tmp: scratch bitmap for LUT allocation preflight
  * @pbs_dev:	PBS device
  * @lpg_chan_sdam:	LPG SDAM peripheral device
  * @lut_sdam:	LUT SDAM peripheral device
@@ -201,6 +226,7 @@ struct lpg {
 	u32 lut_base;
 	u32 lut_size;
 	unsigned long *lut_bitmap;
+	unsigned long *lut_bitmap_tmp;
 
 	struct pbs_dev *pbs_dev;
 	struct nvmem_device *lpg_chan_sdam;
@@ -393,15 +419,18 @@ static int lpg_lut_store(struct lpg *lpg, struct led_pattern *pattern,
 	return 0;
 }
 
-static void lpg_lut_free(struct lpg *lpg, unsigned int lo_idx, unsigned int hi_idx)
+static void lpg_lut_free(struct lpg_channel *chan)
 {
+	struct lpg *lpg = chan->lpg;
 	int len;
 
-	len = hi_idx - lo_idx + 1;
-	if (len == 1)
-		return;
+	if (chan->pattern_lo_idx != chan->pattern_hi_idx) {
+		len = chan->pattern_hi_idx - chan->pattern_lo_idx + 1;
+		bitmap_clear(lpg->lut_bitmap, chan->pattern_lo_idx, len);
+	}
 
-	bitmap_clear(lpg->lut_bitmap, lo_idx, len);
+	chan->pattern_lo_idx = 0;
+	chan->pattern_hi_idx = 0;
 }
 
 static int lpg_lut_sync(struct lpg *lpg, unsigned int mask)
@@ -870,18 +899,186 @@ static int lpg_brightness_single_set(struct led_classdev *cdev,
 	return 0;
 }
 
+static int lpg_pattern_mc_preflight(struct lpg_led *led, unsigned int len,
+				    unsigned int active_mask)
+{
+	struct lpg *lpg = led->lpg;
+	struct lpg_channel *chan;
+	unsigned int idx;
+	unsigned int i;
+	int range;
+
+	lockdep_assert_held(&lpg->lock);
+
+	bitmap_copy(lpg->lut_bitmap_tmp, lpg->lut_bitmap, lpg->lut_size);
+
+	for (i = 0; i < led->num_channels; i++) {
+		chan = led->channels[i];
+		if (chan->pattern_lo_idx == chan->pattern_hi_idx)
+			continue;
+
+		range = chan->pattern_hi_idx - chan->pattern_lo_idx + 1;
+		bitmap_clear(lpg->lut_bitmap_tmp, chan->pattern_lo_idx, range);
+	}
+
+	for (i = 0; i < led->num_channels; i++) {
+		if (!(active_mask & BIT(i)))
+			continue;
+
+		idx = bitmap_find_next_zero_area(lpg->lut_bitmap_tmp, lpg->lut_size,
+						 0, len, 0);
+		if (idx >= lpg->lut_size)
+			return lpg->lut_base ? -ENOMEM : -ENOSPC;
+
+		bitmap_set(lpg->lut_bitmap_tmp, idx, len);
+	}
+
+	return 0;
+}
+
+static int lpg_pattern_stop(struct lpg_led *led)
+{
+	struct lpg *lpg = led->lpg;
+	struct lpg_channel *chan;
+	unsigned int triled_mask = 0;
+	unsigned int i;
+	int ret;
+
+	lockdep_assert_held(&lpg->lock);
+
+	for (i = 0; i < led->num_channels; i++)
+		triled_mask |= led->channels[i]->triled_mask;
+	ret = triled_set(lpg, triled_mask, 0);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < led->num_channels; i++) {
+		chan = led->channels[i];
+		ret = lpg_sdam_configure_triggers(chan, 0);
+		if (ret < 0)
+			return ret;
+		ret = regmap_update_bits(lpg->map, chan->base + PWM_ENABLE_CONTROL_REG,
+					 LPG_ENABLE_CONTROL_OUTPUT |
+					 LPG_ENABLE_CONTROL_RAMP_GEN, 0);
+		if (ret)
+			return ret;
+		ret = lpg_clear_pbs_trigger(lpg, chan->lut_mask);
+		if (ret)
+			return ret;
+
+		chan->enabled = false;
+		chan->ramp_enabled = false;
+	}
+
+	return 0;
+}
+
+static int lpg_pattern_mc_update(struct lpg_led *led)
+{
+	struct led_classdev_mc *mc = &led->mcdev;
+	struct led_classdev *cdev = &mc->led_cdev;
+	struct lpg_pattern *pattern = &led->pattern;
+	struct led_pattern *scaled = led->scaled_pattern;
+	struct lpg *lpg = led->lpg;
+	struct lpg_channel *chan;
+	unsigned int lo_idx, hi_idx;
+	unsigned int i, j;
+	int ret;
+
+	lockdep_assert_held(&lpg->lock);
+
+	ret = lpg_pattern_stop(led);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+
+	for (i = 0; i < led->num_channels; i++) {
+		chan = led->channels[i];
+
+		/* Ignore pattern config for 0 brightness channel */
+		if (!mc->subled_info[i].brightness)
+			continue;
+
+		/* Rebuild the pattern based on component brightness. */
+		for (j = 0; j < pattern->len; j++) {
+			scaled[j].brightness =
+				DIV_ROUND_CLOSEST((u32)pattern->data[j].brightness *
+						  mc->subled_info[i].brightness,
+						  cdev->max_brightness);
+			scaled[j].delta_t = pattern->data[j].delta_t;
+		}
+
+		if (lpg->lut_base)
+			ret = lpg_lut_store(lpg, scaled, pattern->len, &lo_idx, &hi_idx);
+		else
+			ret = lpg_lut_store_sdam(lpg, scaled, pattern->len, &lo_idx, &hi_idx);
+		if (ret)
+			goto out_free;
+
+		chan->ramp_tick_ms = pattern->delta_t;
+		chan->ramp_ping_pong = pattern->ping_pong;
+		chan->ramp_oneshot = led->pattern_oneshot;
+		chan->ramp_lo_pause_ms = pattern->lo_pause;
+		chan->ramp_hi_pause_ms = pattern->hi_pause;
+		chan->pattern_lo_idx = lo_idx;
+		chan->pattern_hi_idx = hi_idx;
+	}
+
+	return 0;
+
+out_free:
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+	return ret;
+}
+
 static int lpg_brightness_mc_set(struct led_classdev *cdev,
 				 enum led_brightness value)
 {
 	struct led_classdev_mc *mc = lcdev_to_mccdev(cdev);
 	struct lpg_led *led = container_of(mc, struct lpg_led, mcdev);
+	unsigned int *old_brightness __free(kfree) = NULL;
+	unsigned int active_mask = 0;
+	unsigned int i;
+	int ret;
 
-	mutex_lock(&led->lpg->lock);
+	guard(mutex)(&led->lpg->lock);
+
+	if (led->pattern.len) {
+		old_brightness = kmalloc_array(mc->num_colors, sizeof(*old_brightness),
+					       GFP_KERNEL);
+		if (!old_brightness)
+			return -ENOMEM;
+
+		for (i = 0; i < mc->num_colors; i++)
+			old_brightness[i] = mc->subled_info[i].brightness;
+	}
 
 	led_mc_calc_color_components(mc, value);
-	lpg_brightness_set(led, cdev, mc->subled_info);
+	if (led->pattern.len) {
+		for (i = 0; i < mc->num_colors; i++)
+			if (mc->subled_info[i].brightness)
+				active_mask |= BIT(i);
+
+		/* Check LUT space before touching the running pattern */
+		ret = lpg_pattern_mc_preflight(led, led->pattern.len, active_mask);
+		if (ret) {
+			for (i = 0; i < mc->num_colors; i++)
+				mc->subled_info[i].brightness = old_brightness[i];
+			return ret;
+		}
 
-	mutex_unlock(&led->lpg->lock);
+		/* The pattern may be stopped already if this fails, drop the cache */
+		ret = lpg_pattern_mc_update(led);
+		if (ret) {
+			led->pattern.len = 0;
+			return ret;
+		}
+	}
+
+	lpg_brightness_set(led, cdev, mc->subled_info);
 
 	return 0;
 }
@@ -960,23 +1157,16 @@ static int lpg_blink_mc_set(struct led_classdev *cdev,
 	return ret;
 }
 
-static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
-			   u32 len, int repeat)
+static int lpg_prepare_pattern(struct lpg *lpg,
+			       struct led_pattern *led_pattern, u32 len,
+			       int repeat, struct lpg_pattern *prep)
 {
-	struct lpg_channel *chan;
-	struct lpg *lpg = led->lpg;
-	struct led_pattern *pattern;
 	unsigned int brightness_a;
 	unsigned int brightness_b;
-	unsigned int hi_pause = 0;
-	unsigned int lo_pause = 0;
 	unsigned int actual_len;
 	unsigned int delta_t;
-	unsigned int lo_idx;
-	unsigned int hi_idx;
 	unsigned int i;
 	bool ping_pong = true;
-	int ret = -EINVAL;
 
 	/* Hardware only support oneshot or indefinite loops */
 	if (repeat != -1 && repeat != 1)
@@ -996,15 +1186,16 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	if (len % 2)
 		return -EINVAL;
 
-	pattern = kzalloc_objs(*pattern, len / 2);
+	struct led_pattern *pattern __free(kfree) = kzalloc_objs(*pattern, len / 2);
+
 	if (!pattern)
 		return -ENOMEM;
 
 	for (i = 0; i < len; i += 2) {
 		if (led_pattern[i].brightness != led_pattern[i + 1].brightness)
-			goto out_free_pattern;
+			return -EINVAL;
 		if (led_pattern[i + 1].delta_t != 0)
-			goto out_free_pattern;
+			return -EINVAL;
 
 		pattern[i / 2].brightness = led_pattern[i].brightness;
 		pattern[i / 2].delta_t = led_pattern[i].delta_t;
@@ -1017,7 +1208,7 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * through the entire LUT, so prohibit this.
 	 */
 	if (len < 2)
-		goto out_free_pattern;
+		return -EINVAL;
 
 	/*
 	 * The LPG plays patterns with at a fixed pace, a "low pause" can be
@@ -1079,13 +1270,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 			 * specify hi pause. Reject other variations.
 			 */
 			if (i != actual_len - 1)
-				goto out_free_pattern;
+				return -EINVAL;
 		}
 	}
 
 	/* LPG_RAMP_DURATION_REG is a 9bit */
 	if (delta_t >= BIT(9))
-		goto out_free_pattern;
+		return -EINVAL;
 
 	/*
 	 * Find "low pause" and "high pause" in the pattern in the LUT case.
@@ -1093,43 +1284,64 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * duration of all steps.
 	 */
 	if (lpg->lut_base || lpg->lut_sdam) {
-		lo_pause = pattern[0].delta_t;
-		hi_pause = pattern[actual_len - 1].delta_t;
+		prep->lo_pause = pattern[0].delta_t;
+		prep->hi_pause = pattern[actual_len - 1].delta_t;
 	} else {
 		if (delta_t != pattern[0].delta_t || delta_t != pattern[actual_len - 1].delta_t)
-			goto out_free_pattern;
+			return -EINVAL;
+		prep->lo_pause = 0;
+		prep->hi_pause = 0;
 	}
 
+	prep->data = no_free_ptr(pattern);
+	prep->len = actual_len;
+	prep->delta_t = delta_t;
+	prep->ping_pong = ping_pong;
 
-	mutex_lock(&lpg->lock);
+	return 0;
+}
+
+static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
+			   u32 len, int repeat)
+{
+	struct lpg_channel *chan;
+	struct lpg *lpg = led->lpg;
+	struct lpg_pattern pattern;
+	unsigned int lo_idx;
+	unsigned int hi_idx;
+	unsigned int i;
+	int ret;
+
+	ret = lpg_prepare_pattern(lpg, led_pattern, len, repeat, &pattern);
+	if (ret)
+		return ret;
+
+	struct led_pattern *prep_data __free(kfree) = pattern.data;
+
+	guard(mutex)(&lpg->lock);
 
 	if (lpg->lut_base)
-		ret = lpg_lut_store(lpg, pattern, actual_len, &lo_idx, &hi_idx);
+		ret = lpg_lut_store(lpg, prep_data, pattern.len, &lo_idx, &hi_idx);
 	else
-		ret = lpg_lut_store_sdam(lpg, pattern, actual_len, &lo_idx, &hi_idx);
+		ret = lpg_lut_store_sdam(lpg, prep_data, pattern.len, &lo_idx, &hi_idx);
 
-	if (ret < 0)
-		goto out_unlock;
+	if (ret)
+		return ret;
 
 	for (i = 0; i < led->num_channels; i++) {
 		chan = led->channels[i];
 
-		chan->ramp_tick_ms = delta_t;
-		chan->ramp_ping_pong = ping_pong;
+		chan->ramp_tick_ms = pattern.delta_t;
+		chan->ramp_ping_pong = pattern.ping_pong;
 		chan->ramp_oneshot = repeat != -1;
 
-		chan->ramp_lo_pause_ms = lo_pause;
-		chan->ramp_hi_pause_ms = hi_pause;
+		chan->ramp_lo_pause_ms = pattern.lo_pause;
+		chan->ramp_hi_pause_ms = pattern.hi_pause;
 
 		chan->pattern_lo_idx = lo_idx;
 		chan->pattern_hi_idx = hi_idx;
 	}
 
-out_unlock:
-	mutex_unlock(&lpg->lock);
-out_free_pattern:
-	kfree(pattern);
-
 	return ret;
 }
 
@@ -1150,23 +1362,55 @@ static int lpg_pattern_single_set(struct led_classdev *cdev,
 }
 
 static int lpg_pattern_mc_set(struct led_classdev *cdev,
-			      struct led_pattern *pattern, u32 len,
+			      struct led_pattern *led_pattern, u32 len,
 			      int repeat)
 {
 	struct led_classdev_mc *mc = lcdev_to_mccdev(cdev);
 	struct lpg_led *led = container_of(mc, struct lpg_led, mcdev);
-	unsigned int triled_mask = 0;
-	int ret, i;
+	struct lpg *lpg = led->lpg;
+	struct lpg_pattern pattern;
+	unsigned int active_mask = 0;
+	unsigned int i;
+	int ret;
+
+	ret = lpg_prepare_pattern(lpg, led_pattern, len, repeat, &pattern);
+	if (ret)
+		return ret;
 
+	struct led_pattern *prep_data __free(kfree) = pattern.data;
+
+	if (pattern.len > lpg->lut_size)
+		return -EINVAL;
+
+	guard(mutex)(&lpg->lock);
+
+	/*
+	 * Check LUT space before replacing the cached pattern, so that a
+	 * failure leaves the running pattern and its cached state intact.
+	 */
 	for (i = 0; i < led->num_channels; i++)
-		triled_mask |= led->channels[i]->triled_mask;
-	triled_set(led->lpg, triled_mask, 0);
+		if (mc->subled_info[i].brightness)
+			active_mask |= BIT(i);
 
-	ret = lpg_pattern_set(led, pattern, len, repeat);
-	if (ret < 0)
+	ret = lpg_pattern_mc_preflight(led, pattern.len, active_mask);
+	if (ret)
+		return ret;
+
+	memcpy(led->pattern.data, prep_data, pattern.len * sizeof(*prep_data));
+	pattern.data = led->pattern.data;
+	led->pattern = pattern;
+	led->pattern_oneshot = repeat != -1;
+
+	/*
+	 * The hardware may already have been stopped if the update fails now,
+	 * so don't keep a cached pattern that is no longer being played.
+	 */
+	ret = lpg_pattern_mc_update(led);
+	if (ret) {
+		led->pattern.len = 0;
 		return ret;
+	}
 
-	led_mc_calc_color_components(mc, LED_FULL);
 	lpg_brightness_set(led, cdev, mc->subled_info);
 
 	return 0;
@@ -1174,24 +1418,19 @@ static int lpg_pattern_mc_set(struct led_classdev *cdev,
 
 static int lpg_pattern_clear(struct lpg_led *led)
 {
-	struct lpg_channel *chan;
 	struct lpg *lpg = led->lpg;
-	int i;
-
-	mutex_lock(&lpg->lock);
+	unsigned int i;
+	int ret;
 
-	chan = led->channels[0];
-	lpg_lut_free(lpg, chan->pattern_lo_idx, chan->pattern_hi_idx);
+	guard(mutex)(&lpg->lock);
 
-	for (i = 0; i < led->num_channels; i++) {
-		chan = led->channels[i];
-		lpg_sdam_configure_triggers(chan, 0);
-		lpg_clear_pbs_trigger(chan->lpg, chan->lut_mask);
-		chan->pattern_lo_idx = 0;
-		chan->pattern_hi_idx = 0;
-	}
+	ret = lpg_pattern_stop(led);
+	if (ret)
+		return ret;
 
-	mutex_unlock(&lpg->lock);
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+	led->pattern.len = 0;
 
 	return 0;
 }
@@ -1430,6 +1669,17 @@ static int lpg_add_led(struct lpg *lpg, struct fwnode_handle *fw)
 
 		/* Register pattern accessors if we have a LUT block or when using PPG */
 		if (lpg->lut_base || lpg->lpg_chan_sdam) {
+			led->pattern.data = devm_kcalloc(lpg->dev, lpg->lut_size,
+							 sizeof(*led->pattern.data), GFP_KERNEL);
+			if (!led->pattern.data)
+				return -ENOMEM;
+
+			led->scaled_pattern = devm_kcalloc(lpg->dev, lpg->lut_size,
+							   sizeof(*led->scaled_pattern),
+							   GFP_KERNEL);
+			if (!led->scaled_pattern)
+				return -ENOMEM;
+
 			cdev->pattern_set = lpg_pattern_mc_set;
 			cdev->pattern_clear = lpg_pattern_mc_clear;
 		}
@@ -1546,6 +1796,9 @@ static int lpg_init_lut(struct lpg *lpg)
 	lpg->lut_bitmap = devm_bitmap_zalloc(lpg->dev, lpg->lut_size, GFP_KERNEL);
 	if (!lpg->lut_bitmap)
 		return -ENOMEM;
+	lpg->lut_bitmap_tmp = devm_bitmap_zalloc(lpg->dev, lpg->lut_size, GFP_KERNEL);
+	if (!lpg->lut_bitmap_tmp)
+		return -ENOMEM;
 
 	return 0;
 }

-- 
2.43.0

