Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989993;
	b=IOCNQm7di170TiJ9KT16gVHBAro2sccEVD4XEbqgszkyEONiZCoC+14r6N8kXb7LR7ao
	 hRo+lJHk+TqZsDcUFRHuwvP54GJQ2/uvtF9/1dX9xMcqcF7LmWbFpgk+48CssGvRmJkcd
	 Oz7S0KkZ3WBgQXQIgXW781l2QIe63CfBdvYNt4WpET4D0WVxyV6inyGD4trIkjYg1vS1K
	 hbCY2gnGNOR/XWby1qgZtC3flqYJv9oC8H3Ztl1tylQuNGaIU/QHGiw3+OvZ9gigo7+du
	 Hu70EniWkwtl33SYhLuR12RLUIbNA7RMWsng4Ko8yuNWe0ucvTZkPQmvW/N9HpW5c/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
	b=lQB6txzoRAOumf425rt1HlRTE/56/d8IDleXgfrwFMUipBK/R+reXiDhmJyQta6bCzMs
	 D81N+7BeKN4QUWDiSrojY+mqFN1GFUOlli3HOHXdK5YDLBFLqsMep7IkwuxtljVSi3EQt
	 5vPTTlvcmNiz/sJf0XhJaKgZF6DG1F0SDccqBPetNlcUJvjykP7CHOrsTVy3BcDgcEEBQ
	 IZHe1mnB1Da8DnCTJcKWDD+DiBOyIlLhFC9AP0+5ypSNzNP+Xoztzd67UMpLv0xHnKblJ
	 jOrQA+eRbh3E+/TU6G51Czo2eGz+5+A18sk0kzZ3RGAVdCjhRJte2FO69DIlThU3oig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ispdp4Gk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEGWejNw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E4F606A329
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E4F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ispdp4Gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEGWejNw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVDx3513050
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:53:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=; b=ispdp4GkcjU+VBJ1
	GeO+VKa6YTpgd0+4NO2ztVabbKOLAZmMwV/dH8cqydEB6yMj5Ip7SicD7zNEYL37
	cfx44egn5kR1MLf6WZ+pbr1ahrwHgvjTZst9hvhi3rlSPrvN91u3UR1KHZB6snoB
	W8kLc5VHrvmbTRxi9h9CLOsEwdXlf/XoGcYJJme4Sq9U7CDo+7Ehe59Fww9oBHbJ
	7pLJDONN7cCBvWQq+VttBA+jEUCGDtI98FB7xE65TUpNT41U43zuB+oPjL4EgZCC
	mneM98wF9qJkqoM/d6QU+EXzl3jACpYFbytOqHs2EVEW1A45fzL04a4Q6aGduadc
	LtM8yw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdb4vc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 11:53:11 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923d08a0c21so1083696d6.2
        for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 03:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989991; x=1797594791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
        b=ZEGWejNwNp9LieGPi+ISBpnPtps2DdVmNCy7Q1THzmzhmFVdpc+HLoFp4msRbAvNoO
         lJ570pBiq/qZEA7WHDaSUtTMki6NWsTUok6n2RnAEjlksadtdAdaZJqgTNU9k6N/lgy/
         1KA210Sb4wx4iCsWIlexsoLlaSRlnQ0cKk1ons6wcYjO/N7tfp6yccShfIDHGP+zwz1u
         Kn9h4/TULxAPX0pcZ/AtV+/r52peDo//rYyw1lt6O4XqGcTlWLc8sLzVhfDWl+3uis81
         Uy45ERn9p+Flyj7tbjExuXdNpb31julLB5DulCsf0VbYD7L6c+CIQ23aaJ1/AGtI7RCn
         l78w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989991; x=1797594791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJUULSJ3SOcYWAuy5zMCZF2pCytRLI3mKhet4r/B0pA=;
        b=e40gfs0vVdK0Y8CUSBNXMRFmIW7c/+OUhVgX9jMd5WQhLpwR+pzxPrUteGM8lKaleQ
         tbTKJGADWUXRX+bZiFGAkWWKPjZf/SJwxTsj4qeKQWiu+13ydhh+tPVXsdj7mcABCcGG
         QgZCMcQkxvFRsJmJzHSn5td0EAy9JyvW5S+6RrOTxBKMSQ4boLFu8U4Ad6vmZyopB00w
         qSvurylTs3MjnZqEqfUOY4blA7dlZ/A+GZaABqTitjYruv00cyOP+vmhrtithpk412Op
         PQ6EBpff37802Gm4i7g8pUEaSAmz6j8y/nu4oVNyev+y/3rkneNKgzkS2f//UuqpEvV8
         jjlg==
X-Forwarded-Encrypted: i=1; AL+hErHiqq6y7NxhnAbByv2N9UMantv5o8O84S/ThalCqWJG9ZmmTiY3nw6SnEUNCTd23PUALqp8KK2C4ptA@vger.kernel.org
X-Gm-Message-State: AB4q+uG+QlmDDTzA2i5jDHCAt45rOztLLUC1SkEuLzpTPPu5JOphmzQg
	+3x+DoO9fh72jzDcgaFIbMZDegnZD4YqyVZrniaJK6FSKlmlwPMH6FW6KoxXemIfl1VUHAgkRVz
	4bX2Zc6kvhDiQ5kGn9IPfbNrsJ/wvHnRX4b8iEw+Wkjnz6rR4y7FwilrNjoiaavJQ
X-Gm-Gg: AZFdTZcVQNJckYh9lBlEH0Go7fnuwynEvrtIbDwNwTBIshwfTM4g+gH2T20RjrG3c31
	+hM9EEtJCRCcfdwHPhH8oMotoV6CyjZqPMNLBnqxUGVgec1UJc1EJqIgySXZG30V3HPOiqy6EtR
	kpZHqfy4oBGmsRniFLyY5TiMnw7nFvn1Rn9FLs/uMgMSXGZcKihbDI+O/R67VHw8KkvMw08ofZo
	/eiSUU4lfwBPHpIDxSpPd5ohmFU6AwftPvctxgSo3awUVhupFJr+yG/1bt0ptahZkfT7pXrgWk2
	Ch2ZkFGMKEI5DmjY6NMtK4SL7MFNvCiHTAlzAT9dtLPGZvB13caI6GA+E59lkV8NKEMNWz6MOqO
	6QCKEYMdokW5GWqdUx7G/J3FyJ66iaxN1pYanxB1QqJppN6eqMqhYE16xh46dDWVDVumAB0w=
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr46170416d6.0.1796989990645;
        Fri, 11 Dec 2026 03:53:10 -0800 (PST)
X-Received: by 2002:a05:6214:c8f:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-923e447ff5bmr46169826d6.0.1796989989929;
        Fri, 11 Dec 2026 03:53:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aafa55sm76157566b.58.2026.12.11.03.53.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:53:09 -0800 (PST)
Message-ID: <5bac2bef-d412-49d7-9d41-1b81b465630b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:53:06 +0100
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
Subject: Re: [PATCH v4 3/4] leds: rgb: leds-qcom-lpg: Add mutex lock in
 lpg_pwm_get_state()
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
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-3-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: GvfrgopP3jfDdyvIgkAgVjEHQLTp_Sek
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1be427 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=sxZLbOfgB03FKy39VwoA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: GvfrgopP3jfDdyvIgkAgVjEHQLTp_Sek
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX5dMSc+WwtJFc
 LgfSZ+4ajWKmEwY0QIASJe2SE7GyAn3DA6itkVaNn9xJLcFwhRIZGysrwElyE0GCtDTePVeAbfY
 3qhSrcqYfOM9FpZX4+KqYK0OuKlgZnsZgIHTwAybJfyZVKwp9G2MqMDnownoYn2HhFs5ycSAGYe
 McVL3wDdyLcvfuhK4Jadu9s9XgRIWlpfAXSeeL4H4Bi3ZL1YQT3GokCnFx0k04E4GPuwSdYfJ4H
 Wh27ZhXBGMnwfqBfwp6uR1N1W7M7QC/4khFWbu3LphKOQ/qlBxpfJIDwZEOrsBXJo/zN29S+H7V
 vf4/n+fEWch7d4RspzvuFx0Z+7dlX20Ht7MK5ORRIixUq2Zd/0+OAxdQcqQfBQ14OP/W9TPy9o4
 7loTI7LcPJLjyQ8r051/96lL/mIHCjOvJnxCGHesPndnefeV5szkYwRLunTwz2IRLc/Ht3OVBtC
 m5rAj4omTtKbBWMG6Iw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX+lFFeMh7a1QG
 J6OrRTE9JSWXCyNyI5ctyMCzfxNwDMug8WMfUtyFVy27+H5SOoYelk5OtmrNr4XphPVORRvGErf
 KvX9oV2nT0G2N3Cw15sfuyq1gaP51EE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> Guard mutex lock at the top of lpg_pwm_get_state(), to make the
> register read atomic against the register write in LED callbacks.
> 
> Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
