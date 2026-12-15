Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354279;
	b=yX+n+D1ShiJDX7GrSJWHYCxsrE4MqtsUtgyw1G8+Vq1q9LFHh5B7cZVn+7fJkStDIcDp
	 Gmqm2EstJY2XEbZuQ/HVh1zY1gDnR1jWlQXup0MIFSzSiewmjsISbJi9n1RqoX1ksj3WY
	 rpBj8qp/s5OUQMW26HzKnVfWbE698RAHuttfvljJGYEJulwPysWS1Vgxi1zXGQYlGrbcA
	 C/s0Sgh/8UC7TfgnYPnCegEQeIJLU+ntnjRZrgcDP85lszGrMsc1jCUR9hDF70R389eTT
	 p/bNba4rbUsivrf770wPjvf9do5yp3STVD1pBgxeCKcFpKfilBs4dl4w6OlJ3w/jUYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
	b=nDHYlqZDw8kfM1iIlIeEtElTvGEY22Cjv/YpyYw8gDm3MiOIf4MN1egEL/gr5J1Z+5if
	 74QENsTTUcyEEBxUxZzTFzAcTmsjszAoPnfYWDKfqEVO6OFkWJi0Qty4Z5uNvaUCheLxn
	 Z6HqVa3D5a8MIhidQfwzRTGtHIyUum4wBC/qagyp21yyGTckWMMkEpQ74Tz3kZOcdtdtX
	 u+7T/E7izyxRuwihpztPRW9/w8bfprb7d8CA1xvX3vu/adfytEGV0g2XKrJLMvic6GiHc
	 ZW1Uz9Imrty7KY+AXms36b1ZU/tcGh0qfDFUUDTXY3uwJshsmPkT4LSFyQE6/GQbPww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sclNsfLT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE802606A31D
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 17:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE802606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sclNsfLT
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b0d126f631so10082347b3.2
        for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 09:04:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797354278; cv=none;
        d=google.com; s=arc-20260327;
        b=lYN2SfrZeCYXbrc4hn9A+fiGsBNTRcA49iCo1wdnr7YbsX/zla7RksKXGhFWCEdlrb
         Y4I+4uLcJfWwsFNZ5HeZ+VJ6i7utyb0KzwsbRFkfFmKo3s7QJoyShrF+u8mhySMIr18z
         tgKajX09EFoybpPZjD77yNYss3C936hvO846wLvqaI7O59FwXk4rtpoe/TvsNHbWhusY
         A3BI97rG63hh6y7+ykcUi4/RoGSjDkmjUdsSGz5Z3gHHVFdpEZ0mBok5jo4aK0ZBf6yw
         eSDTb2qJBvU6LRnkZpQsCnucpwL7A4dXCLg0yvbPjpMhY2gsLQG5RzJVqUzHvxtkgHy2
         whFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        fh=SCOBPxPuKur7X4IMHyXfaJObXpAopHj3p4cXQukabM4=;
        b=NkRbd8kwA7TeGeaBEJXdq/vlFapD6Ylug4IWMGkvINnmIsGMASv8mDlipTJeMSmp5g
         MHLXZVid7nEAO3i3Tg+26bmZucQq1IVcrVpuIYqO2z1MSq3yFIS/TcXbyhwjFysV9SkF
         7gHvMtAkgcpMkJ79SPTs8O0x0vJyjUr4/EH1un/rxOsx5h8hWZgJtgrioOA6PHfF7mEK
         n/Q6B8q21vNACDVmlyao6ePCVT1CLwgPG8Dx+KRiEmnVhYJ7GZS3sEuXwM3xBCt4cdFc
         m3/EktKQH33O0rXI1vETecLLxlBbH1kuBTrNkyU97B02poAXsDIOiBdHtLKH1TdSuryW
         Xl4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354278; x=1797959078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=sclNsfLTGWcWAzy5On1oUZhSucUaSrd7DEoE/TFXSZTwPqE2dwhz9bvjjKuLeVGAL1
         TPPrl3d1w5B8o0xVxcg90qzE3iDGeH5YtNAFzNO1xv5vQd9WxWTqYipVfzygz48TGE+u
         adY0jfRXf4f+0ZVtAdjIky9j83opudRLJSzquUzh3m/NNjTfcDCHF5Ch9S4PMFq9JTYF
         CEqrV2nOMv81FC5/DLnzt9/6TPo/AZVeojLG58aczOm871j89eltY5ABddt5pF8RVt26
         +JMLdI3QXtxid0+PfO+jzDJkJkcASmAtWVnbQAKC2vn/NyTtjnYMCO/I5RqPynjMrm4u
         Rtvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354278; x=1797959078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=oLGMPWiTvt39/roZZwev9b14mi31udioKZvFLlIkmi9M7gyodmt8ETWB5whjW5JNg6
         drKLJJs0qggbOTycUdzotfp4nRy48XqhzVPkPpChdF2+OIrX5Picr0Yr/UJx8ryVez1r
         nJjFcKZODofj1/qSqlUbMoLn7+ToJGZyT9Z+2bjmbO4jpGRAfSoUrnUCgwGqFHL15ofy
         MDcmsyFl6A/UCLOC/whT4m20S3/xd+37QEvBjaW7pXx9La2E07RgSujGGdzs3kFWF3+G
         72JW90NPp3tNhMG471krYw3fFMNeOaEKihVFFG/L5VXpfI2W3d2XFPGeIQVo2WuQztfX
         Ks8g==
X-Forwarded-Encrypted: i=1; AL+hErGh3BZjkVlIKlLwi6cbZuv0CcmUsic1aOuiFsZWL65oFkYkVjKuepx/3n1OANJJJcLrgmbiGCLoE9kV@vger.kernel.org
X-Gm-Message-State: AB4q+uFlI8DdKf3CJ7caKdnRMt5VLN1L3nvl9yF0FOSn0dxK3wt0VdCB
	N6D33ljAX7D/ZuE5tSe3jFp8J5U6QelkmhDaSHRaUhBt0esvgKY1O1EfVuVA6oo2AzNWlwvI8i0
	88wTdgnZHLx2EElc+LtwEn3T1VQ1M2Jg=
X-Gm-Gg: AZFdTZfmw2zgwJZuwGILnb5ax4YD+j3ytJxq+uNx4n0nvGxQGOIAP1kPAzI6XqDAOZN
	XGkRmGm4J/OrlhmLDqLhEuzpoJP3T8R1/WajepIUrvLHHSqOOXDwBpDwY97F5K4SODcmbM89fkk
	+wMLsLI5sF3YfAbFo3HUB80f5LXkgatKLdlV/3MO0dtL6rjruoFjeFzlhQJSimsVlkv9ackRP2b
	5z2yBAGMn5aud6o9/WdmapCXQW4NC6Qfy8lFPu8+7UBjqB6+Uc73Og91Im4dS8ygaoz2ix3PCZ+
	jeHoUCORE1/ImNlFhpuuKNEnj7fEfzRIyDK+rno74LnpDFoFUu7JevEGMRZG2QVvgjpS0DxdvPU
	mqO9ygEAAmWMjzUAZ2hqEa6syTD4chsZjn9V30A61lL0OafUQ+xORbZ7vdSm6aLKzVBKVtt7Mn1
	9/
X-Received: by 2002:a05:690c:c511:b0:8b0:aba3:a3e2 with SMTP id
 00721157ae682-8b7778546e7mr48112107b3.37.1797354277871; Tue, 15 Dec 2026
 09:04:37 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
In-Reply-To: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 02:04:28 +0900
X-Gm-Features: Aa3M54rk5l6nMOUW4CJ6mig4X6vRR1xDCKpM_QUr0cxnu95fanPyG0kI2o5r1WQ
Message-ID: <CAKr_iV4fwV_4o3d1B6RKjAY8VKZ2TukDk26uFsVfpp=E_Mdkog@mail.gmail.com>
Subject: Re: [PATCH 0/6] Add raw camera capture for the MediaTek MT6983
To: venkat.yadlapati@yahoo.com
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Venkat,

On Sun, Dec 13, 2026 at 5:39=E2=80=AFPM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> Raw capture through the SENINF CSI-2 receivers and CAMSV DMA engines of
> the MT6983 (Dimensity 9000), the HI1336 rear sensor and the AW36515
> flash of the OnePlus Pad. The image signal processor isn't used.
>
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> Venkat Yadlapati (6):
>       dt-bindings: leds: Add Awinic AW36515
>       leds: flash: Add Awinic AW36515
>       dt-bindings: media: i2c: Add SK Hynix HI1336
>       media: i2c: Add SK Hynix HI1336
>       dt-bindings: media: Add the MediaTek MT6983 SENINF and CAMSV
>       media: mediatek: Add MT6983 raw camera capture
>
>  .../devicetree/bindings/leds/awinic,aw36515.yaml   |   72 ++
>  .../bindings/media/i2c/hynix,hi1336.yaml           |   73 ++
>  .../bindings/media/mediatek,mt6983-camsv.yaml      |   68 ++
>  .../bindings/media/mediatek,mt6983-seninf.yaml     |   85 ++
>  MAINTAINERS                                        |   22 +
>  drivers/leds/flash/Kconfig                         |   14 +
>  drivers/leds/flash/Makefile                        |    1 +
>  drivers/leds/flash/leds-aw36515.c                  |  392 ++++++++
>  drivers/media/i2c/Kconfig                          |   11 +
>  drivers/media/i2c/Makefile                         |    1 +
>  drivers/media/i2c/hi1336-regs.h                    | 1026 ++++++++++++++=
+++++
>  drivers/media/i2c/hi1336.c                         |  470 +++++++++
>  drivers/media/platform/mediatek/Kconfig            |    1 +
>  drivers/media/platform/mediatek/Makefile           |    1 +
>  drivers/media/platform/mediatek/isp7/Kconfig       |   14 +
>  drivers/media/platform/mediatek/isp7/Makefile      |    3 +
>  .../media/platform/mediatek/isp7/mtk-isp7-camsv.c  | 1036 ++++++++++++++=
++++++
>  .../media/platform/mediatek/isp7/mtk-isp7-seninf.c |  395 ++++++++
>  drivers/media/platform/mediatek/isp7/mtk-isp7.h    |   21 +
>  19 files changed, 3706 insertions(+)

There is already ongoing work for MediaTek SENINF and CAMSV support
(targeting ISP 3.0 / MT8365) [1].
Although MT6983 has newer ISP hardware, many parts of that series seem
useful.
Have you had a chance to look at it?

Also, AW36515 and HI1336 patches are not related to MediaTek camsys
so they should be sent in different series.

As someone working on MT6589 mainline, I am happy to see MediaTek
support in mainline kernel being expanded. However, the recent volume
of patch submissions (not only yours) is exceeding the capacity of our
busy maintainers.

[1] https://lore.kernel.org/linux-mediatek/20250122-add-mtk-isp-3-0-support=
-v8-0-a3d3731eef45@baylibre.com/

Best regards,
Akari
