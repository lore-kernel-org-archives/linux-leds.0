Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234262;
	b=opT+IKBPmRbu4sMsJoV9QLIKgYyKiutCXBHs10jWUUQTUvykQnretwMA5X+Ljg5oBWcr
	 eqax4koyp+WhIVkryO026aAYPb9wQ9qG+ZWrRBuCN5Yc4fWJd4vg+L6wG65gA9o3GjjVB
	 ns2oFBrmxBTPCuivWV/pEYlFJXwZOFZuDm6edal6qDGB329DNrbtiE816PEWeBFoMJgJH
	 1ggFmgaN7/NPssk83bazrsCF/Zd69rNn9u9z8VdBnh8zJzVxcamlskX+nuRRjEsLkMAg9
	 god6qIi65o/4hn/ZqcQDnCbbkdBzUqwduMcZYhNKiNucg5cENMosrZpTfCCkvmiOjpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xHLt6opuskc8Pt5X3EJ156V32/tIgg0Pteg2aF6YQ98=;
	b=YLbPpEA2HtWUt/aWBdrrh+6TzrWQAwBUqJr3Bbk5dsjkPZQspPLEhS7RemxVCQR3Q1Kt
	 S2XrUC4VGic3aDZRTx/vHqaBSQf947gBw6I9WLSZmVU8GKVUUQnNdcwXooEowmjkymKQP
	 XsU3pfM1uZDyeAbDnu5yzwPZeNx8VofSOdzSRpKoyySw5mOgk/Iae3IXKJke6iaAfX3wt
	 EWZS2mnPvU/dXV7NW4XcTCqzCsbvAiudYaSdGhsOP8alYKMhhcLNikHeWmvBl9W5ORjfT
	 MHVFd+C95UeXgUlqAgKhmQyGgHW4d/K/GWxFdubAbCvTsED2wuLpL6fySppM5lC/+lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+200tjy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559DD606A32F
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 17:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559DD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+200tjy
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d5e645d1so83560517b3.1
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 09:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796234261; cv=none;
        d=google.com; s=arc-20260327;
        b=Z0FFT8yMpiN9DgK3dhoPq1zrSjJOF7YjPZ1ii31Pwn63H1XWVvGpUwr/MNXCFKS6al
         Br7ZjLQ0e2S2cDT93z71Ob0a3yDgso5l8WKNKiWxb4uU7bH5CmwQA0pt30KQCRUMybAD
         GawQ12AOXH/PL/W8Rdr4T4QRo4Y+yHIWVdED8hu1xkw/zXTNSZuDkaSrri/LKXgt2sRL
         uLqtPju0mstHH0MKbUYzgN2v8ZBY1J/UUUwbc58YiEFj/rs7XbJNeilrRwKaNR40ib64
         0hW+AuJRv9HSISV3AcT2AFyxxTPUA/pbvVqviaXNfhLGmZuFMrWe8kIfB156Cgi9Cc4X
         suNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xHLt6opuskc8Pt5X3EJ156V32/tIgg0Pteg2aF6YQ98=;
        fh=gp74TMhaXn/v00BngnOWfGvQcnY+3RLWsHvu05lXGwM=;
        b=rxemq26rD3wTxp1tZ7mkqs5p2sENQWJKkQnQ1W8MEr0ARGmZxx0e2N/QPo66+LG6hU
         ylIyNrnnX5R8tr+Z1qhOvXrChHkVfnSuANPoevlmy1b55as+EZUTMRcJQxohtxaIa4Zw
         hDyHzepO+wqxuPo6W9DCw1UcdBcbe5A5AnuXlNPEGdu8Ejkcv450smThCl08IjWFHluX
         lRttlAVIZuhKNXmIapiK+8YbeZiErt+1RCOjFmIq+rD2GWJggrUys0QgYay+SOtEQzEe
         BqEQsVZWJ3fC/xoBRWTXwFRPFkCrdAU1Z/wZOBcvTes6Ry1N8pSZ4eUCBu7zsNJyIuU9
         1ZLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234261; x=1796839061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xHLt6opuskc8Pt5X3EJ156V32/tIgg0Pteg2aF6YQ98=;
        b=d+200tjy54aArg8KRFgcbQsSiyKEopPmBS+T6EQiSFr9ljMJuTXEJ45WDomK0BKXu7
         IBZzk392ZbRHipYKuRBJP3roeHsfyb89q6UAOyKrdvSH3qA7gGMA1QaXcTbOIz1o8b0B
         Af6+3qtrtGjtXVgktljM22MdcW6YULG0d7EN6Qf9chh4rEidbJKAp/GmYQzKrxAjwu8X
         xL3FICKtDJ+BggNMYzt3AIIBuoPHyH1o8uyNTBKha57Tr8xkDIzBdlyBOX+4Qo/+peQ6
         zyrKe8sU8B2bl6EoosP6PwRaKb9V1CJpHwCXhK8ULP/QY7iTVe53mN9yXT3+4QkkcJZx
         t6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234261; x=1796839061;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xHLt6opuskc8Pt5X3EJ156V32/tIgg0Pteg2aF6YQ98=;
        b=erRLswx0CAhjQmvbQuzrvSgDHVza66I1O5kkyfFBrXq9TMush2THlPDVn3Mz97GvJB
         ARsVYfiSqicEM+8Lvk9pflpadG8deYXwcc1nMIlzI1YVkP6hyd+gBWlY31T2Ou1WTi66
         mmUm4i0PQPpxgJF+TdbrSEz9CBb3/ZiUcPTXkRTU/UefzQ9ErEANSvcOUhjUwj3waxFc
         rCxLjjdP/Xs0JyaZYNcDsbMGvhy5MKw6hRL1dueuXKSaK3ISgT4eJi4E0DUW2/hbipgW
         vtLXEvEEcV76cRzkGUyvUFQP/UDMrYjN0bAmeaLmAE9LYnvDirEM0yl7qezd6oOXtouo
         FWvw==
X-Forwarded-Encrypted: i=1; AL+hErG5eJOZYnue0oMvgEGOHjz0fdqLl+ZgOdOPLhW9pjJL8LljQmu+PPbRvIQry7yHFlH2d170ZPOPUgEB@vger.kernel.org
X-Gm-Message-State: APuU4Z9ShOlKiLmhRk0p5J8qCveoInSk6Cp0ciuCHYDF59HlyYoemoUU
	0RVUAhxLwZHIWTw3BchXN6WBqG0z9BNF+90D3uncaXfP6xAZENnKGrEMcP0miJuZuFHAzJqCIWx
	LnIh8Thw8ccqrF1M6O7GxP+VCMF7PN2s=
X-Gm-Gg: AZFdTZdWtM1mYJctSNW/IA3IGfDb6dx3qCUW2sdwtZeu2bNjziqw3wOp16M/neIFZ3z
	r23y2DCpLIgUBaWr+05hUD2+0hsAJ/ubauCZk7Vt7PHV4gF8VeRVEAex6iIj/UB18qilpK0z4er
	Ao1i91aBftVhCk90BEu7c22pD9JCMXY8m0iAWWmS4kbHclLzhyH1v7Jj2oAXs82ppwrxdhqEq6n
	x3XMxn4v0er/sBexTck8mwR61FYi8sH8PAaT9/iVpEjAtwo1HysfcTWvB1cJRYcmyJr+WMswyXV
	U3KMLg8nu9RSNe2F1CtkvHnVjOvDkOOdpo1C4ptfjxgR1FcyCwpLmPAnGBR6SHWIiSR5M+kYSPF
	X3Npm2aqpuLd2l9U0PnloXCbRdg72UIIyjridaA==
X-Received: by 2002:a05:690c:6986:b0:8b1:55ea:c6cf with SMTP id
 00721157ae682-8b5204eb99emr168026287b3.52.1796234261346; Wed, 02 Dec 2026
 09:57:41 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124095408.3842986-1-congnt264@gmail.com> <20261202140423.GC43081@kernel.org>
In-Reply-To: <20261202140423.GC43081@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Thu, 3 Dec 2026 00:57:30 +0700
X-Gm-Features: Aa3M54pSRH3IBe3w7n6Y7afZZlu8OHKEls9yFNDt3yefbONVhmCwuPxJ3CI6CxE
Message-ID: <CAJpJ=Gv7SPJyevNQWVnAss4BpmvOjutX2n926qxKAvPAYsq3SQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] leds: flash: qcom-flash: fix the v4l2 flash release loops
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:04=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> On Tue, 24 Nov 2026, Cong Nguyen wrote:
>
> > qcom_flash_v4l2_init() stores each LED's v4l2_flash in
> > v4l2_flash[leds_count], and probe increments leds_count after each LED.
> > So the valid entries are 0..leds_count - 1.
> >
> > The release loops in the probe error path and in remove() start one pas=
t
> > the last stored entry and never reach index 0:
> >
> >       while (v4l2_flash[leds_count] && leds_count)
> >               v4l2_flash_release(v4l2_flash[leds_count--]);
> >
> > After a successful probe of N LEDs, remove() reads index N of an array
> > with N entries. When probe fails, that entry is NULL, so nothing is
> > released.
> >
> > Release the entries from leds_count - 1 down to 0 instead.
> > v4l2_flash_release() ignores NULL.
> >
> > This issue was found by auditing the driver with an LLM coding assistan=
t.
> >
> > Fixes: 96a2e242a5dc ("leds: flash: Add driver to support flash LED modu=
le in QCOM PMICs")
> > Signed-off-by: Cong Nguyen <congnt264@gmail.com>
>
> Set does not apply - please rebase onto -next and submit a [RESEND].

Hi Lee, thanks. Both patches are already fixed in for-leds-next by
75565a889829 ("leds: flash:
leds-qcom-flash: Release all V4L2 flash devices"), so please drop the
series. Sorry for the noise.
>
> --
> Lee Jones
