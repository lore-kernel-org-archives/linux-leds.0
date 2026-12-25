Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185336;
	b=UmkKefXiUHSJ+7qskM29y6cGfjy+eHeUFSFUYd38wehy2ogxlUB6iZnOxwWRQL8qtehs
	 VMYQZFptgJ/NhO5mOmBD0Yfg4gMp1WT/bmOz4MW0xs4Th6bqI7cpfzjFfVYeGfd8WZOde
	 GVW7fX6BkWwx8tXrGao2bzKs2qEJIPpcfvL8oIAhi3FzAhCfWeqizRkdJIpKXb79fPSvq
	 e1Vphbd+1i9PnwHX1sBAj6cpkIniTERByHcPS72sxsDcwIG05Eei35ok22LTDjp0I6cax
	 beEowTrMwGTSBDqb1s5YWZU6i97LrO4PwLC9cc4Bdsn95PrMEzfsyVrm7Hx5JM6vruw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jmFlWH7GuWhq/jr1LCOVRVV+VB2oOFACNO+pgA7Fdhs=;
	b=JV6uXvL8QoF0LawKCk94FkjDxDlfxwF0uU/wLHYIVT9qoQX+0NTeTqjaCuovFOJMW370
	 zhu/9lbIOtFE//iZHc8PuYUkY0yg0dIOvrwjN3peRkkQSBagxAMKUg5/AO/C+Msi3tb9b
	 lBcI/5AREIlLPaJZZOr+GA/54W+L9/mvmOFckoHuaVMCqvoTNiIZvvO8LgdpVCy9kqt1i
	 +HxG3elOxoPpfca3stSzq0Om7gHEBC8jdQR2cIRcAHk3pSKpFY3fJJrl7eOxASB7CEt2l
	 zVZtyj6pkHjY1sDMdyhvn+8ydsJviSZ/V5l5VJImsk+iVhfvMVIpuhCkv+1H/gzUsQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvzG9nLT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RZFCVr14;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105AA606A321
	for <linux-leds@vger.kernel.org>; Fri, 25 Dec 2026 07:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 105AA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvzG9nLT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RZFCVr14
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP6IVu61284263
	for <linux-leds@vger.kernel.org>; Fri, 25 Dec 2026 07:55:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jmFlWH7GuWhq/jr1LCOVRV
	V+VB2oOFACNO+pgA7Fdhs=; b=HvzG9nLTDcDz2BHZLi9pqCVCVckNbPfowpJrIr
	oNTML77nHMQmRZ/LUVTdmsH3FCwcKCGbF7uPnDBhDSXQiHUziSOY8F2F8uxkqgoC
	PjKvuLL8DnvnHeCrPJ4sz2DWjm6zWy6Qh02ZuSP7io89o4INm2230UTZGVd5IMaq
	PwT0oA4Nxv7QT5/GHL+x1xkCW2tF+u+wMS0YbdUuJ407CCxvAaomdF4S7/uxaFG6
	431L3TiUjjWa7YB9t+/AdjaehcFSOJHQYtnBDu1Is6dJ/ysE9BLL/Q3NmdvwaUBI
	AYehcEfwkkf/z6ph0ytwssmZ+4/FYrGO6BwJZv352fqBNgSA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v06ge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 25 Dec 2026 07:55:33 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a66so3345755c88.1
        for <linux-leds@vger.kernel.org>; Thu, 24 Dec 2026 23:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185333; x=1798790133; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jmFlWH7GuWhq/jr1LCOVRVV+VB2oOFACNO+pgA7Fdhs=;
        b=RZFCVr14Yz+QCe5hMehIZ9LTBLx3qrpL3Ln5yqr6PYJwcKZ5nWj0BeXvVLcZ9aRjPC
         seeY4V3nIC3WWlGYeeRTd2+giv6HFH7PvZjghSFTMA7P1yrahpCp3evWd4qiH03bxVLM
         ti5wH0ri8JVrKxFfajFSvZVlHK8dBPE4cGkHmTbxaQI9wUVEzIQ7zdSl9AjVuSmENJNm
         tBrU5fRNFmDqxN3Os9owO0ZIKWiixdI2h5YSguaGSnbGLwWsye02hj7kgqwiEh9E2SAA
         bEhvWaiB2TpUpP/7tQYjJHSxe4mliuN7DoeMgStXm4sqsTq3kFglG9PgU8TydJ226U2M
         lEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185333; x=1798790133;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jmFlWH7GuWhq/jr1LCOVRVV+VB2oOFACNO+pgA7Fdhs=;
        b=2sgrj48JiC6ZXcI8c7zB62zWaYFFX7EWMDyV2cV5k1KIdJdGdOwwA0XpTKV31/pYFl
         G0YDJSK2Gyiiz8+AxnevqkMpdZ8HhJOr4N+yjTf5xgtGrSIx3v2FX48pYff8X0M+V22h
         oRo8FiR+Fjt77WCrTAoAqAoMm7bB/xA7qEKyPCFB9jRwHmoqDaGfnMytsNW4F61A2Cg0
         MRu3sSOxrASK0cMxBe6PqRQ89morDLVEMutUkpk2aj1LKLXgNb93+HGrlZplLpevQQKK
         XMcOE+iE/QDPdXdMjbYqaq2F+Y2Ad7JyMh4Bl2QFkHvUCUlrs1cXd8vpg+0nJXFYOiP1
         7Jwg==
X-Forwarded-Encrypted: i=1; AL+hErEeN54YIMgPbkGLp8GZv9NJC8pIC6ThVHTR228JqZKFGJyeiRRDh0NzsDn+vQXXviJO5Ek3Q5eHR8nG@vger.kernel.org
X-Gm-Message-State: AB4q+uECP48UXEeCpK9mwVv1oakeZmdyr7egrxcrCk43ibAGn3lkdZwL
	+5yoJVTz8rO2qWjOKmdbQ5eWsMort9C8xSpFSSPUxAIsec2rYvFyRWN89vP9Vgbfe05Lts8388S
	dfnEleyi3H1AXymlf+BLAjXQxSgvZ0vOL6l0kPAkajVf/cKqhSSGl0fM0fyqMdKMM
X-Gm-Gg: AZFdTZfKUTtzDc9HT815WXBuyolwSxmGrteC0VlfZ45TvThNfL4tw2WBar7NhRuCAJ0
	l/Q+6NbpP97gWPc3rJPEy3fR/1uIbE5ss6Z3dGljPr7AiTCeJtgeJDaTJA2UHi9xKw5YA2ODJXT
	gHhadBHgcQl2YQMLJ9DCpe+wH1ZZCLSmtMVKVLyunDxlkHjCdk4VxRLLz7AWIahebTsGM5EWpIT
	TKhuXEeGyUaVcSIsFeqzcFVgWR/4MxQVwf34h0NBNnlR/4oDetZ8qHkzwbhor0fxCx/65ndhii9
	BOqdZwc7qrlAXyOTO27P3CAryU5JQQU+IvQ6caDRSmeUNda3BMcE1I8uNQ32Rr2tIKqSKQr8Z6a
	YDLxgczJCGKMe2+v/bYS3eS0kqXinOPlDwH4/WvMjh85w2NSxNwc9wR+QkDk5tpIgxy/Z1m6OQy
	KBoD1UFz8H6L9ILA6/agC0EQDbaf+Q94r+6ZUe
X-Received: by 2002:a05:7023:c9c8:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c9b94db263mr10491134c88.27.1798185332675;
        Thu, 24 Dec 2026 23:55:32 -0800 (PST)
X-Received: by 2002:a05:7023:c9c8:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c9b94db263mr10491108c88.27.1798185332030;
        Thu, 24 Dec 2026 23:55:32 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:31 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Subject: [PATCH v6 0/4] leds: leds-qcom-lpg: Add several fixes
Date: Thu, 24 Dec 2026 23:55:25 -0800
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAG4hLmsC/6XOy07DMBAF0F+pvGaq8SOuw4r/QCwce0yN8mqcB
 FCVf8cpSHRBFhEby1e6umeuLNEQKbHHw5UNNMcUuzYH/XBg7mzbV4Loc2YCheYcJdTk4eK6Zv0
 kaKZ6jH1NEOIHJbCth/69gdBAmvq+G0aQFlUwhdNYlSyv9gPdunn0+eU7p6l6IzeuzNo4xzR2w
 +ftpJmvvR+dn3brMweEkzVaCIXayPDUpXS8TLbOI80xP2w9YhZ3jBD7GZEZQcYUQWOoqNpg5D8
 ZmZlQck7eK7SSbzDqlxEc9zMqM+iEdrr0AbHcYIp7xuxnisyQI0UlYuFP+g9mWZYvcNNjsKMCA
 AA=
X-Change-ID: 20261103-led-qcom-leds-multiple-fixes-and-pwm-fm-support-3a04f85c60b9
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=9570;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=AxTQQZfWEY3gRMQCfrS/BB7cZ1ovm+XWfSEzd0UVMWU=;
 b=ct8YJ3oPwTlh4DinlwLHqw4pXDQ7LGYMGZc0Feh9QVOhOogOP9ATkU3kZet2WpgX2yEbj+YeA
 7pLsuVmFfruCbo28xWfxLqNpV+0I29WgikvW0j50ooW0VRTIZ9k0wcM
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX5v41OkgqoI8c
 cRWq3/S9cPy49SNdjmVdmzDTS0nkf5RiTzMEXTs3amMZmWTXqVW1rx2m1dPKZXd1d5c16QcaDz/
 1ikIQKKRBPXj3yi6foc+XM3kao8Ct1o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX/XKdU9igzijZ
 xO/z0WSeEusn8bSPxiC0m0gsskriWCFHddCcVfPMwuP/6/I5tSyzewtPAG3M9VV+qfdQOSsJLS5
 NoaRaVrgXKq87npaYZOdYm/LFDa8OYIrffJvVl/gSPowUwowQE7Okdz/P3x3X2Wf8vssCAleBS3
 iYsoddo4y1CncmRTMNE8TbcAux0fq3xjb4lQZ34FYwC1HJyIdFbFke/vIRNQYHkHAFvgbmFTgCf
 JSrY//TU2tQwwd2vrnwWK3es96OkKJ5+VoFnAHedHnd5K0eeN/YM1ZaXPeamSjelkwRpIv55Ol4
 scQHhjjkOXu+vlEfUSXmFaFpnO3InubkP8RUEZieaAU1tkWw+x1liPG/5/XZMRmZljMZ0/Cg3Ie
 P9bxWZFeFdwz6wI0iK2n4+VQZw/nxOHKBTAvtsQ8yuIJO97tm26VYuw13xvGHUku8ydNm8ZifMQ
 5/eT7g3muHqeGszZObA==
X-Proofpoint-ORIG-GUID: 1LqGuK5n9qpFkZyJX4mKnLlX4lomgD4s
X-Authority-Analysis: v=2.4 cv=Ho3jiETS c=1 sm=1 tr=0 ts=6b2e2175 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=bC-a23v3AAAA:8
 a=huOkLvfH1pjLOSUEzBUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 1LqGuK5n9qpFkZyJX4mKnLlX4lomgD4s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250031

This series of changes combines and rebased these 2 series as they were
changing the same driver file. It is easier to send them together to handle
the dependency (the PWM frequency mode support from the second series has
been dropped in v5, see the changelog below):

https://lore.kernel.org/linux-leds/20260716-lpg-rgb-color-balance-fix-v6-1-b49d51528f61@oss.qualcomm.com/
https://lore.kernel.org/linux-leds/20260827-lpg-pwm-fm-support-v3-1-88ae5208c57b@oss.qualcomm.com/

Also, a new change is added to close the discussion in here:
https://lore.kernel.org/linux-leds/20260827133753.GM770273@google.com/

Following are the Changes in this series after the combination:

- Added changes to scale the pattern when the brightness and
  multi_intensity is updated while the pattern is active.
- Added a new change for explicit LUT ownership tracking to fix single-entry
  LUT leaks during pattern cleanup.
- Skipped LUT allocation for zero-intensity multicolor channels to fix
  comments from Konrad.

The change series was tested on Maili QRD device with pmh0101 (RGB LED in SDAM
mode), checking the LED output by eye and the LPG/SDAM registers:
1. The RGB LED pattern is scaled per sub-LED: red only, white, and orange
   (255 128 0) patterns showed the expected colors, and equal-brightness
   sub-LEDs shared one LUT range while zero-brightness ones had none.
2. A hw_pattern written at brightness 0 started at full brightness while the
   reported brightness stayed 0 (blue only, and red plus blue).
3. Updating brightness or multi_intensity restarted a finished one-shot
   pattern with the new color or brightness.
4. A rejected hw_pattern write stopped a running pattern, and left a LED
   lit at a constant brightness (no pattern) untouched.
5. Writing brightness right before hw_pattern 30 times never stopped the
   new pattern.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
Changes in v6:
- Split the pattern-clear fix out of the color balancing patch into its own
  patch, and apply it to single-color LEDs as well. A LED without a pattern
  is no longer stopped by a clear.
- Share one LUT range between multicolor sub-LEDs that have the same
  brightness, so that white patterns don't need extra LUT space.
- Flush the queued set_brightness work before installing a multicolor
  pattern, so that it can't stop the new pattern.
- Don't change the LED core's brightness when a multicolor hw_pattern is
  written at brightness 0; the pattern still starts at full brightness.
- Drop restoring the sub-LED brightness when the LUT space check fails in
  lpg_pattern_mc_set(); it is recalculated before every use.
- Document that a brightness or multi_intensity update restarts the pattern.
- Link to v5: https://patch.msgid.link/20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com

Changes in v5:
- Dropped the PWM frequency mode (FM) patch from this series so that the fixes
  can be merged first. Selecting FM by comparing its timing accuracy against
  the standard PWM mode, on the same channel, has these negative effects:
  1. The period is no longer a monotonic function of the requested duty
     cycle. Lowering the duty cycle below half of the FM period at a fixed
     period (the usual dimming pattern) falls back to the standard mode's
     shorter period, which makes CONFIG_PWM_DEBUG report ".apply didn't pick
     the best available period".
  2. The output duty ratio is not monotonic either. E.g. at a 50000ns period,
     a 60% request gives 50% (FM) while a 48% request gives about 61%
     (standard mode with a shorter period).
  3. Any request with a duty cycle at or above half of the FM period, up to
     100%, can be rounded to 50% when FM offers a longer period than the
     standard mode, so a "fully on" request may produce only 50%.
  4. Switching between FM and the standard mode disables the output, which
     glitches the signal.
  5. A channel left enabled by the bootloader has no cached configuration,
     so a failed first apply can't be rolled back.

  FM support will be reworked and sent separately, probably selecting FM per
  channel from the devicetree and dedicate its uage for fixed 50% duty cycle
  and frequency-controlled consumers.

- Fixed review comments from Sashiko:
  1. Free the LUT ranges and clear the cached pattern even if stopping the
     pattern fails, in lpg_pattern_mc_update() and lpg_pattern_clear().
  2. Recalculate the sub-LED brightness in lpg_pattern_mc_set() before
     checking the LUT space, so that it doesn't use stale values from the
     deferred set_brightness work.
  3. Start a multicolor hw_pattern at full brightness when the global
     brightness is 0, as lpg_pattern_single_set() does, and document it.
  4. Use the maximum brightness, not LED_FULL, as the full brightness for a
     multicolor hw_pattern written at global brightness 0, so that the
     pattern isn't scaled to about half amplitude when max_brightness is 511.
  5. Set the global brightness to its maximum value when a multicolor
     hw_pattern is written at brightness 0, so that a multi_intensity update
     keeps the pattern running, and let an explicit brightness of 0 turn the
     LED off, as for single-color LEDs.
  6. Restore the sub-LED brightness in lpg_pattern_mc_set() if the LUT space
     check fails, as lpg_brightness_mc_set() does, and use a scratch buffer
     allocated at probe time for it, instead of allocating one in
     lpg_brightness_mc_set(), so that a brightness update can't fail with
     -ENOMEM.
  7. Stop the channels in lpg_pattern_clear() only for multicolor LEDs;
     single-color LEDs keep their previous clear behavior.
- Collected the Reviewed-by tags from Konrad on the LUT leak and
  lpg_pwm_get_state() mutex patches.
- Link to v4: https://patch.msgid.link/20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com

Changes in v4:
- Fixed review comments from Lee
  1. Updated the LUT leakage fix by simply checking ``len > 2``when detecting
     palindrome.
  2. Updated to use BIT() instead of raw shifts in lpg_pwm_get_state().
  3. Updated to check ``ret`` with non-zero value instead of negative value.
  4. To avoid forward declarations, relocated ``lpg_pattern_mc_preflight()``,
     ``lpg_pattern_stop()``, and ``lpg_pattern_mc_update()``. Also added
     ``lockdep_assert_held()`` to all 3 functions to ensure ``lpg->lock`` is
     held before they are called.
- Fixed Sashiko offline review comments:
  1. Updated usage of ``lpg_pattern_mc_preflight()`` and check if enough
     LUT space is available before replacing the cached multicolor pattern
     or recomputing the sub-LED brightness.
  2. In frequency mode, if applying a new configuration fails, program the
     previously cached configuration back when the period is not zero.

- Link to v3: https://patch.msgid.link/20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-0-f911edd40a31@oss.qualcomm.com

Changes in v3:
- Fixed the review comments from Sashiko
  1. Avoid ping-pong compression for two-step patterns to prevent programming
     an unsafe single-entry LUT range.

- Link to v2: https://patch.msgid.link/20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v2-0-2e885f60fbeb@oss.qualcomm.com

Changes in v2:
- Fixed the review comments from Sashiko
  1. Replace the ``pattern_lo_idx == chan->pattern_hi_idx`` checks with the
     ``has_lut`` flag, which is also used when releasing LUT allocations.
     This correctly distinguishes a valid single-entry LUT from a channel
     without a LUT.

  2. In ``lpg_pattern_mc_update()``, scale multicolor patterns using each
     sub-LED’s calculated ``brightness`` rather than its ``intensity``.
     Document the resulting multicolor pattern-scaling behavior following
     feedback from an OpenAI-assisted review.

  3. Add a LUT allocation preflight in ``lpg_pattern_mc_update()`` to ensure
     the complete replacement pattern fits in the LUT before stopping and
     releasing the existing pattern.

  4. Stop recalculating sub-LED brightness using LED_FULL in ``lpg_pattern_mc_set()``.
     Scale the pattern using the existing calculated sub-LED brightness instead.

  5. Update patch 3/4 commit message to clarify that the lock in lpg_pwm_get_state()
     serializes register reads against register writes performed by the LED
     callbacks.

  6. In ``lpg_apply_freq_mode()``, preserve the PWM_FM_ENABLE bit when
     disabling a channel so that a subsequent get_state() call can still
     report the correct period and duty cycle.

- Link to v1: https://patch.msgid.link/20261117-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v1-0-7a862240683f@oss.qualcomm.com

---
Fenglin Wu (4):
      leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
      leds: rgb: leds-qcom-lpg: Add mutex lock in lpg_pwm_get_state()
      leds: rgb: leds-qcom-lpg: Stop the channels when clearing a pattern
      leds: rgb: leds-qcom-lpg: Fix LED color balancing in HW pattern mode

 Documentation/leds/leds-qcom-lpg.rst |  11 +
 drivers/leds/rgb/leds-qcom-lpg.c     | 495 ++++++++++++++++++++++++++++++-----
 2 files changed, 440 insertions(+), 66 deletions(-)
---
base-commit: 811324a0480318c72c662f66b2f895998ded4be7
change-id: 20261103-led-qcom-leds-multiple-fixes-and-pwm-fm-support-3a04f85c60b9

Best regards,
--  
Fenglin Wu <fenglin.wu@oss.qualcomm.com>

