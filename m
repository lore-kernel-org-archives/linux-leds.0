Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773592;
	b=of0eF9+vN74h22bByjZ2OKSruoj9O4aIj+gRzcEmLSCeVkvQfUOdQWSmr04BSBcB95wG
	 WTSVfT/hd7sI8asebFMsA9mStennMmA8BgqkRJ2DsUfImIafes8jksS6wadqGAMqksD6r
	 2XxPBu9Ean71+Pys5QCe8B/Hid72BxMpfU6JMEGHDNMZL18l1eOEHAt5sVTXb/eKaifil
	 FmCna07dOv/ZUJwup/2y+ty/9mFMgkmqez3v/7URXdWg1jOzMyWrKw9k/6ZcK4JKC0sn2
	 OCFCuIFe2jyF/xT8jcvjiQ/xbM/4t1VL4GbI7po0knAPvj743XkTJFSp8laR0bst66w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
	b=TR5jZDWgQUIrcqiX8SsUDW/E8CHFnmebve7xDdFUEruLClOL+hpoSk08DuxKO/aTaui1
	 3oeIm4iiAvLCr67xnqOWW3oX+l45dqPtgrxGFwLxbT5qY3DE0zslehfSpWhcCqVujLtJU
	 w6CkMl1BzDPu2XIeRLXLZCL9/0z+TF1uzXQbHAjj3HfnJrZCMPSX7CpJTcTxF0Tr+mNM1
	 9SoM88PL1fp1kwYUlWeBg2aYBryt6cploKSj8ywKETgurUyBMHHEXhK8EKl2KLdoZdjC6
	 9d/APX8R67rHeKcVuG6GtWxsE1T8ApHJFlt3WrfboIdFYY0xFHvVdDqkIAYncCmK9bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=E6EtSe9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C7C606A335
	for <linux-leds@vger.kernel.org>; Sun, 20 Dec 2026 13:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C7C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=E6EtSe9f
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3bc7a073c26so23365021fa.1
        for <linux-leds@vger.kernel.org>; Sun, 20 Dec 2026 05:33:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797773590; cv=none;
        d=google.com; s=arc-20260327;
        b=azUehMF2ZvBu3ifiBv358Pubp5LgzJzzNb8NMhirNBAULZxBAld2gaRqQCO7yfx2y0
         YZ0CmFgzTETOoO65BTiTpOW/EWFll2UWK6CnpebC9M3qYPdE4U6hhkacSp6cRuRKZlHn
         QCVvG5+vXcoAzcDLnx9a6jR3SGY4Jv+RfQiZkwmUpWx6l7p0tNH3R7bUpZ7VwbZevOLc
         TzJS8ZuZ6dO7sR82WpFtdQjmddDOqD51opy/eVsN6AIKo3RF/MHVLc21fAYi6Y/aPT7I
         n2JWXI7kKUJ2BZc5OPz9jX4dC8AM61SZxlL23BSyGdDw3nodj7zqcRKFdA5UyZROV1Vo
         n9YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        fh=6uXIdXjW3M+/TScE1Pub9zlYyPqX533LSW4hiiqNiMI=;
        b=FE3pM9Jv06CXBZhOG4+8DNFAZmFG8RvrBtVaYvA+41jB+aFR0plfsOZB5XINnSJ+wg
         ztA6OTNV6i7/3qR56luVow8kWs3fOZW7u0QfZmKtvunpvWNzhbUavg/uI58DIllmlE5f
         5sjMAUywwa/mvPuW5ifiYxIYbCWvSms8i5VI3amMfRILEOLGM4Fv9aUrPGNCrI96YbnT
         9iLRH2Jw9ez/NjyAM2QHUmle6muQg9qOLO/u6XncXWl+hSRfYxy8zrmleXrDOQ9krhhS
         PuI48f4VDBIv6e8riPCpPWGSaWAnk/tM6aj09ZzuA39QQulNcQGoqNOuvQ28Rcm7pvKL
         XB1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797773590; x=1798378390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        b=E6EtSe9f110pxl9B2uuOcaPrS9HWtgetBQm8KQuMZimDPY+RcAaSyBVBPVF9919qx/
         W3gI+L3dUpWhPbwo9dqeu+wX9Q4MKK03bAw/t6ZPCQ3vcfKoWKejtNFESbp/GEnOABdD
         1pIUA3OEiWwOYJO5D/DPnxaXwZtVvarfdJcTmTrAxxnO3gZwWrQPbJ4NP8O4Nrz36BKI
         QAOT35vbuQ6RACSdNi81F7Uv+XmtUrYaFNXKLqypCLOX33l+qAaC4H968D4uG3wP3R0Q
         aWr7+XEO5FfZZrvJ2qD5cfVah7gnBAkHtPbUl4aY86b2/huoXtXhcTWlirLF/1IthVVB
         urrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773590; x=1798378390;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        b=BoFh5oVUxFK6KGORuk7/VYYhnYHlcvFSoxoKKYJFw+6xAb+KyadO74nvdHkEqSoutD
         j2ou1VfMb/TNVOd20/iW03lyuw8lQIacr7TeYz/jo1Ulmqfj1aCAKkCDT3yOvBDgx+xM
         6bpIYbpDW926pEIWleiwBLoLF6TPrU03hKLTfWYFfzFyX+AcZ8MjCbV4g9s2F2YzV2HU
         9XysWbnP4pSq8MxFNNgRhbg+Awf/sRO+wpxrbQWlwtQeZwEAqU6sIYm229lotZ9Wol9s
         0SM4RDKklMiwlM7f5BxvuzkXcaJ0KKVeSX5k5LDPD9EP+jIUnfrjfeHFHYYt7O0gVHC/
         KE9Q==
X-Forwarded-Encrypted: i=1; AL+hErHBNGLzGxxADngHC4hA3kvlyLXu6qh9uUPmVjE1dTyluy+3wt2BRh5mOxymDLgJGgAguhNiGvrBw/zw@vger.kernel.org
X-Gm-Message-State: AB4q+uHYhGIdjrJkdfEswhouLaPgQFjkv69Yrk0iDVfm7xO6oT5zK523
	2v2QU0zCRd/dP5yoIgRv8Fb9l95+uf4w0inwaPe3AzUf6m5D/9QF6w+8LV4y3ZHn+14quGlmWWq
	FY0F65ga/HR6+nGHnhMoiLRjzIod7DMEB9MHder8sTQ==
X-Gm-Gg: AZFdTZdoaTdyMJryYUSnc3sBtLUiznBvVCCGJby3wYZ9EOGy1Bg74xdjIOe2o9J1opc
	FfiFvSJarWmmzSbIobdEbdarzmqWT64xGIKPq5YO49JreMtq1EMzlDVFZfNuBtpYMRNTrIV/Pak
	bPWr37gFv77Qqn94T2szVy9IqhZg88urspC4Q3zCuw4t84mQckCgMbSevNDKc0bsC/DNbz5+gN2
	i0pH1SQOuQWU3UZZ7yY4xNZEFHvk4P0aA0DHHd0ww6S7LXA8SpBCnv0RWOLAp7tvpCBaVEiTnSh
	rSgXhq5DysKQKbKDP+YgL4wXy9aH7jph0vBeh8aBUnbKvV45zAET4l27eUjR4pAMrt/zhZ/zNtL
	8PR/S3IJ2GY3fyDaKGHVpCzCVzYA9MrQsTV4EIU7/sQfrd60hiwzKtjm5/7kzyv2MR+NqkiGiQi
	FNnQyFNRVbqQAE2Q==
X-Received: by 2002:a05:6512:3d87:b0:5c3:9936:bad1 with SMTP id
 2adb3069b0e04-5c580a43394mr1163515e87.42.1797773589814; Sun, 20 Dec 2026
 05:33:09 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com>
 <ayK-cabdeW4cXc6n@google.com> <ayLBOfO01IvIcyfv@google.com>
 <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com> <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
In-Reply-To: <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
From: Zixun LI <admin@hifiphile.com>
Date: Sun, 20 Dec 2026 14:32:53 +0100
X-Gm-Features: Aa3M54qKoklTATLbWc3aekh-aHm_Y6D2kYnYShJd9yrk3yCgf_QbJPP9jV24u7w
Message-ID: <CA+GyqebcOGmLEkTVFRBD1wJqu3AvJjmhLC3pwDeHNEoEV+T1hQ@mail.gmail.com>
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> On Thu, Dec 17, 2026 at 7:05=E2=80=AFAM Dmitry Torokhov
> <dmitry.torokhov@gmail.com> wrote:
> >
> > I put together a patch below following this approach instead of scoping
> > kbd_start() to a single device.
> >

I've tested your patch and it works well on both Wayland and Xorg.

Tested-by: Zixun LI <admin@hifiphile.com>

My LLM checked your patch and raised a concern about programs who set the
LEDs with KDSETLED such as SDL, a keyboard that is connected or released
afterwards keeps its own LEDs instead of showing the ones set with KDSETLED=
.

Thanks,
Zixun
