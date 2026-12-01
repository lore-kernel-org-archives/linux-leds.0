Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129051;
	b=alV2Io/plWtsN48n7iZAyvLW3rvsYt8MnCqmAXE+g6P31pq70wbX4BudyYpO821FhYGH
	 CQiQySlGZ1rooga6lZa2AVovxu/ronJQll0nbDEEt2xv4DQiXyrDTD5gxDAfosbN6aNo1
	 gWXoNpNLoia5k/6gsTwGE8RN6wm5J0lH5S/D0RxANQmUIYC55qxFnw7AeUSE7z1WLfCAs
	 pa+PnrgPa4FqRkf5rQDriuU3GwuIxpbG19yQkYwEToAxIQEa0utDLf9LjW2NNFTnCiv9V
	 I2rZZ1Vko5jYrUZOj236c48c0Tis/IFzmS6lqDNOQgEukqQJaf4ZPgX++ML0x7ybgKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
	b=jC6WKiY8L+4TOOOs8du4QNbVvFzDuijonV03sBvlXdEy4svot+tIMQEWLV11lCdn4Ze/
	 q87XYoTDpQ0XuBdgdv50druXtYgfCUDD1vWQQtjjTD5wUV3S6hsqEJ4ZJvBKQa11sm5l6
	 aFwfZJM7TwJUBEN1K0+5e/fOOz7ywcydzm7TAJaMJfdOIa47LyE4TfRKrgwyifsUkS2Vd
	 rkMoMjvKT28vRYphdZfEDXchhShUCKr98HSbxWEoIezCWfKDgAI7Fb8WSBiyDPGqza7ag
	 3JPHeXHOhtpnTYUDxQyxlNgmTP5BM0yhlNGeIofKuFVBpLYGX/Kjx27fTKqKbaAEOfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1yRDC3x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYbXRcaF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEF6606A6AD
	for <linux-leds@vger.kernel.org>; Tue,  1 Dec 2026 12:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEF6606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1yRDC3x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYbXRcaF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7R23856881
	for <linux-leds@vger.kernel.org>; Tue, 1 Dec 2026 12:44:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=; b=e1yRDC3xupgUAdIu
	hhrX/suJRPwlS5o8viTqnRaVPSbtvsqDf0Z4LdUJj/B2VsUvoZVUBVgSLTP/cjM5
	VBQ+VkIhYUtKG9gT7XIIspRTXulXuLG7gRdt9ek1WPEw6+pefFi0lUi3iiOdlxxB
	h57Jpohobwf57LDHloizk+P9xRGawioM1J1gflzQfG40PzBAM+fQSzD5okKrdoPK
	vB9366nbPnO4W7DWp3cITi3UB9jPp6P2b6LanxVQWubDAu+jo/0S6foYqJBKe4wf
	AvErFFe6C/C0fwR49NLhroZQvOnr51rlvfbgkYC57HlTskgoZDweyvGfTOZ9Fhb+
	U3N93A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1437-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Tue, 01 Dec 2026 12:44:10 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc781089b9so373793137.0
        for <linux-leds@vger.kernel.org>; Tue, 01 Dec 2026 04:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129049; x=1796733849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
        b=KYbXRcaFXEp8UkZEqMKDa08czO0b0qNY98MN8ZGQJVeXGgmYFGbcWExi7UUqS6EZHm
         rTWU6nar5qjPLGRbgD21GPEEaLMYIeYwdo8MtBR4EJ6boRvyx0bjSE991eDusZg04v0f
         olob/1Gx+HnHF0wLhbxjNsi+/R5aP152kxdSn50C9iz/iDYmlZ76i3W2djqltMJdVMDK
         j5liEHs3wrAGv1XJOgIJlrSoALFFVJBWSHxVqq/suD+DplZpSXLJPBJEOF6nuXxMxs+a
         aZUdHomvhxQwGqf9KbvFPLllVw4MULFUnXQD+gV+uh16tjLx/l5FREvFzloMahMPZitT
         zjSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129049; x=1796733849;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
        b=WYxYYfrx162HkGf3P3gc0kh0Pv4EUT4v8tqNzOgjg6CjC/JBXB9RtIONm/EWb2c2Tq
         WFlLnnTiE9NNpt8UsO3sEHvVy0F5KCBGnaFystCrjLOSHmgo1s0VWfL4OzKV6jNalGqy
         16G7T7TYeTldRDI2SVZN+8IZhutyMxJ0zppaxvpoJbTA/kHmlKqR5vCkBwMKurFRGsMc
         MaUGm87vz2Tt7A/N+B2Z1hmpyVzSit5TxJVKtlBkS+DFmA/lmnxK+cqQLRxXvCy09PR2
         9WcFxuBHQQHQJV6S/inWo7EhpRXAnQbWvvqEQPUg5hRE7HgJDAjOae6nLdikJBqmp/gu
         LT3A==
X-Forwarded-Encrypted: i=1; AL+hErFwUTPgY5RYQ1SnN850xMU0V0Pr0zbn47If51mxnP/EcleZI0aE5cKikyfzCkWS5SzgGxmCaJBOGwa0@vger.kernel.org
X-Gm-Message-State: APuU4Z8v16rNlIA7kna42a7VqRwPukAWiA+m8CbwVpLI8Sip50tRHe2I
	wAnR1VHRSW4k3fgftYTKNdqsTn5FKulGfvCOCmPrWg+v67VcnMuGFht2x5cgoo5MjUjLvPGrIwa
	UNQeuKR24AEwMK1kSpRSfpOzGqYbY9zMy6eC3aeztWXW2xTV3LVv8YKc/yQac4Xm+
X-Gm-Gg: AZFdTZdgJLUvKdGOMp4/1kj5+dZ6WHVnzL0Nr4WTU1fSWtdBRKo6zayIjSWLRdfja9V
	3LU1DSetz1VO2pNdO4Zy8CH2BL1H91+IxlPS0o2WzDlXNRUPSBZu8Ho3Q6L51nK/Gh0abB4dqJr
	3txyoIegFhbCzVYHzMw0d5uB6eXI44k7yGrmM/g+b1voO+eyc+U2hsYFRO2MkttS1OMR/yLxLx5
	lVLgVnR/hDxhs/2BWfwp9odapfMnVKwsdAhJOZb1lpLKBCuDC6lg+ayghXAPaafmwMpt3JBSNTU
	kq72Ekxe1i8OZpU3DIxMEHVH0B7OOagduRhRh+6eeeCgOcKl7/DtpttBhDclxmjWlbg1pooK9Jb
	tArkgFb+lMTYUrVrgzqw+mF+dWkoRY2GHJMGMt8Xm9XDfloibu/Zggii6RyBeq7xxL4zqBg==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25505686e0c.1.1796129049632;
        Tue, 01 Dec 2026 04:44:09 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25505656e0c.1.1796129049190;
        Tue, 01 Dec 2026 04:44:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1242375766b.58.2026.12.01.04.44.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:44:08 -0800 (PST)
Message-ID: <3ab7abcd-c8c0-4284-91ac-73983d938a82@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:44:05 +0100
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
Subject: Re: [PATCH 4/7] leds: qcom-lpg: Add PM7550 PWM compatible
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-4-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-4-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Kmj3kQR_RGWN8yXJNRSm1zGxcO2AWrbJ
X-Proofpoint-GUID: Kmj3kQR_RGWN8yXJNRSm1zGxcO2AWrbJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2v5pDFSUBozE
 wbsXMQ8grjHWZnly3+rbF5Ge6omGrl0IYZmg5vG3iKeJok0fZHlf0aALS5+ve5cwmU5Rl0dV84M
 YuMx3tEgd0mM4hDER6MtoNIxnsVewltZllImH2EvSi6qUTlOMshfZJCEkn6bkSdBWPTS1HuaYNl
 UIG8l6NH99HDolIfZ4fwfm3ltJuMoy4cAXtLo6GKpF3WKDxtfxSBgrA1t5Q9bPUWyLfkOAkHRYB
 J5cYHr8BT1v3lt+jVtUD5RwGoG0c4aq6u9ZbP/tQYFWIDt9QbYhtY4EJWtSWycT45xl0ZBlrVMU
 FegK4lIBHpj6CJpgH6RviCwisGEFqcqLCOFgJ0TLr+0xog3ja4/f1+CcP2DzoN9kVQszgTDuH8+
 eJgOAZ8zVFBgE4FoUF10HZmq6D1ulNyJDlJTTruRh5L9aaIlZxj+hM4Ip26pj0nftYvpzBqz/ap
 Ik2rBA1uAUcqKQ+1knw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX6IPqMcXpr2hc
 xEpvCNrO9ZIIghOj9JLnTDDUbcBChDBBMIIXTykZxrKDPnFkdURiaRBq5sc9SGTKeHIyLofjiXc
 GarnVtjXyE0zXGRU3VVNg6+c+GT5Y2s=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec11a cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=cXa7m5GcArKUln-XBakA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> PM7550 provides an LPG block compatible with the PM8350C PWM programming
> model.
> 
> Add the PM7550 PWM compatible to the LPG OF match table and reuse the
> existing PM8350C PWM data.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---
>  drivers/leds/rgb/leds-qcom-lpg.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
> index 98e39e03b9a1..6c9cbc75bbfb 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c
> @@ -1827,6 +1827,7 @@ static const struct of_device_id lpg_of_table[] = {
>  	{ .compatible = "qcom,pm660l-lpg", .data = &pm660l_lpg_data },
>  	{ .compatible = "qcom,pm8150b-lpg", .data = &pm8150b_lpg_data },
>  	{ .compatible = "qcom,pm8150l-lpg", .data = &pm8150l_lpg_data },
> +	{ .compatible = "qcom,pm7550-pwm", .data = &pm8350c_pwm_data },

This is out of sorting order. Are the PM7550 and PM8350C blocks
1:1 identical? In that case, you could use a fallback compatible

Konrad

>  	{ .compatible = "qcom,pm8350c-pwm", .data = &pm8350c_pwm_data },
>  	{ .compatible = "qcom,pm8916-pwm", .data = &pm8916_pwm_data },
>  	{ .compatible = "qcom,pm8941-lpg", .data = &pm8941_lpg_data },
> 
