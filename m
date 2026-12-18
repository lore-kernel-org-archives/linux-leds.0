Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590095;
	b=o+nbvzSgz8rfAG1NePrvtkrhqGf5MXw13t5a+WN2B70wjAG6AxVkMMCP3KotUXE3D9IV
	 sLgxqMCm6NR6OxUUyuyfD+UWUvZMKp59F8XRlQEgpJvGXD3nn5hlZFQOaAFIEbsJbwfCa
	 G3QyLVROgViJSxItgaSNXfu5FOu+Qoo31YKr4oIyZNdERmxx2oYClkNlesF5gcEVwFQuL
	 16sG1yncpq/2zfvML5edarei7umKkSz8HGx0BkNxTlyyX31xn3lr7vTK3Erh9wpEVKlvZ
	 9LjiIol8S0ahklUjm850dYFj78R1g7/qErhomAmAeSe9DsWgUbSVPyNaRrZ6zs5izKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590095;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
	b=ECiUtgGFINrtt719ya1d9Q8hIDOUOIfU2X8bPXKyNxGRuBOQLf2lvd72p7G1ZoLOucs0
	 x+T96F9K3RwUxMh8jrd8T2NAd37BZ80TvOhTGDgZd5fa6WHH1ljHSZV/9gt7IhxZ/Girq
	 XhQIMwllGUQ8C/PmL58ehSMcW2rgq5eKe0sbx9o8xS0/btnpaL4Q5LSM5eufcuzA+sot+
	 g41OwDC9yWkAHd9QgeZQ595GgzzT1AH9rk+gaH3X5r6eYGIow+foxnPlzE1TBBIkWrNV9
	 pHEkABS/e3futGFI2YcX7wNJrzLYm6QfQHrpuLnoasEQtwVj/o/QnUqBHdKvcSrh4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QjkGWwn+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZqahhXN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B7F6606A68F
	for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 10:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B7F6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QjkGWwn+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZZqahhXN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDFP480482
	for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 10:34:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=; b=QjkGWwn+Lo4d0Wa2
	pfpTz29kPVFgD0YB0P42VBx3LaPajj3TmYpwApSoEQ/JTJIx/orYxjmilmdkW6ez
	f+41beEW6XxMhysQhuVwtOmeLaCPCH9j1z/DML13x2YHrqGAIsnERV9CgWzFiSeN
	Mi6v18utqHoiJtZeUksenzz4Xh82a42UgbT0Sl6YAyILljBiZu5tVQqpzK0Gfwpc
	6pXlm/xe1rjitNwHeYMdXyHdvMV4pniuLdUmxGQ/jVJRZKyfOQtXgCI69VbcUUCV
	nQ4c48cX+vpe7vAkBI2jz8PC7fggv0PDjX8ms2wiLvbG8qy5EUCoFCOJgWk97jwO
	/Bmxog==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb82a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 10:34:53 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso580357eec.0
        for <linux-leds@vger.kernel.org>; Fri, 18 Dec 2026 02:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590093; x=1798194893; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=ZZqahhXNK6a3pC6bvtC0LlP0XUTMlrLLx+z37TRUmDhpTSkHqWnT4hbmV3gsy0PiOY
         fbw6Xgl2cym61pf69nUm2/0P8MUnRAFqEQQijwlrl5QE2ULuBI6torVeNhjh+wUrPtxD
         yTvg5jz+pzCjErupOQTrPwAnEMMaXoJTClk39VDoCJBeF9hF0ztCo5nvYveX4gXVhCae
         y3vet5FgvUh/Pa1snfKG47ChekBMdX47z5d2pcnxYX9+yf5lJJBx5npccWrUHbU7pi2n
         bYQXHBaVTSH3RRBSupvNrxthQjKK8UdAF6jQtjeK7I/ID01Os+1Sfae7Fk0yhYM1JotL
         IesA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590093; x=1798194893;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f6V1AgXkoW167/UdSV6dmbqPvhSTz6YKqpllkbNHvg=;
        b=u8hn8obZPzo9OnrboU6dzJjiJZQiitomMhYgIN9T1No7z0GMH1daLjUuozmj5MtdI0
         FMFsO91zUokcu/tFbeDup9LswjHghO3ITofSAATZlJ/EgRZdkk6TM/pQxPqyPx7azFz5
         6lZ0LKT2ZtLEDMgaeazrHXXt6A4lmbLj1dlxguZh8SSV2QpEBKegWu+hq4Jb1WuVCUah
         7a422Q/5SP+GfdryIhRahzQUMLdMH9OK5A95IW3gDV5NrCD/ETzPZAoc2TlF+Ewghv1V
         vfKn+cOsQUApBOIny2IT5/6ioGZWimLqX7ic1fHu6G7JmmW8CKvnr+bjkk5uvkDm1dVv
         WU9g==
X-Forwarded-Encrypted: i=1; AL+hErHaBvNIefJkwGiy8OzFN5N4fqZUc5CeVywdOTwPx46evG16k89HMU2XdmgFVSbK5tvACod3QSrNATA/@vger.kernel.org
X-Gm-Message-State: AB4q+uFnTzHS8YSwzCORbrJDx7er9JreeNr0rwFN+Wo9xsrSZaD6hLA+
	rEaLGpdUQnFCkBl/ZInt3ULud2M1fL8HJORcpVkJLzvnVwnYM6fP9T/F75zwJTI0pQsWpPaa+0j
	fq6S8CTccGFnILp5ZTvF1HHJrw+NFBFG58WYHi2KOhEsuOMPyblxv/lybodtM/vwy
X-Gm-Gg: AZFdTZdEOBIQx01orvEafd/oESi1IvG6GAstmyexlVsy/5LrcxZ6LhBpy8qWsPOZWYU
	VsDxs3fFSLQVKO0xIepXpRHj3aBUdmtS14+j6dtVd5LN5M5xMDQamneb8i6AHpbgnfVFZXmdpuB
	GEGmnv4xEwVw62rXg9A94jXimQsE5Y4ImPtDX6Qf5dmmq7OTUtSlFv9ELtpVvS8HmS36DbyrH4d
	X3AcUyCY8E1qn9y/9EdM+SrJigyNenQHlGOsZvg7jGEIFM1TONdTpFiHI8qwezFpUc60449KDCw
	dUaWPOXdJT22lZKK8Dmo05pDAfU4EHBKZJSzhMP2WqUNhRETsSdHzQ++Dk1qgScD7wM5wGt/V5S
	DkSjeMe0QggEgOx+cm9WAqt5egu5Qfu1V1qZR6ni18pwRHGF/yZGBYwqMYiAT/rN6Zk8DWPfEaP
	iEl1HqK9XasljkSfEftdFSyiVRZf0a8a2g69mh
X-Received: by 2002:a05:701b:450c:20b0:1b5:d170:6393 with SMTP id a92af1059eb24-1bc0948efbbmr4401447c88.6.1797590092686;
        Fri, 18 Dec 2026 02:34:52 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b5:d170:6393 with SMTP id a92af1059eb24-1bc0948efbbmr4401409c88.6.1797590092070;
        Fri, 18 Dec 2026 02:34:52 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bee8bfe156sm3687407c88.10.2026.12.18.02.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:34:51 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 02:34:47 -0800
Subject: [PATCH v5 2/3] leds: rgb: leds-qcom-lpg: Add mutex lock in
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
Message-Id: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-2-ece4e9005d76@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590088; l=873;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=O+nMddb/NhOCBBbKQFUZVuMXNSY6SJLOeOy4bnhXYZk=;
 b=MaogjsHGgyzDACGwsU1Isin7Qyt/U3vIgQ4CpJl/XWIlWzy1q1I21HsWLFkunQ7bA0MXutqLR
 RSct6FE8QYoCx1y9eT+cY2lEtDEz79u+J1ove0+xpZVNII7D0y2f1wt
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX5mb9r9PiCaBv
 9PdjHHt5UUOwRo+M0g1f8o2MxzSW5z7tcVN5A5Adr87nXs0kpwxPJ8TkTNlzr9770tlBN7IK64m
 OnuT/poWUHfcyfmB5s08ssxGfnmOvDtNpJrIlRuYY+Jsb4vWQs/xtHsQR/qW9wna8sxHIXlI8//
 3h75atxlz77yY2zk7tXBXDUY6EjoGqHTQB7zhkpZ0ebTqiK+Zt1apYyjXldwumNSNMTvMHbCNEm
 BHyTONBXoYMiY4poOQG5sM7UT/TlQxuVLHs0OQymTIZysCGjjqteIP9HBK2eMf6dFzdzA0Qe2UA
 TjV6rPlzNiazHsnAEeXSpX/VpqQMdZOXa5gnF/MfbZ4kdOepIdi2TZ4jU1Lbd7b8oimNNwJeYmd
 skbjrnR394Cu0qI+Fri2XdRJNiPp+GIme4xmz9yJ42A4B0l0z5wyDgVDJzG9BP7ZE2G1DIgqyHX
 cns9m4gKjVxnYNNLdFw==
X-Proofpoint-ORIG-GUID: AxE3oD8YdHjmSVyM2_ZwU6oiMlHbtENo
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250c4d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=_SGh9dyU8YcHfL2lJxYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX1PhMv9EduflU
 V1uLfl7hshjKouL/8hjoTroHp/5lFxVpJySTNWVLSNLb3blvt1VwfKrgquz7YNZJU0KugGhGuoD
 NAvFURqsfuTMSbkvMhAt6qaxcvgx00M=
X-Proofpoint-GUID: AxE3oD8YdHjmSVyM2_ZwU6oiMlHbtENo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

Guard mutex lock at the top of lpg_pwm_get_state(), to make the
register read atomic against the register write in LED callbacks.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 653391c6f893..9cfac8c1a120 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1273,6 +1273,8 @@ static int lpg_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	u16 pwm_value;
 	int ret;
 
+	guard(mutex)(&lpg->lock);
+
 	ret = regmap_read(lpg->map, chan->base + LPG_SIZE_CLK_REG, &val);
 	if (ret)
 		return ret;

-- 
2.43.0

