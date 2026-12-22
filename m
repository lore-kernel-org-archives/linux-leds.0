Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955784;
	b=vSKRkAAh1FhRc6iLKFha4wCX7aqbPYyAftfIp2W+OkQYM5E6T31rrbnWPLPSwFEeTtSy
	 brvZ1xTx5gd/Diso1fs9hMsQCKNX3xVgWyKrTWML88j41oqXnzoJpELskr6cFcjZdKj8y
	 lOrkPt7HIIeguFWdNz71NHilTgt4es2CHvFDUWy0YHLhaiKBRFa90XG5ItFmvzKR6jitP
	 ZQWJbXDoENQlqeORPOCw9cv4fZKTil9prmzXXAy/GdLGFSSkiLGrob8Wh0SKUl2ogkCki
	 +lYfPmJhVYcNx9emUPFOCLsWFINLyZ8SkX000XEojPF6pO/VOyuPX7vJ5AAFtAO5jyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
	b=GSOvJwt1ii+G14CUbI5tiZRYzoWWemYCwRkPppqjUMjuILDGjxhXYMlkPrd7PJeHV3vz
	 GozayqqlTvDnMgITVh1T5uZD6D4WGJ0swbBQCj4tCZoxhFD7amhp2y8cIeAaE1k+/JsES
	 ZyszIPu5h/p2sQBM156KzgADA1Iqdg8CSX+CvOhYidc6ERfiRZkXvJglngKMelUxNXBle
	 cgzSUalzkpHWYTzkN14KCvWoryjIa7b1eibOeTmA6NiYAHKFXqNgxZ2S5jeFQ12D7n7Gc
	 a3zYDf2CBKHrNu5nR2bvSIo6j79vQ8bpYf1wj9xfAuxFBlkgDQZMC7/+M0JkCbKBwbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEYxgO3y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107DE606A333
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 16:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 107DE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEYxgO3y
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so326432eaf.1
        for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 08:09:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955783; cv=none;
        d=google.com; s=arc-20260327;
        b=qztpCx07T5T34xmo6vZyL9vJIaIlDKsmyCm/3dTaTMXWXRM/CAu4Hu4wlm4DQjqGQj
         NHluA54cTyV7YPNJ5vomMq94wwRN7FtMyNpG2pe4Zpz8DLzRQxBztTjW6WM5j5KuLve8
         qjqlZVmLVdEja59hu+5oMeBbSmJe3nU9AG2i1HcB68D69yEeNn65WgwdI7vUo2dpkM2Z
         noX6YITrX1cMu5ee3o2FF/Gexh912RTf5dHniW3bqxRZl6EydrpodEdeDAyShgHONLPg
         iI+s/ICh2AGRecEhBVphPuHnVVExbQXBHda7BwMSQ+oEvkB3qZFKbGE8OJ0wlqiq6vCt
         2UUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        fh=M6RxZ/L+Pxud2iw42rXGK2iSwDaNDqz3FeS8AgkZBKQ=;
        b=rXMTLMnM/IxfH4ZIBHNpBTOok+bWh8B0pfHGU6/ERM6cOqQ6qK7xfUk76vg9XfF6gw
         geuPKIrQrwdSRXlWKg96GqY7RMuQ0itcUy0Hu6Y+v91kmvUyATjneFwyZlyAEKXbwn2D
         mYOQ2yFtcv9lsqzhW3gPOBl1EcicYjO+L8tp8XSP6+cWcfcQF/POhmAEbzD8Ti1LBE4A
         /WCucAA+7xfmEvASfFEJpTnD/QuHY7+BfO7HWVXIDhyk0XW5xyNeYkmS3eUMT2Ya35IS
         UwwKfSaISZNcMmG5Du2dbwfCRZ3mjLLgXhAHUxQMD1dRJAjpLAE4OCw3gS44ryKIvGMi
         wJlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955783; x=1798560583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        b=cEYxgO3yvEH5YTA8qDNGPM/k6zf2v+LMYItQXnlNDvin52Bk1pQhyg01HJ/gLb2LMd
         ERFcYsG3upRdhzdugt7snRsX7KDT/qYdOViYkcvxfuWmt4sgQXNhxRBXeBhsyu/3aTg+
         tv1va1L5wxOdvTgEZxL+s+WPYlLSw8aNxXSm4ORieVYTFzW/DD0CHgZ3DecFJXFjKw0i
         Ya5O3OuRwBo8BCjzVAzV+14MqnuCaFOVONM+WpaSIa2QGYxmo/okWDMEWSPLbZeU+lvL
         sK0uOfgnzf2fVYe+tCqstTtiRtoWb/ncfgp5XPnA0K1Bg4neOiUzAtfQlwGht9LOBXkr
         XZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955783; x=1798560583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        b=xryIJQyhYRqvrziCDwcGRg032FcE5+L+L4jSySTTOpjkObnyUNFIfo6D5eCTBpEQ4b
         dKkQmAgxHVyji7Xkl26bFGZPgTTwkOcwsmgr30yGLXy9anJHet+22gS+jzIqb6YQiRlN
         DlKMTpV8LAZBdXLmnVmS88waalpXcl5DPel3pS9klzTf22kd2Wl9Qt2TFaUupcc1A97b
         YNKHDOzXuUUxjHCn2G+eSTJlrlIFkuRZzL8VnjHY3F7MGeXKB8uFE22ez77QCcbqvVsv
         H11VnORPDWTfPPmVGTeYiTqdm/AQFhZnvZDvhsXLvVCDj/hwEAGGtN9Bj5iS3Rx895o8
         Mc7Q==
X-Forwarded-Encrypted: i=1; AL+hErGH1HBifv0sM88Nxi6UNQDxfDn7iahFEWG7+rjfcwfhutLJIRQ422B6B4b443DlcvZLU1R2D0W0VMuW@vger.kernel.org
X-Gm-Message-State: AB4q+uH08PMik9vlL534VwzZrFmqtINooCoK4vrXZcUkW2BARI7nM77S
	NHavwNMBclZjTaONJ5QgjIF3SZ6NbokE9hG7HYKcIxKtmiZInojjrBl4xd0s//p+S7JePyl3Ws8
	hCxYKvlcq1kLfyFwCHXXeGWCrRMNejzE=
X-Gm-Gg: AZFdTZfOqvgaK2M/YBbHuTKISF2Edi21IX+oX9VbNUYND1wK3kNLNx1KC69v88O1DUy
	aJqbBxJgEi0qNtNO8qcK4KzQDF17p9zs/BPhTz4jp8aDL0SfQ9IJnfDzNpYfRWTc+FDfNLCQEst
	4UxZyXdTJgOiKanEHLZM7P8X/xmdeEijgW8CzWiKCAJRjRn4yHNRF/narIZkpCngcqUWUbWLIhG
	QxfyM+iN4F1kLhbVb0lfoGynKNmdtZysbexf2SyhPl8G3ZA8Unpgr0r962x1EaiLsOs31wnVjN/
	kEobUvCM3PicKNuMCeXp9WrQailVmV5N5gCdogE8TwoZT/1v6UZdNa+w9zfTg6jXZDY7egYjTyS
	RWpZ2+oX2eRuZsHrrX7MacIxiL/1wktSJZbiCyfE/OmToB4h7oY6Tjoic8A==
X-Received: by 2002:a05:6820:6ac3:b0:71a:fcbf:2473 with SMTP id
 006d021491bc7-73ac505d851mr1859792eaf.40.1797955783090; Tue, 22 Dec 2026
 08:09:43 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:42 -0800
In-Reply-To: <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
	 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com> <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:42 -0800
X-Gm-Features: Aa3M54qkL5kwtALx36kuS4hY1UOr1W_4jV9ofooh2WW6nFXJoYMffSPTf8INfsU
Message-ID: <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: andre.draszik@linaro.org
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org, 
	broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

> are you sure you don't want interrupts?

The chip does have an interrupt. The Samsung driver maps one source,
IRLED_END, to INT1 bit 5 [1]. The regulator driver doesn't use that
event. The binding describes the interrupt line, but the only child
I register in this series is the regulator.

I'd leave the line unrequested until there's a consumer for the LED
event. In particular, the parent shouldn't disable the line during
suspend when it hasn't registered an IRQ chip.

In my held local v5 draft INT1 (0x01) is marked precious in
s2mpb02_regmap_config so incidental reads don't clear pending status.
I haven't written INT1M (0x02) yet because its reset default and
interaction with the flash LED block haven't been tested on hardware;
would you prefer masking INT1M at probe until an LED child is added?

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob=
/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/mfd/s2mpb02-irq.c#L41-L43

Best regards,
Jiang Tianyou
