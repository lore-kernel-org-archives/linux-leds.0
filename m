Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460147;
	b=HyoxHmi8tk2wyJJULoglPqt93gukJIdsOzIHTIntjkLL6GKWr6UpNKyb6ypEgWQKrkng
	 lbRY13O5YJsumwjs/aMhgzqFte0JECF1k9u5rWVKsztbzY/NTBnmNaQL5zTzCavB5FtDp
	 Ir1ja+ovEA7AavMcxBtOE5Zw4vkTjcXR7dYoTOeAbb4UFGoiKZS/+Y0Quk404fZlQddra
	 oyJvcmREpzim7Pm3EkwWEXRebFAzBJrYqTk4/p6Og3OxynGwLJLnyaCshRNxidXTPC4RB
	 KGntAxFcZpteYbitBS/TAKCMLrBRtcOaJcHIgcSMvctBZN7LqXLL0fXGR+5m/1/WIGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
	b=f/oEEuN6WbTfFmRsDNWEih9AQwIOv8Oc/EEKLOKB+hpiBI6wUoBl71csy6QSYvKL++bU
	 hci/3vEv5j1IknGrzI1rmyELq5R8vKc6HvVH2rKrK2v4SWrQOa2+I2yCew20DFRpr1jWc
	 iOLFCx2/GFNxxbpWX8v6XbsupJeIaIWyh3enz0LyKgulHyzF7SQ/kQZXp1VQhVfmRa7Sa
	 Ad9R67W4IpYnNcRFl2XVAjatUc7Kp0BWVV/ToV3E4/EBghU3IpHG5YibxFQXb/k2gL29j
	 8CgjN3wyXtj6IcDXz4/qsnT/VEVR93O0P6iM+UZfBFxGwcl96diIrxBZncensBONufQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irAOqVN6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB259606A32F
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB259606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irAOqVN6
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so4410111a12.1
        for <linux-leds@vger.kernel.org>; Sat, 05 Dec 2026 00:42:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460145; cv=none;
        d=google.com; s=arc-20260327;
        b=JMjTeiXKnNuYZYRy/WnJhpkGYjthM1qiQf31uEbRnrQmTMveM5908MPhQVlGtP9EqS
         8wyIpMz8dPWTm0pi02SodK4+J0A6TcVLDluIRysXVBKxLxKMpSybVKOfQ0mwj1juaqec
         ZWfr9RZrHbnZP6wX6CQEbrwKKdKHDj/uNNSvvKes7YyO7OLmm3vP7DRgHEpr78QkjgH7
         moDhiOJ94SfaBYREycKMOCCyr8jWk1B/MtrZgmARvaURUGLJPWCWxs73c1qwjDzFfPwj
         lNpvv6TWe0fmUuXZatlIsoj3nw17+5DsmR8fPVp9rMMfiEFty10M775zYM7rfn33nXwo
         Bocw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
        fh=CQiXUpRppPPmCuAwpdoVYRkEAm35eyTFvErH3LviIAE=;
        b=C6vl7jWOErlPesAsJAgJ/S9ZJNTY6R0tcRuIOfN6Jcfcl14Epik4gnoyIbVN+D21iS
         4a6gKSRMwdPPW7OT8Rx6ZpMH/rc33OgfZe/P5SM6X7W2zivkr5rSJ0yRILLgHIMqf7Yc
         49pC5iUQecT3rK5dXx/NUZXrJEFD0YFNm9q7FWzWLtONV365eKSqP7S2nRuLqpdLgl3f
         BByV8ypgCg4NPtQECxpJzJ9zA+29XwwmnVNKCI/doIV8omHKHP7YTLqDP2UzmrJJsnp4
         XJaa0R4a6qSpGMlStCbYUSB/c4BCl8RcsO/eL2ETzSDNN6btsODHW8n/qcirPEhZ4R3Q
         J04A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460145; x=1797064945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
        b=irAOqVN6nppnZEm+9nimnZF6KeCn+Yrx0aNDNfu6azbBd1oZwvFQxjfT8JNRsYoRbT
         Wie4iWChy5feUdsjX2VmeevjmmVjCpljK4fL3DkCeL4qsKlFGYwBFFc3pK2JV9vxbUrn
         F/HzRa4DlryP77lf4QNYWiaxhwKh9T9jmsjCWlo0Wr9HHubFlaNvW1K57uIlQpzsrTbI
         MM0uk20qp3cqyNZzJAgaF90yRbzPi98ccCUIwcbIOIrbZt2GcHwK/Dn2pBMYSIcZKAWa
         h9AoJbEDe9YjZdxM710DxmeM/cMpasovItJhyWD19eAoAQrcN0W4t/AjMXlkkeMY6iG/
         nS6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460145; x=1797064945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIm8miElURUWXhYfuc/nIbU/JGeW3KjYJDBSDeGEgZY=;
        b=2CXTbplgdu39ck4MDs+WmZGejmvOwBBbL5pjZ3n8LnAmxrbH2mCFNkkc7HRXW03sWS
         Fe+Wv0P5svGPYOr006aAJ4uXUV7ryvgEFSrFkECXLxSCATntmZcO867BEpUCIFAWPWID
         QVZJrR1h8io8tQYHQRJF1ehsk4vHNTLjYRaiZWCVEkn3cZUP4LeuyBm59UTczz+VY9uR
         yDjM+jG9EIpSySgJ+lQFx2CEUdeR5SOBAwOdcXIFqnx3ahkeQy9P4d0rQXBWANODthVJ
         81hgrf4+0lf3i9C8rMtsQU8Pz1uz2uQRsk2gyrLPMoyneHl+6y7kk+K/iriuS2qs1vX2
         rKIg==
X-Forwarded-Encrypted: i=1; AL+hErGFAOFkfX53a/5Dm/AF1sP718oSiz99WplG2ifKHo9vcJ1IvJ9h4H1wFUmaPdjqoGcTEfWNjx78Nt+1@vger.kernel.org
X-Gm-Message-State: AB4q+uE8661FqsEwZOioNGXVTQfHlHXegggoiBLzbiq8oDg/yxwifmf0
	FJpOcnB9g5BW/azFwEdqDa9HUdI64yaKRovkckddk+vcJOuH6Yc3sAejQX6GTSmufVGXRVMwjYC
	sCHTpNSm4vsy4zlo0Ta/bCdbm2zsthnE=
X-Gm-Gg: AZFdTZczb33Xl1PinYLARLrZnCOxX6ZnUQWN40pSvIW6cY5OoT9O5OPx7OdEYU0tW7Q
	ZPVJFEOB9yMHGs8fU02TRfQBg9c/7DwJr8yuJy63//V3zRah9vn8wTsaikPhjPVD3Hjj3wCvll5
	mHl+KO3Lv9zIRz1vvLrW/nJOAEhbjWWJRqjB/RlrcjIvK/wjOKzWbFga1egRs+dy4OeBYzCJSop
	i7AisOg6Ev2Fgt52+EM9q5Et190uU8ZCwlfBNLIJVWnm3LBx4x90ZD7af4wVvqGF30DPmISXOc/
	mKmdrbKzFK8yF/GIyuaMW3M5QY80z+Odi94ckB76SJtD8BTCTHTJ7JAGr9dQZdSCi7Fn4OV6aeU
	HH2N5o79HbSTSBHcpjpCpQ/CQYl5nzj2eKSjWl2E=
X-Received: by 2002:aa7:d7ca:0:b0:6a9:8863:ada4 with SMTP id
 4fb4d7f45d1cf-6bc9c465f10mr3706945a12.3.1796460145212; Sat, 05 Dec 2026
 00:42:25 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
 <20261204081448.3199171-3-a.shimko.dev@gmail.com> <sashiko-outbox-251259@kernel.org>
In-Reply-To: <sashiko-outbox-251259@kernel.org>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Sat, 5 Dec 2026 11:42:14 +0300
X-Gm-Features: Aa3M54pmgcoHTd4qYXxEkbSDT_q0Wkor5HE1KTh2X8lJqA_d0jb7NkS9Ie6NPAQ
Message-ID: <CAOPX745rzf=gQ4bw1XYebzenMe1JHoSbCEE_ZFTgjGRVg11a4A@mail.gmail.com>
Subject: Re: [PATCH net-next v9 2/2] net: phy: dap8211r: add PHY LED control support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:15=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] net: phy: dap8211r: dap8211r_led_hw_control_get() ignores LED
>   force mode
> --
>
> commit 85921fb87a4aee5097a4e8dcd4ee62712d18ce09
> Author: Artem Shimko <a.shimko.dev@gmail.com>
>
> net: phy: dap8211r: add PHY LED control support
>
> This commit adds brightness and hardware-controlled netdev trigger LED
> support for the DAP8211R PHY, along with a dap8211r_write_ext() helper.
>
> > diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
> > index 1fe20efd394d7..c6d18312c8c34 100644
> > --- a/drivers/net/phy/dap8211r.c
> > +++ b/drivers/net/phy/dap8211r.c
>
> [ ... ]
>
> > +static int dap8211r_led_hw_control_get(struct phy_device *phydev, u8 i=
ndex, unsigned long *rules)
> > +{
> > +     u16 led_reg;
> > +     int led_mode =3D 0;
> > +
> > +     switch (index) {
> > +     case DAP8211R_LED_ID_0 ... DAP8211R_LED_ID_2:
> > +             led_reg =3D DAP8211R_LED_0_CON + index;
> > +             break;
> > +     default:
> > +             return -EINVAL;
> > +     }
> > +
> > +     led_mode =3D dap8211r_read_ext(phydev, led_reg);
> > +     if (led_mode < 0)
> > +             return led_mode;
> > +
> > +     if (led_mode & ~DAP8211R_LED_SUPPORTED_MASK)
> > +             return -EOPNOTSUPP;
>
> [Severity: Medium]
> Should dap8211r_led_hw_control_get() check DAP8211R_LED_FORCE_EN(index) i=
n
> DAP8211R_LED_COMCON and return -EOPNOTSUPP when force mode is active?
>
> When force mode is enabled, the PHY drives the LED from DAP8211R_LED_COMC=
ON
> rather than led_reg.  If an LED is forced on via brightness and the netde=
v
> trigger is then activated, netdev_trig_activate() gets 0 with empty rules
> and reports hardware offload in sysfs while the LED stays forced on.

In practice, activating the `netdev` trigger is followed by configuring
at least one rule (such as `link`, `tx` or `rx`), which invokes
dap8211r_led_hw_control_set() and clears DAP8211R_LED_FORCE_EN(index).
So I would prefer to keep v9 as-is.
