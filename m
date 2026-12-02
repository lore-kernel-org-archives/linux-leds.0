Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223832;
	b=EhusXQ+KIcM18RqtUXQHZfyIjnCk2xKh21xzopLZAnSoJHE607u5rdFEMuZnUCsYwVs6
	 9U0nsAYG7h6SfwZX84BliIPZgNRu0H3OkC9pDIiSz4TpbQM2qjwXbhfdfq3qIwchvSTjK
	 FzbznNCn9uRByLoRkqinT0hunacRdXqLiw8gHox/ciG3a2aIDN5bvfOS2T2BRvtjfZfgn
	 /nuHJiX59InDzgGr/QA316jRJkAxOWwGUXp2o//qZPMJjnmCAUF2C8dQ5BH52Ioap9nP1
	 2rWCPRcQ5807+zISy9Rznq1uMv/KyUFtSK/AjjClPAH58WyRZ8806LCp5DotSAu+kLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223832;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=wuqNtYgJ8bCJ25Kb1Cx1zXKtYI4c1dD7WGh3Fd0Yt90=;
	b=M1O1IyPdBEsYljnfcyuaogJXE65OXYkwuvwlaLvdexQeYeWRha1ln0dNYPwE6gIU7XxD
	 4hZYq8ihjYfU/xJ5w/rq3b0f2LKDtR2wCVRIoDUs8PuiXIoPLqffhsBmUtoRNhHMf1WsS
	 5XOL8GaWl9lYa9cKwsXnHt2WUI+kzLyk9+q5n1r5WFc1fpW5dwDtQ3nVSnEE6/RBDLRhe
	 ULI60q/9GOWLyiyQz+Mr/a+fJEZikeVt5myxYpi0W9sxkPnMa59IVDY6CMWoicK7SbIsI
	 TGycpjktReu7XNUrXonRv9zmkv8U5xcPd2spgk/FwCfNkIkM1wOxKCxlbyWnq2+4F3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5U16toQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564F1606A31A;
	Wed,  2 Dec 2026 15:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5U16toQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAC1E1F00896;
	Wed,  2 Dec 2026 15:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223831;
	bh=wuqNtYgJ8bCJ25Kb1Cx1zXKtYI4c1dD7WGh3Fd0Yt90=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g5U16toQU3W8AdDsytc0vcCzRpdTodoc2LN2gjiYVB3H4NcW7wyO6xsFGr8Pah3z4
	 79uADI/zelfRJqXoRj4pE37klcWjhbd3IIDmeeJi5/7IQdtJfC0jxjP86dUn2MlLWJ
	 cfZ6lzvBSrPwQvSOS3JOrbG+JzHN6ikTwanVvUG5NXKxYb9kib3t1i7TjIk47C7yrf
	 tnXC6EB3rZUIAzPNdGZ961iNFgxBb4gIbyBnMhKbZA9HREbyoPSln2GHyOST7j43Iw
	 BDYeq2WicztPflIoX7n36tEkA+Nu5DRMaGJpnYko8xjbWD0GDoO+FWsETUcc8zaD1R
	 aNuuePKTji3kA==
Date: Wed, 2 Dec 2026 15:03:48 +0000
From: Lee Jones <lee@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 2/2] leds: lm3533: Support getting LED sources from DT
Message-ID: <20261202150348.GE43081@kernel.org>
References: <20261115084347.70592-1-clamor95@gmail.com>
 <20261115084347.70592-3-clamor95@gmail.com>
 <179510281165.63755.6096974058338821986@kernel.org>
 <CAPVz0n3abYU7BfjcXPb-tZOpw0UbsKS2WTVYqCZhrm_4biH3UA@mail.gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPVz0n3abYU7BfjcXPb-tZOpw0UbsKS2WTVYqCZhrm_4biH3UA@mail.gmail.com>

On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:
> чт, 26 лист. 2026 р. о 13:43 Lee Jones <lee@kernel.org> пише:
> >
> > On Sun, 15 Nov 2026, Svyatoslav Ryhel wrote:
> >
> > > Add support for the standard `led-sources` device tree property to
> > > configure the mapping between control banks and physical low-voltage LED
> > > (LVLED) outputs.
> > >
> > > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > > ---
> > >  drivers/leds/leds-lm3533.c | 57 ++++++++++++++++++++++++++++++++++++++
> > >  1 file changed, 57 insertions(+)
> > >
> > > diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
> > > index 7db1105bee5c2..ad8bc3751e3e5 100644
> > > --- a/drivers/leds/leds-lm3533.c
> > > +++ b/drivers/leds/leds-lm3533.c
> > > @@ -26,6 +26,14 @@
> > >  #define LM3533_ALS_CHANNEL_LV_MIN    1
> > >  #define LM3533_ALS_CHANNEL_LV_MAX    2
> > >
> > > +#define LM3533_REG_OUTPUT_CONF1                      0x10
> > > +#define   OUTPUT_CONF1_SHIFT                 2
> > > +#define   OUTPUT_LVLED_MASK                  0x3
> > > +#define   OUTPUT_CONF1_PREP(x)                       (((x) << OUTPUT_CONF1_SHIFT) & 0xff)
> > > +#define LM3533_REG_OUTPUT_CONF2                      0x11
> > > +#define   OUTPUT_CONF2_SHIFT                 6
> > > +#define   OUTPUT_CONF2_PREP(x)                       (((x) >> OUTPUT_CONF2_SHIFT) & 0xff)
> > > +
> > >  #define LM3533_REG_CTRLBANK_BCONF_BASE               0x1b
> > >  #define LM3533_REG_PATTERN_ENABLE            0x28
> > >  #define LM3533_REG_PATTERN_LOW_TIME_BASE     0x71
> > > @@ -54,6 +62,9 @@ struct lm3533_led {
> > >       u32 max_current;
> > >       u32 pwm;
> > >
> > > +     int num_leds;
> > > +     u32 leds[LM3533_LVCTRLBANK_MAX];
> >
> > Since LM3533_LVCTRLBANK_MAX is 5 (matching the maximum control bank ID)
> > and there are 4 low-voltage LEDs, shouldn't this array size and the
> > bounds checks below use LM3533_LVCTRLBANK_COUNT (4) instead?
> >
> 
> No, leds are referring to number of LVLED, and there are 5 of those.

Right, there are 5 LVLED outputs and 4 low-voltage control banks (C, D, E, F ==
IDs 2..5).  Using LM3533_LVCTRLBANK_MAX here is a bit misleading though since
that constant represents the highest control bank ID (5), not the LVLED output
count.  Could we define a dedicated LM3533_LVLED_COUNT (or similar) so the
distinction between control banks and physical LVLED outputs is clear?

> > Also, are 'num_leds' and 'leds' used anywhere after probe()?  If they
> > are only consumed by lm3533_led_setup(), could they live on the stack
> > instead of here?
> >
> 
> and in lm3533_led_setup() which means that I have to pass there leds,
> num_leds and lm3533_led itself

Why doesn't the 'led-sources' parsing live inside lm3533_led_setup() (or a small
helper called from probe()) where the stack array is directly consumed?  There
is no need to keep probe-only configuration data around in 'struct lm3533_led'
for the lifetime of the device.

> > >       bool have_als;
> > >  };
> > >
> > > @@ -622,8 +633,36 @@ static const struct attribute_group *lm3533_led_attribute_groups[] = {
> > >
> > >  static int lm3533_led_setup(struct lm3533_led *led)
> > >  {
> > > +     u32 output_cfg_shift = 0;
> > > +     u32 output_cfg_val = 0;
> > > +     u32 output_cfg_mask = 0;
> > >       int ret;
> > >
> > > +     for (int i = 0; i < led->num_leds; i++) {
> > > +             if (led->leds[i] >= LM3533_LVCTRLBANK_MAX)
> > > +                     continue;
> >
> > If an out-of-range source index is provided in DeviceTree, shouldn't we
> > fail probe() with -EINVAL rather than silently ignoring it?  Note that
> > with LM3533_LVCTRLBANK_MAX (5), an index of 4 would pass this check and
> > corrupt bits 4:5 (HVLED2) of LM3533_REG_OUTPUT_CONF2.
> >
> 
> How index 4 will corrupt bits 4:5?

Ignore the bit 4:5 part - as above, I had 4 LVLEDs in mind rather than 5 (LVLED5
sits at bits 3:2 of LM3533_REG_OUTPUT_CONF2, which is fine).

The main point still stands though: if the DT specifies an invalid source index
(>= 5), shouldn't we reject it and fail probe() with -EINVAL rather than
silently skipping it with 'continue'?

> > > +
> > > +             output_cfg_shift = led->leds[i] * 2;
> > > +             output_cfg_val |= led->id << output_cfg_shift;
> > > +             output_cfg_mask |= OUTPUT_LVLED_MASK << output_cfg_shift;
> > > +     }
> > > +
> > > +     if (led->num_leds) {
> > > +             /* LVLED1, LVLED2 and LVLED3 */
> > > +             ret = regmap_update_bits(led->regmap, LM3533_REG_OUTPUT_CONF1,
> > > +                                      OUTPUT_CONF1_PREP(output_cfg_mask),
> > > +                                      OUTPUT_CONF1_PREP(output_cfg_val));
> > > +             if (ret)
> > > +                     return ret;
> > > +
> > > +             /* LVLED4 and LVLED5 */
> > > +             ret = regmap_update_bits(led->regmap, LM3533_REG_OUTPUT_CONF2,
> > > +                                      OUTPUT_CONF2_PREP(output_cfg_mask),
> > > +                                      OUTPUT_CONF2_PREP(output_cfg_val));
> > > +             if (ret)
> > > +                     return ret;
> > > +     }
> > > +
> > >       ret = lm3533_ctrlbank_set_max_current(&led->cb, led->max_current);
> > >       if (ret)
> > >               return ret;
> > > @@ -690,6 +729,24 @@ static int lm3533_led_probe(struct platform_device *pdev)
> > >
> > >       device_property_read_u32(dev, "ti,pwm-config-mask", &led->pwm);
> > >
> > > +     /*
> > > +      * If led-sources property is not set then either this Control Bank uses
> > > +      * its default LVLED or is not linked to any LVLED at all.
> > > +      */
> > > +     led->num_leds = device_property_count_u32(dev, "led-sources");
> > > +     if (led->num_leds > LM3533_LVCTRLBANK_MAX)
> > > +             return dev_err_probe(dev, -EINVAL, "Number of LED sources exceeds max %d: %d\n",
> > > +                                  LM3533_LVCTRLBANK_MAX, led->num_leds);
> > > +
> > > +     if (led->num_leds < 0)
> > > +             led->num_leds = 0;
> > > +
> > > +     if (led->num_leds > 0) {
> > > +             ret = device_property_read_u32_array(dev, "led-sources", led->leds, led->num_leds);
> > > +             if (ret)
> > > +                     return dev_err_probe(dev, ret, "Failed to get led-sources\n");
> > > +     }
> > > +
> > >       ret = lm3533_led_setup(led);
> > >       if (ret)
> > >               return ret;
> > > --
> > > 2.53.0
> > >
> > >
> >
> > --
> > Lee Jones
> 

-- 
Lee Jones
