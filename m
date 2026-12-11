Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970906;
	b=MVd32TTnOTCynWYiWRaPLu92NmhBFRGv7zRFFtlOt2VLozfJ59RK8ZuPaT2myNdz3cdl
	 NHpSbA/u92FRekyEI0Hx9himrKNXT24nPN1qOyYe7/qI3RXgGIheKBPBgya3tR4E1Yhja
	 Tg+muP7ka6gkfJn2Le0ZGT1k7+/obparW+0kfe6/mNh90+CcrBUVFdW/52NEkEfBc71Om
	 3JRiB2Nj2sj/BF2hsu0if/Q4uf2ib03IFRR9oVhumyDRh7wTEhtvMfZ+JkI7dVkcIFd4U
	 FwYAAT6gT3iacJIqXZw+owfoqGoQOnArmB4rm9zLU/weyF19VtKzU/edjfhgyMQuX5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=61Xrs+mAvVH7BKLmZbDkZwtd3Rj3gEi7TPUyIVnsEHQ=;
	b=PVjrw6ZThCAOionkhPcBvcHhA1PCELawVJ5v0qipwjBW3prc/rSxMcj2w7nBH1sxhmoV
	 R6OYRL9qWpe9t3VM2FBvYlv3BB+TmfJkaA0xomKE6Y4GzghOWq6+TnfenO5jRWcMtj44p
	 hfLfzWCcSAM49f8XcUbChOEOCvYzJruFaogf7kfjUmC/2DYsuvAE6C+dJF8h/5IPfYRCS
	 A/R952dz6GQPeeA+TMuMlWJhXnE45x5O4HDjdbHXgPwPcvexsNQbqtmkNywzX45AS/SaC
	 1TT+CixGHMvgeBZkQoWg1ELOcIlE2B7lmaI7Ktw9CjQzhibsNEJQ1fYmMFymj9InHTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VQT2LNDu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=joeZuKeh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDC7606A695
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDC7606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VQT2LNDu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=joeZuKeh
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JR3q3981145
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:35:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	61Xrs+mAvVH7BKLmZbDkZwtd3Rj3gEi7TPUyIVnsEHQ=; b=VQT2LNDudhKCilxS
	/SuIpoXIj4gZM1tC9zwB6bbabyq1oIEDitAXbqsf1aPBUqfdQ+tRKUrj8y1Y9jEd
	8PedRiHxI8LoW6fjb+Vdl6yrgEJjgdssM0y1moqls+BEA0bxsz988m1Eck+1IZJ/
	Pa9bYd1dynjyyWOuxWJTtxnVdsre52rcvBICHjNXgMXbPNFtA/56ldvtem24HLfn
	W41JonRyeN0ugGpwqzkZy0RxoHHMBSawa5czB48hXGQEAze2Su+aOxgAef8miZx3
	j7hoowSUZ7YStK1v7dWT7qaYGw1iRX77WLrhI68YxOUli9P84SftMlXlpKW7374M
	jvMEBA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8g1ws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 06:35:05 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso536378a91.3
        for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 22:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970904; x=1797575704; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=61Xrs+mAvVH7BKLmZbDkZwtd3Rj3gEi7TPUyIVnsEHQ=;
        b=joeZuKeh5/IEqUAUBPDKAIC1/sF8pjQyWdqLcczqYpdI+ujPkPae5E8z274suc/B4B
         lVx/NbNbZQWWHwiyXWsEMJJ0FH8hWRjVyUR46QSOWfcogcEKGHTgGMEtzHPrXYeUuogX
         Qnh/cM3yqFcQcbgDb66YjE1RTFlMHQVhRiuLh4GsDI3ZFNqCWInIU6hNOoVlssgWxcla
         Ie5qs68Tr9EcSliNnS9Siwjw5dL72rbQOCrMp4gR9bWGp5nkYEFnnFR7h/4dQ18q5Gq/
         2rfi8RWt69zP+fmLoAZYehQb4A58NOOFSB5Mt9eDWede+sUgNMljhRyEhGeUzcORNazJ
         dkog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970904; x=1797575704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61Xrs+mAvVH7BKLmZbDkZwtd3Rj3gEi7TPUyIVnsEHQ=;
        b=cNHnUzaFsAnVjOPuDVr2i5EGkNrvqiDCINdmZdAqNZrZsYyobJ+q0PQAcebTPZ3Cfo
         bbLzj4AFhRUdSXCKkkYcbj83B5O+ayQh/O5expWwXxCeZX2IKfm6BmCL/YTECrnivLHG
         /qBeOUpnhq5L69HJY4F0xVDZejviB5AQiM15ErLaZWjlykyXFIV6PvCsSQs2wNGFXVF5
         yGsV74x74xwGjoNAIxb1usmXCg/MQCCOt7Xy7Odmv0ebc5uvq2Rs52e7osS9UtVzMpz5
         wxnkddyOsqFSo7AovTVejrUS/nMsLyYM+wxlSCVBh1fzQG+9IS8MaBSYE7NZLxiAb7m3
         kECg==
X-Forwarded-Encrypted: i=1; AL+hErFAKTNd8Ub6IONbZBFUTKjg7/oYJFG31OO5K/5gea77V/Uqk93EFmG6wtyiKzlLJ2QwIhSyHlfTFJG8@vger.kernel.org
X-Gm-Message-State: AB4q+uGomOtrFs3OYM4hchdcVr947ei+5TOqxbocLHMNYf09sS/LpCOg
	hk8hmZQi9Be2lw68KdgRhOx6n7jT4M/bjj8QqFYHYvfnedYVkUtRB/ByTQkfz8Hd+hAPI/mq66P
	Y0C4k8+oRMfZd6jgWTDcxwF9bZGNOXNhZ4uWUyduw2soxltfHDv2J0y1eVL7rWvlk
X-Gm-Gg: AZFdTZfznyJYVWaGJ9gfAiDqtlCOTvyKr7H5gonA33+yoQKVkxAlipwj7mjfoDKUM1A
	RSjbTDq1hvsPdn21eBNwcDEkH5BVW+UR4ciSS8lRy+P9P5euE3ScfWRsIExdEF4UN03s16k+bjA
	TVu8m9qBe/ZNbeTqDNG463/czku7JkQkYgdt8Z1UbhmNark14bV4koEOtEt1wfx2Uv8NrywIlw/
	Sc87HW2zkOhEliBY0BL61DNpuOoYqXWAbEafpey97VsWjSt9nTZY9lg6+OwxhCwPgYnDL2k0iCf
	FI6fzi8CxLQ8RZid4L/2N2GpCd/lvAEhiIv1dGnAzV3xSFWCpV5z1oLC5PjrBitDGfgRe7aGm9k
	1oHax4kSjlyoQUXYh2ShatPjGJmEg3dHRVoMyZxayQ/wt6fIMUft53JUI2Skgaht6BCDccfttgT
	DnBGEIVDFGz+vKO1sVUefOZGE3
X-Received: by 2002:a17:90b:2f46:b0:3b8:a43c:915a with SMTP id 98e67ed59e1d1-3b8ba6d6860mr1401641a91.23.1796970903887;
        Thu, 10 Dec 2026 22:35:03 -0800 (PST)
X-Received: by 2002:a17:90b:2f46:b0:3b8:a43c:915a with SMTP id 98e67ed59e1d1-3b8ba6d6860mr1401576a91.23.1796970902833;
        Thu, 10 Dec 2026 22:35:02 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1213606a91.3.2026.12.10.22.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:35:02 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 22:34:50 -0800
Subject: [PATCH v4 4/4] leds: rgb: leds-qcom-lpg: Add PWM frequency mode
 support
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
Message-Id: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-4-0c26c69df009@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970890; l=17082;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=uHUii+Jdt6YtA8qOtxR6pN+vSEvfINO20Q/GAqmZ4Yo=;
 b=mWCARLZ/de4b3cVDNhRSJ/bERxDI2r/tQBnVhl4Z+v0zB7JXJ8yO+5zGuSjLkDiFDoLAJclIT
 OFiWhkPvydjCBhVZ08yKZqb2vJ5PSF51AbWN6ggJwURe2J6ViFHX915
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXz/4omZNjX4+x
 MDNuHb9I4kXwpQjVySV7qsxpSjvOJUIV+quuYxDeALvjn5Ox9z1caBeByqMAIqRhadmYWDEFaX2
 q0yqYG03GC8QebKu8cNHNKABZay5hiGQnzB8TAKVX8G/o3M1jO5qPDfqXI1lOwFaUdT+i3W/TaT
 +hSRQ239rhTss3SmLg1OMGxO42RzB18r5i1vxwumo7ebl0ASqqpyeZCZa2yUuv0drlsUdX+TpGz
 gzknmyRHsulWqIWUIl6zdS/eLkUOJiAgyJedqDbSRJU8RtQXrkeELjXM3tapHT/849TOnO555Je
 gmpMXpR+3jYNGt0l8n5Th/gglfCZfSpXRDX9q9r6z+sHedgIVDTKZhGFPFzLRfjRIsFzfMPiWZC
 8dkEhd7cdlNkwPzrPFA5j2nD2rTBh61rQ6WaF5SEPJ4LYAbK4rqd6K/vjO0ffpH1M17eKOIG65c
 8GhCBVdImXMOEHm94pQ==
X-Proofpoint-ORIG-GUID: s7qU84nRIfIC1fjwi8W9NX9ZbUaudTCQ
X-Proofpoint-GUID: s7qU84nRIfIC1fjwi8W9NX9ZbUaudTCQ
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1b9999 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pEpp0ArGvBcn6Mt3C7IA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX8DjgxQcgAWO6
 3CL+hs+q/X9kepyN+5ocsZXHCbdM8tVsi5mUmspPua+qqP9d4yfiosnE460mUJcu2fCzMx/a9bw
 xZo6Wzr085P1MEowj9N1BlNi7D9r6o8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110024

Certain PWM channels on a PMIC (e.g. PM8350C PWM4) support a Frequency
Mode (FM) that can generate waveforms with more frequency points than
the standard LPG PWM mode. The trade-off is that the duty cycle can
only be fixed at 50%. Add the FM support and try to use it when the
PWM channel is requested to set a duty cycle to exactly 50%.

Instead of always selecting the frequency mode which might generate
the PWM waveform with less timing accuracy, the Codex AI suggested
and implemented an update that compares the PWM period and duty timing
accuracy in standard PWM mode versus frequency mode, then selects
the better option.

The change was tested on the Maili QRD device with pmh0101 by exercising
the pwm4 channel with a fixed 50% duty cycle and a period range of 40us
to 55us in 0.5us steps, and confirmed in the log that correct frequency
mode configuration was selected.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 354 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 335 insertions(+), 19 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 8cfc9a304471..dd97216166d8 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -22,6 +22,8 @@
 #define  LPG_SUBTYPE_PWM	0xb
 #define  LPG_SUBTYPE_HI_RES_PWM	0xc
 #define  LPG_SUBTYPE_LPG_LITE	0x11
+#define PWM_STATUS1_REG		0x08
+#define  PWM_FM_PRESENT		BIT(0)
 #define LPG_PATTERN_CONFIG_REG	0x40
 #define LPG_SIZE_CLK_REG	0x41
 #define  PWM_CLK_SELECT_MASK	GENMASK(1, 0)
@@ -43,6 +45,10 @@
 #define PWM_SEC_ACCESS_REG	0xd0
 #define PWM_DTEST_REG(x)	(0xe2 + (x) - 1)
 
+/* offset 0x50: PWM_FM_MODE_REG on LPG_SUBTYPE_PWM */
+#define PWM_FM_MODE_REG		0x50
+#define  PWM_FM_ENABLE		BIT(7)
+
 #define SDAM_REG_PBS_SEQ_EN		0x42
 #define SDAM_PBS_TRIG_SET		0xe5
 #define SDAM_PBS_TRIG_CLR		0xe6
@@ -111,6 +117,8 @@ struct lpg_data;
  * @ramp_hi_pause_ms: pause (in milliseconds) after iterating over pattern
  * @pattern_lo_idx: start index of associated pattern
  * @pattern_hi_idx: last index of associated pattern
+ * @freq_mode_capable: hardware supports Frequency Mode
+ * @enable_freq_mode: set the period using Frequency Mode
  */
 struct lpg_channel {
 	struct lpg *lpg;
@@ -147,6 +155,8 @@ struct lpg_channel {
 
 	unsigned int pattern_lo_idx;
 	unsigned int pattern_hi_idx;
+	bool freq_mode_capable;
+	bool enable_freq_mode;
 };
 
 /**
@@ -247,11 +257,13 @@ struct lpg {
  * @sdam_offset:	Channel offset in LPG SDAM
  * @base:		base address for PWM channel registers
  * @triled_mask:	bitmask for controlling this channel in TRILED
+ * @freq_mode_capable:	channel hardware supports Frequency Mode
  */
 struct lpg_channel_data {
 	unsigned int sdam_offset;
 	unsigned int base;
 	u8 triled_mask;
+	bool freq_mode_capable;
 };
 
 /**
@@ -447,6 +459,116 @@ static const unsigned int lpg_pre_divs[] = {1, 3, 5, 6};
 static const unsigned int lpg_pwm_resolution[] = {6, 9};
 static const unsigned int lpg_pwm_resolution_hi_res[] = {8, 9, 10, 11, 12, 13, 14, 15};
 
+/*
+ * Compare exact physical durations without rounding to whole nanoseconds.
+ * Return positive if the candidate is longer, negative if the best is longer,
+ * and zero if both durations are equal.
+ */
+static int lpg_pwm_compare_candidate_duration(u64 candidate_duration_numerator,
+					      unsigned int candidate_clk_rate,
+					      u64 best_duration_numerator,
+					      unsigned int best_clk_rate)
+{
+	u32 candidate_remainder;
+	u32 best_remainder;
+	u64 candidate_whole_ns;
+	u64 best_whole_ns;
+	u64 candidate_fraction;
+	u64 best_fraction;
+
+	candidate_whole_ns = div_u64_rem(candidate_duration_numerator,
+					 candidate_clk_rate,
+					 &candidate_remainder);
+	best_whole_ns = div_u64_rem(best_duration_numerator, best_clk_rate,
+				    &best_remainder);
+	candidate_fraction = (u64)candidate_remainder * best_clk_rate;
+	best_fraction = (u64)best_remainder * candidate_clk_rate;
+
+	if (candidate_whole_ns != best_whole_ns)
+		return candidate_whole_ns > best_whole_ns ? 1 : -1;
+
+	if (candidate_fraction != best_fraction)
+		return candidate_fraction > best_fraction ? 1 : -1;
+
+	return 0;
+}
+
+/*
+ * Period calculation for PWM working in Frequency mode:
+ *
+ *          (pwm_value + 1) * 2^(exponent + 1) * NSEC_PER_SEC
+ * period = --------------------------------------------------
+ *                            clock_rate
+ *
+ * The duty cycle is fixed at half of the period.
+ */
+#define PWM_FM_PERIOD_NUMERATOR(exponent, pwm_value) \
+	(((u64)((pwm_value) + 1) << ((exponent) + 1)) * NSEC_PER_SEC)
+
+static int lpg_calc_freq_in_freq_mode(struct lpg_channel *chan, u64 period_ns, u64 duty_ns)
+{
+	unsigned int best_clk_sel = 0;
+	unsigned int best_pwm_exp = 0;
+	unsigned int best_pwm_value = 0;
+	u64 best_period_numerator = 0;
+	u64 max_period_ns;
+
+	max_period_ns = div_u64(PWM_FM_PERIOD_NUMERATOR(LPG_MAX_M, U8_MAX),
+				lpg_clk_rates[1]);
+	period_ns = min(period_ns, max_period_ns);
+	duty_ns = min(duty_ns, max_period_ns / 2);
+
+	for (unsigned int clk_sel = 1;
+	     clk_sel < ARRAY_SIZE(lpg_clk_rates); clk_sel++) {
+		for (unsigned int pwm_exp = 0; pwm_exp <= LPG_MAX_M; pwm_exp++) {
+			u64 duty_counter_length;
+			u64 counter_length;
+			u64 period_numerator;
+
+			counter_length = div64_u64(period_ns * lpg_clk_rates[clk_sel],
+						   (u64)NSEC_PER_SEC << (pwm_exp + 1));
+			duty_counter_length = div64_u64(duty_ns * lpg_clk_rates[clk_sel],
+							(u64)NSEC_PER_SEC << pwm_exp);
+			/* The counter must satisfy both period and fixed 50% duty bounds. */
+			counter_length = min(counter_length, duty_counter_length);
+			counter_length = min(counter_length, (u64)U8_MAX + 1);
+			if (!counter_length)
+				continue;
+
+			period_numerator =
+				PWM_FM_PERIOD_NUMERATOR(pwm_exp, counter_length - 1);
+			/*
+			 * All candidates are within the requested bounds, so the
+			 * longest period has the smallest timing error.
+			 */
+			if (!best_clk_sel ||
+			    lpg_pwm_compare_candidate_duration(period_numerator,
+							       lpg_clk_rates[clk_sel],
+							       best_period_numerator,
+							       lpg_clk_rates[best_clk_sel]) > 0) {
+				best_clk_sel = clk_sel;
+				best_pwm_exp = pwm_exp;
+				best_pwm_value = counter_length - 1;
+				best_period_numerator = period_numerator;
+			}
+		}
+	}
+
+	if (!best_clk_sel)
+		return -EINVAL;
+
+	chan->clk_sel = best_clk_sel;
+	chan->pre_div_exp = best_pwm_exp;
+	chan->pwm_value = best_pwm_value;
+	/* Frequency mode does not use PRE-DIV and PWM resolution settings. */
+	chan->pre_div_sel = 0;
+	chan->pwm_resolution_sel = 0;
+	chan->period = DIV_ROUND_UP_ULL(best_period_numerator,
+					lpg_clk_rates[best_clk_sel]);
+
+	return 0;
+}
+
 static int lpg_calc_freq(struct lpg_channel *chan, uint64_t period)
 {
 	unsigned int i, pwm_resolution_count, best_pwm_resolution_sel = 0;
@@ -574,6 +696,112 @@ static void lpg_calc_duty(struct lpg_channel *chan, uint64_t duty)
 	chan->pwm_value = min(val, max);
 }
 
+static u64 lpg_pwm_duration_numerator(const struct lpg_channel *chan, bool duty_cycle)
+{
+	unsigned int resolution;
+	unsigned int pwm_value;
+
+	if (chan->enable_freq_mode) {
+		u64 period_numerator;
+
+		period_numerator = PWM_FM_PERIOD_NUMERATOR(chan->pre_div_exp, chan->pwm_value);
+		return duty_cycle ? period_numerator / 2 : period_numerator;
+	}
+
+	if (chan->subtype == LPG_SUBTYPE_HI_RES_PWM)
+		resolution = lpg_pwm_resolution_hi_res[chan->pwm_resolution_sel];
+	else
+		resolution = lpg_pwm_resolution[chan->pwm_resolution_sel];
+
+	pwm_value = duty_cycle ? chan->pwm_value : BIT(resolution) - 1;
+	return (u64)NSEC_PER_SEC * pwm_value * lpg_pre_divs[chan->pre_div_sel] *
+		BIT(chan->pre_div_exp);
+}
+
+static bool lpg_pwm_config_has_smaller_timing_error(const struct lpg_channel *candidate,
+						    const struct lpg_channel *best)
+{
+	const unsigned int *clk_rates;
+	unsigned int candidate_clk_rate;
+	unsigned int best_clk_rate;
+	u64 candidate_duration_numerator;
+	u64 best_duration_numerator;
+	int period_comparison;
+	int duty_comparison;
+
+	clk_rates = candidate->subtype == LPG_SUBTYPE_HI_RES_PWM ?
+		lpg_clk_rates_hi_res : lpg_clk_rates;
+	candidate_clk_rate = clk_rates[candidate->clk_sel];
+	best_clk_rate = clk_rates[best->clk_sel];
+
+	/*
+	 * Both configurations are within the requested bounds, so the longer
+	 * period has the smaller error. Use duty only to break a period tie.
+	 */
+	candidate_duration_numerator =
+		lpg_pwm_duration_numerator(candidate, false);
+	best_duration_numerator =
+		lpg_pwm_duration_numerator(best, false);
+	period_comparison =
+		lpg_pwm_compare_candidate_duration(candidate_duration_numerator,
+						   candidate_clk_rate,
+						   best_duration_numerator,
+						   best_clk_rate);
+	if (period_comparison)
+		return period_comparison > 0;
+
+	candidate_duration_numerator =
+		lpg_pwm_duration_numerator(candidate, true);
+	best_duration_numerator =
+		lpg_pwm_duration_numerator(best, true);
+
+	duty_comparison =
+		lpg_pwm_compare_candidate_duration(candidate_duration_numerator,
+						   candidate_clk_rate,
+						   best_duration_numerator,
+						   best_clk_rate);
+
+	return duty_comparison > 0;
+}
+
+static int lpg_calc_pwm_state(struct lpg_channel *chan,
+			      const struct pwm_state *state)
+{
+	struct lpg_channel standard = *chan;
+	struct lpg_channel frequency = *chan;
+	u64 half_period_ns = state->period / 2;
+	int ret;
+
+	standard.enable_freq_mode = false;
+	ret = lpg_calc_freq(&standard, state->period);
+	if (!ret)
+		lpg_calc_duty(&standard, state->duty_cycle);
+
+	if (chan->freq_mode_capable &&
+	    (state->duty_cycle == half_period_ns ||
+	     state->duty_cycle == half_period_ns + (state->period & 1)) &&
+	    !lpg_calc_freq_in_freq_mode(&frequency, state->period,
+					 state->duty_cycle)) {
+		frequency.enable_freq_mode = true;
+		if (ret) {
+			*chan = frequency;
+			return 0;
+		}
+
+		if (lpg_pwm_config_has_smaller_timing_error(&standard, &frequency))
+			*chan = standard;
+		else
+			*chan = frequency;
+
+		return 0;
+	}
+
+	if (!ret)
+		*chan = standard;
+
+	return ret;
+}
+
 static void lpg_apply_freq(struct lpg_channel *chan)
 {
 	unsigned long val;
@@ -814,11 +1042,46 @@ static void lpg_apply_dtest(struct lpg_channel *chan)
 		     chan->dtest_value);
 }
 
-static void lpg_apply(struct lpg_channel *chan)
+static int lpg_apply_freq_mode(struct lpg_channel *chan)
 {
+	struct lpg *lpg = chan->lpg;
+
+	if (!chan->freq_mode_capable || !chan->enabled)
+		return 0;
+
+	return regmap_update_bits(lpg->map, chan->base + PWM_FM_MODE_REG,
+				  PWM_FM_ENABLE,
+				  chan->enable_freq_mode ? PWM_FM_ENABLE : 0);
+}
+
+static int __lpg_apply(struct lpg_channel *chan, bool check_freq_mode)
+{
+	bool enable_freq_mode = chan->enable_freq_mode && chan->enabled;
+	unsigned int val;
+	int ret;
+
 	lpg_disable_glitch(chan);
+
+	if (check_freq_mode && chan->freq_mode_capable) {
+		ret = regmap_read(chan->lpg->map,
+				  chan->base + PWM_FM_MODE_REG, &val);
+		if (ret)
+			goto out_glitch;
+
+		if (!!(val & PWM_FM_ENABLE) != enable_freq_mode) {
+			ret = regmap_update_bits(chan->lpg->map,
+						 chan->base + PWM_ENABLE_CONTROL_REG,
+						 LPG_ENABLE_CONTROL_OUTPUT, 0);
+			if (ret)
+				goto out_glitch;
+		}
+	}
+
 	lpg_apply_freq(chan);
 	lpg_apply_pwm_value(chan);
+	ret = lpg_apply_freq_mode(chan);
+	if (ret && check_freq_mode)
+		goto out_glitch;
 	lpg_apply_control(chan);
 	lpg_apply_sync(chan);
 	if (chan->lpg->lpg_chan_sdam)
@@ -826,6 +1089,17 @@ static void lpg_apply(struct lpg_channel *chan)
 	else
 		lpg_apply_lut_control(chan);
 	lpg_enable_glitch(chan);
+
+	return 0;
+
+out_glitch:
+	lpg_enable_glitch(chan);
+	return ret;
+}
+
+static void lpg_apply(struct lpg_channel *chan)
+{
+	__lpg_apply(chan, false);
 }
 
 static void lpg_brightness_set(struct lpg_led *led, struct led_classdev *cdev,
@@ -1475,28 +1749,39 @@ static int lpg_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 {
 	struct lpg *lpg = lpg_pwm_from_chip(chip);
 	struct lpg_channel *chan = &lpg->channels[pwm->hwpwm];
+	struct lpg_channel config;
 	int ret = 0;
 
 	if (state->polarity != PWM_POLARITY_NORMAL)
 		return -EINVAL;
 
-	mutex_lock(&lpg->lock);
+	guard(mutex)(&lpg->lock);
 
+	config = *chan;
+	config.enable_freq_mode = false;
 	if (state->enabled) {
-		ret = lpg_calc_freq(chan, state->period);
-		if (ret < 0)
-			goto out_unlock;
-
-		lpg_calc_duty(chan, state->duty_cycle);
+		ret = lpg_calc_pwm_state(&config, state);
+		if (ret)
+			return ret;
 	}
-	chan->enabled = state->enabled;
 
-	lpg_apply(chan);
+	config.enabled = state->enabled;
+	ret = __lpg_apply(&config, true);
+	if (ret) {
+		/*
+		 * A failed apply may have disabled the output and already
+		 * written the new timing registers. Program the still-cached
+		 * configuration back, best effort, so the hardware keeps
+		 * matching what the PWM core believes is applied.
+		 */
+		if (chan->period)
+			__lpg_apply(chan, false);
+		return ret;
+	}
 
-out_unlock:
-	mutex_unlock(&lpg->lock);
+	*chan = config;
 
-	return ret;
+	return 0;
 }
 
 static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
@@ -1504,8 +1789,10 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 {
 	struct lpg *lpg = lpg_pwm_from_chip(chip);
 	struct lpg_channel *chan = &lpg->channels[pwm->hwpwm];
+	bool freq_mode_enabled = false;
 	unsigned int resolution;
 	unsigned int pre_div;
+	unsigned int clk_idx;
 	unsigned int refclk;
 	unsigned int val;
 	unsigned int m;
@@ -1519,7 +1806,7 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 		return ret;
 
 	if (chan->subtype == LPG_SUBTYPE_HI_RES_PWM) {
-		unsigned int clk_idx = FIELD_GET(PWM_CLK_SELECT_HI_RES_MASK, val);
+		clk_idx = FIELD_GET(PWM_CLK_SELECT_HI_RES_MASK, val);
 
 		if (clk_idx >= ARRAY_SIZE(lpg_clk_rates_hi_res))
 			return -EINVAL;
@@ -1527,7 +1814,8 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 		refclk = lpg_clk_rates_hi_res[clk_idx];
 		resolution = lpg_pwm_resolution_hi_res[FIELD_GET(PWM_SIZE_HI_RES_MASK, val)];
 	} else {
-		refclk = lpg_clk_rates[FIELD_GET(PWM_CLK_SELECT_MASK, val)];
+		clk_idx = FIELD_GET(PWM_CLK_SELECT_MASK, val);
+		refclk = lpg_clk_rates[clk_idx];
 		resolution = lpg_pwm_resolution[FIELD_GET(PWM_SIZE_SELECT_MASK, val)];
 	}
 
@@ -1543,9 +1831,28 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 		if (ret)
 			return ret;
 
-		state->period = DIV_ROUND_UP_ULL((u64)NSEC_PER_SEC * ((1 << resolution) - 1) *
-						 pre_div * (1 << m), refclk);
-		state->duty_cycle = DIV_ROUND_UP_ULL((u64)NSEC_PER_SEC * pwm_value * pre_div * (1 << m), refclk);
+		if (chan->freq_mode_capable) {
+			ret = regmap_read(lpg->map, chan->base + PWM_FM_MODE_REG, &val);
+			if (ret)
+				return ret;
+
+			freq_mode_enabled = !!(val & PWM_FM_ENABLE);
+		}
+
+		if (freq_mode_enabled) {
+			u64 period_numerator;
+
+			pwm_value &= 0xff;
+			period_numerator = PWM_FM_PERIOD_NUMERATOR(m, pwm_value);
+			state->period = DIV_ROUND_UP_ULL(period_numerator, refclk);
+			state->duty_cycle = DIV_ROUND_UP_ULL(period_numerator / 2,
+							     refclk);
+		} else {
+			state->period = DIV_ROUND_UP_ULL((u64)NSEC_PER_SEC *
+					(BIT(resolution) - 1) * pre_div * BIT(m), refclk);
+			state->duty_cycle = DIV_ROUND_UP_ULL((u64)NSEC_PER_SEC *
+					pwm_value * pre_div * BIT(m), refclk);
+		}
 	} else {
 		state->period = 0;
 		state->duty_cycle = 0;
@@ -1733,7 +2040,8 @@ static int lpg_init_channels(struct lpg *lpg)
 {
 	const struct lpg_data *data = lpg->data;
 	struct lpg_channel *chan;
-	int i;
+	unsigned int status;
+	int ret, i;
 
 	for (i = 0; i < data->num_channels; i++) {
 		chan = &lpg->channels[i];
@@ -1745,6 +2053,14 @@ static int lpg_init_channels(struct lpg *lpg)
 		chan->sdam_offset = data->channels[i].sdam_offset;
 
 		regmap_read(lpg->map, chan->base + LPG_SUBTYPE_REG, &chan->subtype);
+
+		if (chan->subtype == LPG_SUBTYPE_PWM && data->channels[i].freq_mode_capable) {
+			ret = regmap_read(lpg->map, chan->base + PWM_STATUS1_REG, &status);
+			if (ret)
+				return ret;
+
+			chan->freq_mode_capable = !!(status & PWM_FM_PRESENT);
+		}
 	}
 
 	return 0;
@@ -2071,7 +2387,7 @@ static const struct lpg_data pm8350c_pwm_data = {
 		{ .base = 0xe800, .triled_mask = BIT(7), .sdam_offset = 0x48 },
 		{ .base = 0xe900, .triled_mask = BIT(6), .sdam_offset = 0x56 },
 		{ .base = 0xea00, .triled_mask = BIT(5), .sdam_offset = 0x64 },
-		{ .base = 0xeb00 },
+		{ .base = 0xeb00, .freq_mode_capable = true },
 	},
 };
 

-- 
2.43.0

