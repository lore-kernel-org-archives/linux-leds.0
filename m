Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720130;
	b=D+h2DSQs2S2JOn6U1/B3AaUszItkGScy39MPs6guvdKnxIB2RRohPH1Gkiin3RbL+qBe
	 WDHcMGdVhkwMK+TxZ+OtocE00cEqKbOXzxbsQ1ExXCLWB5mem+7JYjOaw/pXGiqaR+Hrq
	 6mLqxN8Vr+uHTmVFrRgLz87jpuqNNBfbPRZTbFSBlFvu6Kt8kygnKIkFFyenVTEnxuOCi
	 MXMt5YUt/q2nr3wKqIe00xrOwyBXXNNsLOgLAubwOS0wmojjv04Qd/Hs2dxX1L/E+xVjn
	 FSecrfOJef2VgpyELkDajBjc/Vu92imHH9vPvoW2BaYoB5rezO2yMQnCchp5PJlsPcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=eVROCKz3G/5HHu2wRUnHadZ8+HfBOIV7gNG7UlvRep4i6XObK6bO5K6UYgZ8y/qJ0dMo
	 Q12q4/Oz4G9SyFyG8SLho11Zsqz3zfKkD9NoSgBhaWoeXyXFnTbq/mnQQacvTt+ckg2WG
	 Wi+aFwIJjphQLf3uYrNA8Lks0ILuo+Q4ynEdeEDe//0KiF/s1tVvk6hqxQxnzH4/YaRVU
	 6Q1ZojRaDjlrbMqpNKzRhXuBhPENWGxdxyQ6gRCh4RVxDxsHWP6uMBy4iCQJ6U3pifNWv
	 BW6SHQ+tDa8/0ntYelXaqY7BnDu3dRlJnd/GxodhTDgvH43/fr7TmwO9PYDHM1sC5NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6D9606A32F
	for <linux-leds@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6D9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so5781552eec.1
        for <linux-leds@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=HoO13LDYBekztN3CitCh+ka1u93oGY65zImNMjRv3n1GUOsOg02S6RYc4aMnjnVKuy
         PrRSTIGExjt5HuM6tEjNRnCMMnlPa94YuqLKVaZ1hN04Jd2ni3+NK8EPVgNiX/PXiUwY
         J0dTZ/7pUhCT5GJI0zWVdxrTtSvRKdzAGMHwFykZNMZ4riR4iCmSvITFK6MoAIU5haok
         hdnbZmn5GB5RD+HyH4pyzhBtPv1Z+5PYqHbgw2LEc5swFo2uEHFAb/yFFkJnKj2MBhHW
         WXzj2QeA4HlWXqWmHCUzOaUGh3Q5XTXuJ5ZdvLS36wNhmtWkmae2ZN9L6ZjCvF9m3Jyu
         H9FA==
X-Forwarded-Encrypted: i=1; AL+hErGyIZ+SdEf+PTQoPp8Xjhk7htDqp6BsgpXZGg5udvgM/P0z1fAQqM8hbQ+TJ6y/duMizHr9ZlsVFW1W@vger.kernel.org
X-Gm-Message-State: AB4q+uEV9ZggqiKcQ33oEBTX732Fw8XKHoFZWT/3CBiDBmXwE3i/KUtX
	ArUsECcM9QL+qVq7jdAqljfnvpQesR+PzCrBIxuE1ge7Mflp/swN8w0=
X-Gm-Gg: AZFdTZfkHXAUlK3qBuI5RrEL8plJoRLVgQ5KmyG+xzNzDYNdDxJgSY9fpVfnwprpksZ
	sapb450ng0hc2Vus3XJmluN9rCucOE0JZsrtBNJxVRpY2dynt2qcE0l4zLrU+9oEOh+t7WzurcK
	VkU8b4lo/wgZqcJRqH6FV35+3jIhDtZXAM35MW2VPrEGFnwITQs+QlRoIEaQac+Gr6KLVD4tbIH
	XuAy9mdKN0oNPTYs3CjM2nyQpkbu1mwBXHXnEb/uFbEQX9fPgNaTWigJ4f3OTN1Y/hKSuxSV5zX
	42m/Gq6HUL818JnjN+ez8TsEFwH8d4PV0Tr02DVU2oXR1du6MvuZDDajscE4oaowZZ6tBdu7uU1
	0H7FsJK3HLR5T1Gz0InNF8PRyE+wDHZbBDDUjwDEXRRxR9nHh2xpfFKPdSD7taP6VpO0+0vH8Tl
	ERmEszttiZNrRrk6EF38Ew84WK2x+9jCBI+Y3/yHoB7UHeCA7HqMqAlbg3deFFHO7ZQlUl/G+Q9
	JVSN5S37RAsNTYTLzlIRT+5ZBHhCm23dbqu3w+TuyiSJj41mEqpJZIr9OmcG0AM6MTi6cR08q+6
	djfQa+bWUDzdpbc+b9xCyV2IBEChY8bGJwg/7vAa8XFS7feAkaOq3F1rQ1NKirTF6g==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
