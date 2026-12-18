Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590097;
	b=GJTKkdeRa37qcq8icVY+XirWofBLXZSHWfIrWozV8oP5uiQY8Hz0w0VbYao4nQCXlE30
	 GZ9IraxpDwYrqG3zy1zgIJuuVQT5uJfoFBXAoJbftFnBUZUPvVO+ZfcC2Jkp/i/EIAH+k
	 chvigLFNRtTIFH22MGUEncAFcU3Z4TptVkbTmFVAoXR8wCBHUVcoczyDZ4NFN09DaLOVS
	 8XrhhCHxk939A47A21wy8VxhR1JkX43m1Av08qnwQNAm0u+NQD+VtNuvtMGrTvLbaaOLC
	 YduGFaM8lpdlHxpphblVEDqozbyaCQ9vXorfx6bxMGd9fq+J/0EVQF8MdDXnbsKm/hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7+lrrwK3nYumdMcpAvk7eQIkPXPnTG+VnDA0RZhR4RM=;
	b=wWt0XbkYyMKSuP6feQDaiaP4EggZ/3awjKRgAQxYc4NsPeKT4rTsfYFHLdT0/wzsy18M
	 tvNo8ygVeYXzHybZlj6bCBVoQLMfsXcXlId2OaqpSyYDjG+yONDVkRUrcTbGN5SrDsz2w
	 xytVFLQ5Oj9dn+CClekOSjenhEN9Njweluz7MDUqCJ8XDt3sBolaDKrMe1YbFCd86ftUa
	 RiAsC5V2j1G2ZVrD1C1ZO/9xylqJpVp2flkjqMJQpmYKdmDKw24WcPQNvuMxjZC/BtttX
	 u7MWJYyirH/3gkwDYua1pUIz9fAoZ2Q1a6wHXIj/zPDcifZRXOPPuGPxbO1N2HHmlmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U72HmfSq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRI505VW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0C560A260A
	for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 10:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC0C560A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U72HmfSq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRI505VW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q86B2015411
	for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 10:34:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7+lrrwK3nYumdMcpAvk7eQIkPXPnTG+VnDA0RZhR4RM=; b=U72HmfSqfGM96x4t
	9+oSihDBrpUruGCKxKUGFqk+tDj+xZ8Sy/JCr7MpNjg3xm1RKcY1KYuNPs8WZYt1
	6OZSi2dXAuAoohBDclFy83sX01Aix/xMSls5gMgFxYXr4sCIEOxoeKGfvI25Ds2I
	rTFvI14CIqZOh2gi5UGC1Mu7evPgsS8Kw6BkTgVBP1kA3Ni/xg2EjFGN5D+6XSnX
	QXx6cdwzzokY7dJ7lb3+qd7tpnKXKlOW4TEOP+EzvO62QApi6zHWsbYaHXe9Gvrc
	MPEBNkDp/pLlYW/2PJKy1QEirJbLW1UuGYbB0hlZgNdct+dm3fMarKAQjVCaFxe9
	aMlHJA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab7x7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 10:34:55 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so5443693c88.0
        for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 02:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590094; x=1798194894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+lrrwK3nYumdMcpAvk7eQIkPXPnTG+VnDA0RZhR4RM=;
        b=dRI505VWmUOdL52pnaR7lmnsM1tnwgwlbf+T4+hwaCpPtHWAL+Sgev0tJktyxCLODt
         GfZxVVwKq7YS/vSgQe7A4apdfItpz8dptzw/DIqZ13MFwvBJNCLfkpep4+w0stcKN/oh
         Urd7FRJd2olXKetCTn+mRfmz4EDJcDSCEO+HbYD45xpMovRUrkFPAYDjURItBB1yt1z1
         Lsly+m7k6DDQ/bEP75R31bxXlUeYaLhNEUImOylA9r0jdeTeF3b7h0fNRvx5OQbRXKtm
         a9zPel9ECsV4tjWF0Ds1FvKqv9626vQItha1FUyf2b5ZdHvt3wJy5RMXaithXXIUoO6I
         NuwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590094; x=1798194894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7+lrrwK3nYumdMcpAvk7eQIkPXPnTG+VnDA0RZhR4RM=;
        b=fNUqsEN+QiqOiwmU4mjoq0ln95oEUmPGF42h9coS/TSsicUZHxZMA48dUhurC83lZL
         VoZ7pPSL8gwYoTT3egi4n9Eai52j7N8MUQfMYdOgWnN2ZDuHO9IxNE8dmHrk7cJ+crTI
         qJDG5zu6ElcB/OTUp6A9Hcc3CoZFuzduUea6ckPtKjyEbA3nxbHaSrG2YeRjOBEHiiZs
         kGI8rakf/4zf02lI/b51HhAC3cSwWepJAQy5Z+d310uOzfwheSi9eCgk+MEJRXXv2AH3
         tIOYmCp+mV8oZdCL/2QJSc7p+OvIIuPY1NA+CYSyCQPxXS/p9Ccg8BUi3JRldQ/4o570
         v/JA==
X-Forwarded-Encrypted: i=1; AL+hErH6/+NczBExTc+Cg6VBLJptGcyd1Mea7h7vYEM+eCNLve0cblE/0nHmCvpfcK/kCBWvUeNiReukr1Eh@vger.kernel.org
X-Gm-Message-State: AB4q+uFKC4Vb8wiMhrLLSIUOlmScYnPPvTcDHZ9a425MvhbmVcMRN/CB
	yeSwQ5Nrv+0Yd8+KccT5AFHqZD56cZgCxz7mh/IT3KHaIvIkwXGlgRHvYe/Gp2Ign86EWmOc0zQ
	hYfoRHtPoRa+d7tbl1q7u9iWV1DlXDyNFeMo7Fch8GdlAMieFxj70uraZSBfjlyvw
X-Gm-Gg: AZFdTZdNYg/k6zaF/K3HSaAeU7cglaGRUQL7tDmWvPCgmQSHMmBedZfX6xpvfJcGDR2
	EbDerOMDWba228zY2ldXAYQTnLhMUulRiD+yE7DKL9a5OqVP+0mE08mj0QaAe0o1GNjaqjehpxO
	W8mRnrdYnYBJ/wxNI5chNaQBVfiVq+if6aV0lZ57U/3VwXkPMdc0KnKho7TVw0deeGQ/GY1Of7t
	MQG8gCjVr2KCd8U47zGHYUmpIZvkNnwxmMQeRq0C5Fl+iQ0yYui3C4z6uFSsS23Pk4LBlmCb/XS
	wxmpoXtvJTRzlPwX0OzPjMZB3NI+KIa+XXwWl843zULrLgYtlw9piCxgWhTV0RgBjbw8obAqoFv
	TTF+4JPvgv+Qz7M9TtO6iqcd+vMi5lR/2ZBJNPWDMKWLi9me3ujA+7q/PzKZZ4sfgFJT6gnjloY
	/YqrXS69zGLkuGqGYUsymtzRA42IRgRNqzWOtR
X-Received: by 2002:a05:701a:cbd4:20b0:1b6:19f9:2320 with SMTP id a92af1059eb24-1bc0a21efdamr5278584c88.10.1797590093863;
        Fri, 18 Dec 2026 02:34:53 -0800 (PST)
X-Received: by 2002:a05:701a:cbd4:20b0:1b6:19f9:2320 with SMTP id a92af1059eb24-1bc0a21efdamr5278551c88.10.1797590093231;
        Fri, 18 Dec 2026 02:34:53 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bee8bfe156sm3687407c88.10.2026.12.18.02.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:34:52 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 02:34:48 -0800
Subject: [PATCH v5 3/3] leds: rgb: leds-qcom-lpg: Fix LED color balancing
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
Message-Id: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-3-ece4e9005d76@oss.qualcomm.com>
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
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590088; l=22142;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=hb7/AKF0EYRzFiV+7awmcG2IdKb2oHUhOwJJRJN+v2U=;
 b=ADS23e/fP5YJT7M+735Ft+yB4VfL/l547JSKm3zVUsJRgopy7HfXkulZAFZj2UBYqtFMxY6UV
 y6YkalOtJhLCyFg8P1HZfI4InU1clsVPioajm98mZXyPK2RgGrtBo5J
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b250c4f cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Io4XL-xShgZqACXwa3cA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX9w2d8bNkw/n+
 oEyDa57U0Ol90pz1UsQvE6SfD/JNE168UqqKC/3zIoY8l1IuBfSrs5jlgie7E0bvQtmEYCEuTDp
 KW8GjwkVZoJIj0KtgsfqFK3BOokbLTo=
X-Proofpoint-GUID: 99U9EdQiQaoGUMGdJUzZkkAy_LWF1PNd
X-Proofpoint-ORIG-GUID: 99U9EdQiQaoGUMGdJUzZkkAy_LWF1PNd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXycY+bRBeR7Xt
 IfOS/Adp5h9LSUcJXsfUX8EY6Q89oU97HljNIpyXiof5r4j5VzYgKA0FqqCFhUD14wWb25UkjEd
 nwLEHl+QgWYBWdzHlE4yPcfHhi9a/f0yawyQsi8BVavvbgO50BTDifWsVZxgd0GwTW1bRFH/ROH
 KqOe/ota+FQYJ+HJwKJ8wMOFNN2bR0pLvSMf9C2CzFQvCqPAV1EEFjBRGYipjK1/bwUlYG8snhV
 mFJgdA6UyPRHQ+YKZmipwPxondGriNdLCFjDtmCp/UL8I0fm29a+YW8Mg2XiasggHk55FBpPm/b
 M1Zazk6wfiKeLg7RNfkysz+XQfr0GrsfsyuzkIhRe+5mRCBxljqbbU6EyCKS1r+k3IMChPsXo8n
 rzsagap1C0AVrN6hqwLOntPjdBxnfBCcYh9C3OwAceWIc6Ghyjh4KxWpi15FzfAot+xBwHD7F5C
 RLRcNbgqGTFifFwh2FA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

lpg_pattern_set() programs one unscaled LUT and assigns it to
every LPG channel. RGB and multicolor LEDs therefore replay identical
brightness values regardless of multi_intensity, making the output
white-balanced rather than preserving the requested color.

Fix this by normalizing the requested pattern once, scaling its
brightness values by each sub-LED's calculated brightness (derived from
the global brightness and multi_intensity), and allocating and
programming a separate LUT range for every sub-LED with non-zero
brightness. Check that the LUT has enough room for all of them before
touching the running pattern, stop the channels before replacing or
releasing their LUTs, and release all per-channel allocations if an
update fails. If the global brightness is 0 when hw_pattern is written,
the pattern starts at full brightness and the global brightness is set to
its maximum value, as for single-color LEDs, so that a later
multi_intensity update keeps the pattern running. Writing a brightness of
0 turns the LED off.

Scaling the pattern per channel means that it has to be refreshed when
the scaling inputs change. A pattern that is scaled only when it is
installed would leave already-enabled channels with stale LUT values
after brightness or multi_intensity is updated, and a channel whose
calculated brightness was zero at that time has no LUT and would fall
back to static PWM when its brightness becomes non-zero later.

Handle this by caching the normalized, unscaled pattern and repeat
state. On each multicolor brightness callback, stop the running pattern,
release its per-channel LUTs, rebuild them from the current calculated
sub-LED brightness, and restart the active channels. Clear the cached
pattern when it is removed or can no longer be played. This refresh
requirement was identified by OpenAI Codex when I used it to review the
original change.

The change has been tested on a Maili QRD device and confirmed that the
HW pattern of a multicolor LED could be scaled and refreshed correctly
whenever hw_pattern, brightness, multi_intensity were updated.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Fixes: 6ab1f766a80a ("leds: rgb: leds-qcom-lpg: Add support for PPG through single SDAM")
Fixes: 5e9ff626861a ("leds: rgb: leds-qcom-lpg: Include support for PPG with dedicated LUT SDAM")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 Documentation/leds/leds-qcom-lpg.rst |   9 +
 drivers/leds/rgb/leds-qcom-lpg.c     | 416 +++++++++++++++++++++++++++++------
 2 files changed, 359 insertions(+), 66 deletions(-)

diff --git a/Documentation/leds/leds-qcom-lpg.rst b/Documentation/leds/leds-qcom-lpg.rst
index d6a76c38c581..1b1209ea3572 100644
--- a/Documentation/leds/leds-qcom-lpg.rst
+++ b/Documentation/leds/leds-qcom-lpg.rst
@@ -39,6 +39,15 @@ described below). As the LPG hardware is not able to perform the linear
 transitions expected by the leds-trigger-pattern format, each entry in the
 pattern must be followed a zero-length entry of the same brightness.
 
+For multicolor LEDs, each pattern brightness value is scaled by the component
+brightness calculated from the global ``brightness`` and ``multi_intensity``
+values. If the global ``brightness`` is zero when ``hw_pattern`` is written,
+the pattern starts at full brightness (scaled by ``multi_intensity``), as for
+single-color LEDs, and ``brightness`` is set to its maximum value. A component
+whose calculated brightness is zero does not have a LUT range allocated.
+Changing either value while a hardware pattern is active rebuilds the
+per-component LUT ranges.
+
 Simple pattern::
 
     "255 500 255 0 0 500 0 0"
diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 9cfac8c1a120..b0058c610cc4 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -149,11 +149,33 @@ struct lpg_channel {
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
+ * @saved_brightness:	scratch buffer to restore sub-LED brightness on failure
+ * @pattern_oneshot:	whether the cached pattern is played only once
  * @channels:		list of channels associated with the LED
  * @num_channels:	number of @channels
  */
@@ -162,6 +184,10 @@ struct lpg_led {
 
 	struct led_classdev cdev;
 	struct led_classdev_mc mcdev;
+	struct lpg_pattern pattern;
+	struct led_pattern *scaled_pattern;
+	unsigned int *saved_brightness;
+	bool pattern_oneshot;
 
 	unsigned int num_channels;
 	struct lpg_channel *channels[] __counted_by(num_channels);
@@ -177,6 +203,7 @@ struct lpg_led {
  * @lut_base:	base address of the LUT block (optional)
  * @lut_size:	number of entries in the LUT block
  * @lut_bitmap:	allocation bitmap for LUT entries
+ * @lut_bitmap_tmp: scratch bitmap for LUT allocation preflight
  * @pbs_dev:	PBS device
  * @lpg_chan_sdam:	LPG SDAM peripheral device
  * @lut_sdam:	LUT SDAM peripheral device
@@ -201,6 +228,7 @@ struct lpg {
 	u32 lut_base;
 	u32 lut_size;
 	unsigned long *lut_bitmap;
+	unsigned long *lut_bitmap_tmp;
 
 	struct pbs_dev *pbs_dev;
 	struct nvmem_device *lpg_chan_sdam;
@@ -393,15 +421,18 @@ static int lpg_lut_store(struct lpg *lpg, struct led_pattern *pattern,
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
@@ -870,18 +901,181 @@ static int lpg_brightness_single_set(struct led_classdev *cdev,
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
+	/* Release the LUT space even if stopping the pattern fails */
+	ret = lpg_pattern_stop(led);
+
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+
+	if (ret)
+		return ret;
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
+	unsigned int active_mask = 0;
+	unsigned int i;
+	int ret;
 
-	mutex_lock(&led->lpg->lock);
+	guard(mutex)(&led->lpg->lock);
+
+	if (led->pattern.len)
+		for (i = 0; i < mc->num_colors; i++)
+			led->saved_brightness[i] = mc->subled_info[i].brightness;
 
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
+				mc->subled_info[i].brightness = led->saved_brightness[i];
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
@@ -960,23 +1154,16 @@ static int lpg_blink_mc_set(struct led_classdev *cdev,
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
@@ -996,15 +1183,16 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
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
@@ -1017,7 +1205,7 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * through the entire LUT, so prohibit this.
 	 */
 	if (len < 2)
-		goto out_free_pattern;
+		return -EINVAL;
 
 	/*
 	 * The LPG plays patterns with at a fixed pace, a "low pause" can be
@@ -1079,13 +1267,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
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
@@ -1093,43 +1281,64 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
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
 
@@ -1150,57 +1359,112 @@ static int lpg_pattern_single_set(struct led_classdev *cdev,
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
+	unsigned int old_brightness;
+	unsigned int i;
+	int ret;
+
+	ret = lpg_prepare_pattern(lpg, led_pattern, len, repeat, &pattern);
+	if (ret)
+		return ret;
+
+	struct led_pattern *prep_data __free(kfree) = pattern.data;
+
+	if (pattern.len > lpg->lut_size)
+		return -EINVAL;
+
+	guard(mutex)(&lpg->lock);
 
+	/*
+	 * Check LUT space before replacing the cached pattern, so that a
+	 * failure leaves the running pattern and its cached state intact, and
+	 * recalculate subled_info[i].brightness from the global brightness, so
+	 * that it doesn't use stale values from the deferred set_brightness work.
+	 *
+	 * Start the pattern at full brightness if the global brightness is 0,
+	 * and report it, so that a later brightness or multi_intensity update
+	 * keeps the pattern running and a brightness of 0 turns the LED off.
+	 */
+	for (i = 0; i < mc->num_colors; i++)
+		led->saved_brightness[i] = mc->subled_info[i].brightness;
+
+	old_brightness = cdev->brightness;
+	if (!cdev->brightness)
+		cdev->brightness = cdev->max_brightness;
+
+	led_mc_calc_color_components(mc, cdev->brightness);
 	for (i = 0; i < led->num_channels; i++)
-		triled_mask |= led->channels[i]->triled_mask;
-	triled_set(led->lpg, triled_mask, 0);
+		if (mc->subled_info[i].brightness)
+			active_mask |= BIT(i);
+
+	ret = lpg_pattern_mc_preflight(led, pattern.len, active_mask);
+	if (ret) {
+		/* Keep the brightness of the pattern that is still running */
+		cdev->brightness = old_brightness;
+		for (i = 0; i < mc->num_colors; i++)
+			mc->subled_info[i].brightness = led->saved_brightness[i];
+		return ret;
+	}
 
-	ret = lpg_pattern_set(led, pattern, len, repeat);
-	if (ret < 0)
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
 }
 
-static int lpg_pattern_clear(struct lpg_led *led)
+static int lpg_pattern_clear(struct lpg_led *led, bool stop)
 {
-	struct lpg_channel *chan;
 	struct lpg *lpg = led->lpg;
-	int i;
-
-	mutex_lock(&lpg->lock);
+	struct lpg_channel *chan;
+	unsigned int i;
+	int ret = 0;
 
-	chan = led->channels[0];
-	lpg_lut_free(lpg, chan->pattern_lo_idx, chan->pattern_hi_idx);
+	guard(mutex)(&lpg->lock);
 
-	for (i = 0; i < led->num_channels; i++) {
-		chan = led->channels[i];
-		lpg_sdam_configure_triggers(chan, 0);
-		lpg_clear_pbs_trigger(chan->lpg, chan->lut_mask);
-		chan->pattern_lo_idx = 0;
-		chan->pattern_hi_idx = 0;
+	/* Free the LUT space even if stopping the pattern failed. */
+	if (stop) {
+		ret = lpg_pattern_stop(led);
+	} else {
+		for (i = 0; i < led->num_channels; i++) {
+			chan = led->channels[i];
+			lpg_sdam_configure_triggers(chan, 0);
+			lpg_clear_pbs_trigger(lpg, chan->lut_mask);
+		}
 	}
 
-	mutex_unlock(&lpg->lock);
+	for (i = 0; i < led->num_channels; i++)
+		lpg_lut_free(led->channels[i]);
+	led->pattern.len = 0;
 
-	return 0;
+	return ret;
 }
 
 static int lpg_pattern_single_clear(struct led_classdev *cdev)
 {
 	struct lpg_led *led = container_of(cdev, struct lpg_led, cdev);
 
-	return lpg_pattern_clear(led);
+	return lpg_pattern_clear(led, false);
 }
 
 static int lpg_pattern_mc_clear(struct led_classdev *cdev)
@@ -1208,7 +1472,7 @@ static int lpg_pattern_mc_clear(struct led_classdev *cdev)
 	struct led_classdev_mc *mc = lcdev_to_mccdev(cdev);
 	struct lpg_led *led = container_of(mc, struct lpg_led, mcdev);
 
-	return lpg_pattern_clear(led);
+	return lpg_pattern_clear(led, true);
 }
 
 static inline struct lpg *lpg_pwm_from_chip(struct pwm_chip *chip)
@@ -1432,6 +1696,23 @@ static int lpg_add_led(struct lpg *lpg, struct fwnode_handle *fw)
 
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
+			led->saved_brightness = devm_kcalloc(lpg->dev, led->mcdev.num_colors,
+							     sizeof(*led->saved_brightness),
+							     GFP_KERNEL);
+			if (!led->saved_brightness)
+				return -ENOMEM;
+
 			cdev->pattern_set = lpg_pattern_mc_set;
 			cdev->pattern_clear = lpg_pattern_mc_clear;
 		}
@@ -1548,6 +1829,9 @@ static int lpg_init_lut(struct lpg *lpg)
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

