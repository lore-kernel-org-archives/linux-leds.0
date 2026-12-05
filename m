Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460975;
	b=nymBTcQntPvD49RwxbMPp1gyrAa0D9MGlWsmtygLD+IQUJEJ2rgHN2B5fZlTgu5O3YW9
	 +6/1TATTmob2kVECOsHjoGA3IluSHMy0CutjIHDSHuKMwV6rS2YeOxi2sHbScutYvl5+4
	 C9RvuJvsQgsVYmq4h/UYgi2QgDVEdw1bKVC4EQkw3I5Er3D/jdGPAaAP8H2ijXUBlOxhh
	 ddrGFvDaiTcUYtDPwRQhh53QaFKtsIpviZC8156xB63ixvkmdzPfh/ERxV3vElEDX+tGc
	 Dg91MxZQpLQYO9JvIojoPyqvI8outaxiTnOdVxjMrd9/m2DWUIr+kWSp6nM4huxNieg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zs4EEzYmll6v5r2Qx6B7TJ9R3L2OVnSPt6aRmNgMLIY=;
	b=iGJEgEJRDkwqEpR533O2Y1RhTD/qkAPlfiY13Cj8OGtW+YJXrpcNtUK0Z1xk1r/frCUx
	 53xpLpn6Eo/qt49VOEO7zBbYZzcXp/tCPMh4xdYBNnn0PWad7FgS9sm7RUtMuLGaOOW8y
	 LFzo5MG12HpAwIqLD04avv1tNjLwODkN7gKoZn5Qqs+WSvrpiSKdK+XE8FHAzBnUTyNlN
	 I6mXrCEAGmbUXE8ylOCb9jnOF3YdJe6gUpzp7z8XMN9yKb8AufcXKiBXybQjVboU2k0HQ
	 Yz1YZPqhAE3kgFaAAS/v5rGrLZuz644vyE9dbU9+uJMOaQD2G+gdIyjDoURzlnQfnwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RAZZ4/Qr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CA7606A332
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 08:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CA7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAZZ4/Qr
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5273da69b9so150794766b.0
        for <linux-leds@vger.kernel.org>; Sat, 05 Dec 2026 00:56:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460973; cv=none;
        d=google.com; s=arc-20260327;
        b=UX57f+om5EA5mfdq/xd97QcKZWlRBwxtBenMW3n2vY2I6hVf5hehL1EiTq53eiHnUL
         CZclaoePpcSAsOI9khreFWSe810tgawEmKbeZvtIBQxkFn/PPctamNOcYEvVWtPmhg1j
         5BQOrGyKWlP7LmqAqqdml7Ro0F+e21/5e5ke8qFcQ66XEFjclXA1uGeMN0O1lL2WXyR2
         wJcwnbfQROhduGaxn7ObUjL2WdXHcCC99+rGyKYaWsq5+NlB8b0r4XSGz0yQDz2mPlrw
         1SEaaDr/Qf77sVNoNd8nPUMlykb5Ck9m8xdL5/LowZ4LodSTFSHeRAdA+8fMpQdfFWF2
         JIxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zs4EEzYmll6v5r2Qx6B7TJ9R3L2OVnSPt6aRmNgMLIY=;
        fh=8Y3J+C9aai69xwWgN/rQMeu/v+00KD/92saWBiT/fj4=;
        b=GyApa0h8G6Je9HA4usmk1ANFPgvkHCZhh31H3/xrz5u/ircVz7gi/rRQMiyyGGP1ET
         w7v6gBn9TSeVdJ3BtrKOZqSS9gAiNUI1CQhe8blzjfjab95P5Q0i90xbtgtSDJXbWv5y
         NTuBmSjWLtS70ACpbCC59/tEpxwy9RwDmbf6i9fhNbLcQ9tuz8GVuHxXm2I2LlGdGfmf
         D4/tFJBdl9RRRXGMGfqA2ZaaGicKmINSh31UzeOWKnauPCLMHaH6KUb6kNlhTaLAMQlt
         VnTQapf3MEDpvQ7TcvvVEXZrtRfP3fIr0cJ8o/hsxpl+ctsoKDh09FEjV/vcGyM1kPUe
         0MaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460973; x=1797065773; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zs4EEzYmll6v5r2Qx6B7TJ9R3L2OVnSPt6aRmNgMLIY=;
        b=RAZZ4/QrwFpjPTYx2QEWrUC7EPVlSUjBfPBcoO+1y8HymGQaYw8TMrCt30M3oFg+G5
         Gpm3bn5N5AvkLeX1fDOQhRO3P4s9ag0W4SpwcC2YBpzMp/4pJWVIzwNgIo0RF3uezADQ
         kfgvBmSWYpjH03kX0gVVhV/ffMIfTrrPhFH+UD0TG4M/NpkSI+Z5vcxjOyxLVu2X4qIk
         YNkwn6GU+sZ1BhLl8UkaOEeR7+CMsWuh2mEgGWCCkctshlXMuprh9joBAkPSDvyPc9Im
         fEnHjO4eKeTawDqJ1FtPthRP+R9fCqbZrChXS3toQoWDN2j5kqcPhpu0lNCxCuqSulpx
         YBJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460973; x=1797065773;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zs4EEzYmll6v5r2Qx6B7TJ9R3L2OVnSPt6aRmNgMLIY=;
        b=BgED0FzmZ/n8UV5sYRFyByWbQg2kRlQf85Cx72cxt7vVBrLQALlU2+HjZWhbdxwh1M
         lUVUqU/i8ySKpNpTaOFBo7BkQYXa4XhTDEGxxtPF14KL9EHl+iqBuSPxw1Ux6w7Cavg2
         y73e+4RtTN8K/EgWmRSJ6RJDN9Ar1UmwlgHgmCYkbPM//iEyl/qk1mN/5KkKw6h4y5w9
         rGnMyogKU5hfO6S6DIpwF+67he9+Gy8vASfTq9CwOGwU5hV2rhvtv1aUhcfirmycXrMv
         baSJbVvhNDMlEJhBq9CAtFTn9aXXlmvkE/B/tVgqqUE8fuaJc3zL+WNKZBjYMsPAjtMO
         3sIw==
X-Forwarded-Encrypted: i=1; AL+hErHueRhKrKnWOuc2ftgQPjd+6IIVba1U/bGztZktHYcbs5uOSNNcmRi4IBOWICl1ubsenC3mntqElk8V@vger.kernel.org
X-Gm-Message-State: AB4q+uHWoWSwkSogMW+VI6XKXAf4VQoMHNEZkFPHUijXiGhTfcdyn+0M
	2+pWl1z0L5WVo6GeL+L/M3tNoK48odAYDr0RA2EkTuUcNFL12kb7qmb1AZCj11kFw9i/woPAF2i
	Esh0OSX1BJmGjTSOhCWlYSmu/zg3X7rY=
X-Gm-Gg: AZFdTZf5ZyoVzpeUkeffB/CdAtirm8twvxsjDcYCkhHxtYil83CYW7AbRhiodkBQSj+
	HCkN0A+MX3GmyoeLgHmks2t4+Qdt44hSzGU4thyc0EA4qlU2wQ6gzllWj+FX2SEMB4Igh/xCQfZ
	tSgdZipMC+DJ5lMxFmNiIBhQs+o32a97nl8v0sQFo/nqBxzMo04yxM3Qr4wE0KUZ7RTg1audwRt
	xM46+oST5YEwirF7EHK0B05G0SPJzKjC/Odk5FCoEw2GvIPc+TgIi8GE22ksZd5bxKQIQlnQsPM
	djzUKW86s32noepdbsRuOJtYXilBpRsYY4ZE0LEboPvuDlIz6TmlpHNLsBYvwm7HIIrS5Dpyexr
	ogxap/3zJkbS03TN1kwvso7+IzD3PFhu3kOOq5Q==
X-Received: by 2002:a17:906:4789:b0:c2d:bae5:27d9 with SMTP id
 a640c23a62f3a-c5262520b82mr318114066b.46.1796460973210; Sat, 05 Dec 2026
 00:56:13 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204081448.3199171-3-a.shimko.dev@gmail.com> <179646040477.3146.15286579704926683101@kernel.org>
In-Reply-To: <179646040477.3146.15286579704926683101@kernel.org>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Sat, 5 Dec 2026 11:56:02 +0300
X-Gm-Features: Aa3M54qVI5aE9qaoXO-3ffki7jbQ2qVl_xiuCtHiTNSxLcpM_wVBOPP6zaMnxB8
Message-ID: <CAOPX7471safL3bKM9Hx1FkeRG9gX-hYFi=skB95m3OYiA6E9Ag@mail.gmail.com>
Subject: Re: [PATCH net-next v9 2/2] net: phy: dap8211r: add PHY LED control support
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	maxime.chevallier@bootlin.com, pavel@ucw.cz, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:46=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] dap8211r_led_hw_control_get() (drivers/net/phy/dap8211r.c:343)
>   can return a set of hardware-control rules that the hardware is not=E2=
=80=A6
>
> --
>
> net: phy: dap8211r: add PHY LED control support
>
> This adds LED support for the three LEDs on the DAP8211R PHY. It adds a
> dap8211r_write_ext() helper and the led_brightness_set, led_hw_is_support=
ed,
> led_hw_control_set and led_hw_control_get callbacks. Brightness is driven
> through the force mode bits in LED_COMCON, and hardware control is driven
> through the per-LED LED_x_CON rule registers.
>
> > diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
> > index 1fe20efd394d7..c6d18312c8c34 100644
> > --- a/drivers/net/phy/dap8211r.c
> > +++ b/drivers/net/phy/dap8211r.c
>
> [ ... ]
>
> > @@ -114,6 +190,196 @@ static int dap8211r_modify_ext(struct phy_device =
*phydev, u16 reg, u16 mask, u16
> >       return ret;
> >  }
> >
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
>
> [Severity: Medium]
> Can this return rules that the hardware is not actually following?
>
> This function only reads LED_x_CON. It never checks FORCE_EN(index) in
> DAP8211R_LED_COMCON. So when the LED is in force mode, it still returns 0
> along with whatever LED_x_CON happens to hold.
>
> The led_hw_control_get description in include/linux/phy.h says the callba=
ck
> should "Set *@rules to how the HW is currently blinking" and return an er=
ror
> "if the current blinking cannot be represented in rules". The kernel-doc
> above this function also promises -EOPNOTSUPP for that case.
>
> netdev_trig_activate() trusts a 0 return:
>
> drivers/leds/trigger/ledtrig-netdev.c:netdev_trig_activate() {
>     ...
>                         trigger_data->hw_control =3D true;
>                         set_device_name(trigger_data, name, strlen(name))=
;
>
>                         rc =3D led_cdev->hw_control_get(led_cdev, &mode);
>                         if (!rc)
>                                 trigger_data->mode =3D mode;
>     ...
> }
>
> On this path, set_device_name() skips set_baseline_state(). That means
> hw_control_set() is never called and FORCE_EN is never cleared.
>
> This sequence looks like it would hit the problem:
>
>   echo none > trigger
>   echo 1 > brightness
>     dap8211r_led_brightness_set()
>       LED_x_CON =3D 0, FORCE_EN | FORCE_ON set
>   echo netdev > trigger   (PHY attached)
>     netdev_trig_activate()
>       hw_control_get() reads LED_x_CON =3D 0, returns 0 with mode =3D 0
>
> After that, the trigger reports hardware control with no rules, but the L=
ED
> stays forced on. This lasts until a later mode, device_name or netdev eve=
nt
> calls hw_control_set().
>
> The same thing would happen if firmware or a bootloader leaves FORCE_EN s=
et
> with non-zero LED_x_CON rules. Those rules would be reported as active wh=
ile
> the LED is forced.
>
> Would it make sense to also read DAP8211R_LED_COMCON here and return
> -EOPNOTSUPP when FORCE_EN(index) is set?
>
> A related question is what happens when only half of a two-register updat=
e
> succeeds. In dap8211r_led_hw_control_set():
>
>         ret =3D dap8211r_write_ext(phydev, led_reg, led_mode);
>         if (ret)
>                 return ret;
>
>         return dap8211r_modify_ext(phydev, DAP8211R_LED_COMCON,
>                                    DAP8211R_LED_FORCE_EN(index), 0);
>
> If the COMCON modify fails, the LED stays forced, but hw_control_get()
> reports the new rules. set_baseline_state() also ignores the return value
> of hw_control_set().
>
> In dap8211r_led_brightness_set(), LED_x_CON is zeroed before the COMCON
> modify. If that modify fails, the LED has lost its rules and is not in
> force mode either.
>
> Should either of these restore the first register when the second access
> fails?

ok

Checking DAP8211R_LED_FORCE_EN(index) in dap8211r_led_hw_control_get()
and retrning -EOPNOTSUPP when force mode is active makes complete
sense. I will add this check in v10.

Regarding rolling back the first MDIO write if the second access
fails: an MDIO error indicates a bus failure.

pw-bot: cr
