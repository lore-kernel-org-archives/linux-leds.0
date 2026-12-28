Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479091;
	b=u8lFHcQpcP1Kt7p853XKVDD+JTKlLMvEd+ICsLj+EVknfqO0BFyQAj48af0ohwXrl9Fd
	 vv0b/9WLgtnMzlz0IgFH2cZPdTKKe1n+nQpOnMunuZp6vwAx6rDq/6Glr+p5OKK8ApevT
	 2AON7EAQZF6evMbypVbRApJ6TKI5gt4VhxasmqaKOeA+HNit4wcjFSdqMrZNvlI8ZZptp
	 1NNRq5a4x0XZLE8KdM5YhYRShTXkBA6C4EHx1I5SqusJasCY9nSGJFbuGY9SjTneHiI8A
	 5UuSZXwDWFhO7YQkEr2ESx5rBRZXB91jzoSidbbR2zeOJNmVEBus7NLTi1vCUG3FlHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
	b=gJs66cnyqjIupPcma6ntfOIufrQ5m1mD2jJUoGa0ix+RUl018IE4U3GHb8AlGUlG5wWK
	 Bnqg0z1GtuZXGslaSDVjWNQHNthiJV7uleg4RY0x+KFCiUkntTHZwIi0ML0/KUnpZWfRE
	 CaTD1VIp85u4tcWJZ9zALXxrOtEvS8hv5Lbyqfns/YXhS6z81p0dKq2nRQximLtI05wf6
	 SMzd4k18teADBrSpqB9VPx66dHoGEX1SeGl8cQ+hp1dNDxEGPoBj+HydOGsgkDZ7/NaQr
	 oeSRqoeR16lgOVN1KeQIzz4PUuuCbyT6BHeytY7FdzHB9NSS15YfbD1utb2665H9CSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJyZQjwS;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD41606A31F
	for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 17:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJyZQjwS
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso4078561f8f.0
        for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 09:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479090; x=1799083890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
        b=AJyZQjwS2n8x0DWFi0EqKjdBlV7CiImjTfFYF8cUMD1WHuPSJe0uYbPTkw9RbtAjkV
         Rs1iR2lefQtTJ6hX6UpXQQgdTNJGKkou6syqMs7zIWBWXh3ezIQgYzADz8zioE1mklIn
         QMtd7t9N8Yyh+AbWftLTSG8To9DiCBZUcD+bZqhoV70oZURsCefa+Pp/e8rjvIYMR0h/
         IMocoWZqrlqmRYlJNWS1ZssrJRjer0f7YypZboDxDW3e2kgeX0N1Yue+BY3M8u6tJzaN
         iYktoal864KmeKzuSBVqatZBbEDKYpoK1mUX8vi7Psdrg0i3Lw/Yu1eabnkjDoVLkWEa
         6XXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479090; x=1799083890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
        b=veDNTHf+tj7AhYhpvdfoT46xtyMv+a4demSbuW0wRHFbdsORad3c5OHctsxwAZHJ2L
         5j2gh85Q2R/iQCljDdEjQiQ7X6xr6sp3jAfk3VvkKpHV5En8StjPYB+jUbApOWB89Bzi
         X8E6PxUdF8yFMEaJoKd2yzftXk1M3VgHY2WXqxxnMt4L+W8A2XinZ+CCkJ8rqy/XWSxn
         oc5xmPhy3oRuOcCPNugcjmSzcenrjVwxIRvRyWLqNExzNjmIeVDU/3jOpAim1n4KG+dS
         Q2GcfV3OSbmzKw4mauAzGe0ilASdHnZuKC1GsJUYjJlQ1EAJcobFzvAz9EQFWNo2skcZ
         AH9g==
X-Forwarded-Encrypted: i=1; AL+hErGOytbTa6xMvJNCAjYe1v6fmpjUmF9wKU0DWc4C3U/k8K9WPR9TlLS/j4NPh7vvvzohhLMeKNfZXt7g@vger.kernel.org
X-Gm-Message-State: AB4q+uFbvOfNyOFbZ+nlHxF965KjeTrMiLRpOdwGDwsLAbU+pY/UeMcN
	bZp0aJfH//ELLOFlUOqMtBjVnc84qanzgtLwL/XkgQyl/2aptJC2KBtX
X-Gm-Gg: AZFdTZdRF4+sBHjCWoDAUnRPDRHyEQfcokNrIeHPKo78Ckmd3eZVusKYQ1bCzL/DEYP
	QnYnxUoKG4KTzUzCroWRTEd720jIv4UTwWC8Kt9oSFgqDGsm/B14zIOUWulMg1/0fLww1vPHJPJ
	f1LJnlGtIB9W0JOpTsHv0FD4gRHkOzx2dBNfyqbxBDNxyHegFfpyseToDVc0COx5DL6c3y90TVP
	eonSEQFpY2LqQVL3JV9V0sP7yL3gvZDegY1GOVud188OTeiZtPLZt7AZWiNbecZRhqcIVin1Bmk
	hY9mARc1TXYiv+7jSbT7QDceBSqGxgRnikpnTYdc/t046peLWf0FBxEqUA4dhdONlIrgBncdIN+
	Qh9jvgTBLdJIzejnaooDM1M6EGaSjOiLJ8IqGS7EGX9MkSuPqGUe/GfjkQomu3u5bRsrl3n0QZk
	ASi9r9g1ud/k/vpN8+4FlVmSXn28srM8B+7p2bpcKgpsW716JTpcWtALvaS3O81lg8XZoyg0gNU
	si5TAp58hz8699ciRNzkpMbcjPcSN88HSREgbInAw8p78i2GJ4Eex9uVA7immeR6FlJunyVq9tF
	IY7Cb9otn7VXRkyAioWEfH2sSAUkG5wxwP/RoNB2P6lXWABbJTDDHEbKTLQSzTZqrItAdZn7XWy
	xrA5sw+oQT6DVqxJtTrw9//vm+iM4fGmi7TV3+EK93SaB2eeYhcyTxvpJ9YuikhmADRzHDYgRCF
	jSAsf3QuAbWsWplSC28IlxFGJz
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr19643931f8f.57.1798479089598;
        Mon, 28 Dec 2026 09:31:29 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm59282957f8f.58.2026.12.28.09.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:31:29 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: krzk@kernel.org
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp
Date: Mon, 28 Dec 2026 18:31:25 +0100
Message-ID: <20261228173125.55896-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
References: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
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

On Wed, Dec 09, 2026 at 10:30:07AM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 05, 2026 at 01:51:13AM +0100, Luka Panio wrote:
>> Replace awinic,iled-max-microamp with generic led-max-microamp.
>> awinic,iled-max-microamp is kep as deprecated for existing device trees.
>
> typo: kept
>
> Also, please explain why, e.g. you unify it with other bindings or
> future bindings.

Will fix both in v3. The reason is the one you gave on v1: the vendor
property duplicates the standard led-max-microamp from leds/common.yaml.

Thanks,
Luka
