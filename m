Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413410;
	b=Ppf9MJ0J2uzTkYNU5MD1j5oYBmsyTmj+TFVWM3+0PzqEvFK/ly3+Bf25WMrwxxYCPuLb
	 smJ+AISSinJ5pHrJVxmGUdlI81jGlbUtT6whxHF/UxUZ2a3St2VBH9F0rQqkdJ108s18S
	 q+WW92013u5rra2Iz3IIovVL9rsghHfozUQrIuKHlQ7EqpTFk9e0X1s6BFXYG+d4DlB0t
	 UbRA3QhNScXofiRgnsTrMJSImKLkKv4+4EsGSD1zTKVGxylsek2/KpaDDcpAnb1atj2Qr
	 XLIs81uptDQwkXIwwNHGlUftMMB8BrlQ4h8gX/QqIMr0bEA8Nes6eABGrUysukZaDjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
	b=Zd6g+bm4C2nd1uoSzX1zpd61w7f/9niIQiYKRlzh1YpjE+mbLht44QFNLUOqUNNMonQ+
	 SasILdjuzcQyjyCellMVWPpPuuFGPb5YGWNkv5y8UKhJCgbKAvED4PKVgc9ZL8Nd8iL/i
	 9h0NjW21Z4L4x0JxCeDRJwM1ryy5Nr3ddatmOHnOqdG3cBWKMqyIivL+vbOHObbwRGrC6
	 S1fhm+GSmQkKDPSQ1O53YmCP21Acfe5L7WJMAdwJgfo9gyMLYsef9ENMZID7csZTs1Mt/
	 O7t8pUIbFVhbanvjwda1ZGnPW/dC9/ZTq8zx5NGZY9VnBvdS3nURZiHBcLe0V50gZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6161D606A33E
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 19:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6161D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ithMdBLg
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf7625cso1628977eec.0
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413409; x=1797018209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=ithMdBLgBAR3TF9o6KXo6ZfgtMjr9gj0xsWHYBY9Fkwxf+mVTl2hbcoGhdKzamaMSY
         Iakq7YeDiSXgcngW3CNyTrBB7EnCI5V4ku55sNfdenT2H0TWJSIOkHYjW2VTWX8zRBbm
         /oS58sOTe3SKoBMbqfZLwektO6Vng0OweXkn5wRp0ajPF6ohpG57NrfthvV3ETfWDbrs
         gAG/Trq9IMYyaomsNsqs/PhnidepmC5os5RFAkbEW8+bAjWfGq+4OjfHrVcxXkEEsPaR
         KABM7HqoqigdYMXHJ/gDHZDHiBwSVyV4SpUrqie52wmzEV5VykqeS/mFY49Stec8Uavk
         7DRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413409; x=1797018209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=OctwWjX+3ImCv9O80axYjkBakboi+sYQ8egEJ9At0AKSdoYq3SK4CNZVF9AHZhIP8v
         v29VBsSllJ1wEdIZJ3pUkfNIOf6SXM1VeukuC2hKcaCPFC4zR16xXQDXgep4cruGWYgO
         al366iKGsV+ipvoiO92cZmb0cuMxWqXydCKwSkUqwI5mCFZm2TxsNtGEcPCgQVHrOVAd
         V57rW9m7YXfDy8zLwvV1qYNo2/FGRtbX8Q9Y4nUw+glH5wlm11/MZfceGKIFWIH7nlbh
         bARJmsVUW7Ax59SdNn6KeZFeO6iIQCgUhqeEiCxiBc0/IgyzS8sZA9W7+BCix03LQED5
         0vZw==
X-Forwarded-Encrypted: i=1; AL+hErG5Vyqj1Fagf5NYlZHMtzl5EVQ+4mTa2RmVCxkk7rv080FNTj/yMIAy2YaK04rspd1WmadPa3ZXYyZE@vger.kernel.org
X-Gm-Message-State: AB4q+uEeMTydAVsRrz9bJDueZynKf+HtMVRfLmlMHYD0U3Qjeqy6V+wR
	m0zGxAB8NUkGW1+cfZM0qEf6jd5KNcZPMwrlHM1p3QWXRVCFCaNjVNc=
X-Gm-Gg: AZFdTZcSX7+s161arZ6zKiGw8A6XL9IZ1W9ZFsw+acYYxOtXATqNZnvaAhvpSuTaumw
	KzYL2gTjQNZAAs+trnBN1Uz9gJq2HeJB1Cos9vI/snlh4Ted9sPK2eqJ0FgXHbJXKVEcHJdgdoc
	MhFBxICre6fiZyb9xb2Sv94extoxz1tui/PqL7iCaA68E5LwrTMkDIP/yEnat5tDtFjeJSL+hCg
	hZRSGPa38gSqPgufkPzSye3OkVfoX9StU+UBAb+OnAhllxJLMhroAB6t7kXv0pIuAuUm9rAQtCr
	MdYdBXNNHMaBX2XlF6mVL6KAvuUV/l902ipL0BkgkVpgZ8/uvHK+cSo6HYWJA4eRJroGNKY1JEq
	TYadlOkwNCVYNtpv8lVrPUVLvJSTxx4FO5Zom6Ho8LZWFU8/OybZMjWlZFBiS1BckWLxLUMzy1p
	NaDlIUehSerDZBZEujeneqyKvYM3wpJMXxlvIFmXy/PnBTgI5M/H3d4gmv0uUiNcUaZ+psyEQH6
	0lte/hpIFM1qssDyzH9XTiSEiFUvTyNWS/EK7bG4Ffg3wBpJgggeMdJJzThwMlxAvVgN0p76d6P
	BCNwVdl+PF5hhAUUDxPX8O4ANFIGgChYaqdf4GyCXUOZQcQmxVFxCA4hStKeDg==
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id 5a478bee46e88-3875219719emr3538675eec.27.1796413409302;
        Fri, 04 Dec 2026 11:43:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm15679300eec.18.2026.12.04.11.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:43:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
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
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pm@vger.kernel.org,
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
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
Date: Fri,  4 Dec 2026 14:43:13 -0500
Message-ID: <20261204194313.2874-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
References: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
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

> This needs a key whitelist too, AS has read-sensitive keys.

If thats the case, i will just disable reading for AS, or if you can provide
the keys that are read-sensitive i can add a whitelist.

