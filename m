Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323550;
	b=DVH1ZsSpRkNMhmyFFBh6O4eS20KyCoBQD/JWvf0TFR9SPOCRsqEo/Ebu5RsHKjdTycHH
	 e/BIEf+l1ZF9hKfplBoNQLjqmSSmHklAxhvIDhniK5b/A5XjDIP8fKS0FbnQzto6HrG5O
	 GCUSXkqaRAVee04pcZlpiE7P7qQ/pIj6Nj8Y3PxodUjnHxiF4kazdRBA9b7EwxIcskmVa
	 X2LMy7bruyz2euO0kQgVivlA4APNLH/sdmynRv0OjFi/0bn96HM/S6NYCX2pqv9p0eFl1
	 TVdw2JpmlmWI5dpm4Mg/o+Xshm15+q249TqJWcGTOcAqb6E0f2EQv8smoEOzTWGbSeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323550;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=p7XHEDiHcNwcd8CYM8lJzRMyPZxgAbji3XRve2PyzHw=;
	b=FJcfBh2MxWUmHX4uyB9sSolrL5YsFrycCIsF6igow0P+BN2TjPMVZlNmDjPmVke9c9nL
	 ChkC45UcFauq9tOaDLcZniG27P+qCdYbxr+iKn4KgJiOH/hArpM0DHC74nLeuprcaRbqu
	 aouJQNj5QJ83EdHouoFd1FUD5c6q9kEO+F0BoGGqU5tOOgia/w8M6C4tk6enY0Qt2zZQC
	 NYEZiqpI5D1YoyNd4MD/lJRhJk9tJMfZ05CsAxUOYWKP3f3xtwrBjvnhVxNTR0HtkAYQZ
	 3vFWYTY9hJdOCIMtR98zADuOpxdbcRcwE6vjhsVUOXenObCuLrUV9Kg7C+NEM2C4lZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=WyRrhcDB;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680FB606A322;
	Thu,  3 Dec 2026 18:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 680FB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=WyRrhcDB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=p7XHEDiHcNwcd8CYM8lJzRMyPZxgAbji3XRve2PyzHw=; t=1796323549; x=1797533149; 
	b=WyRrhcDBoo6cKOsZQ2wr7GWcgqnn9czYs9xGe4M/xjNjNHyEPAxTo2ULeiA9u2bkwuy2EMghYOq
	OgMes9tOJlR0OzD05diGLL+JCVJ1BGdyobYn91BdODbc/1GFFp4pOYjm04P2BZniLBRzRcLDlULh4
	4Xx0Z5DGE54kf08/rJ66jiGftvQaSA5aBzv3MDHh12MkQkCZmuchucn4CGZusp2Zpt95B88PJuQzj
	9/+s24sZAb9L2TTeUzbkNMvtLd9hlo/VF5iG0CzByBsQniyuMTr8c45bF5emGWCdF2bwT1m7yPr7N
	dG3kRtM31/AH2wKmvXucxaZBdNyb1u7f0fUg==;
Date: Thu, 3 Dec 2026 19:45:42 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, lee@kernel.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261203194542.2fa9b4d6@kemnade.info>
In-Reply-To: <sashiko-outbox-246704@kernel.org>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
	<20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
	<sashiko-outbox-246704@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 02 Dec 2026 23:10:58 +0000
sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] backlight: aw99703: default-brightness DT property ignored in
>   aw99703_probe()
> - [Medium] backlight: aw99703: regulator leak and state desync in
>   aw99703_set_brightness()
> - [Low] backlight: aw99703: unused struct aw99703_data fields and
>   TURNCFG macros
> --
> 
> commit 95c9396e9149f789acacb52aefc88017d878d71c
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> video: backlight: Add Awinic AW99703
> 
> This commit adds a backlight driver for the Awinic AW99703 supporting
> brightness control over I2C.
> 
> > diff --git a/drivers/video/backlight/aw99703.c b/drivers/video/backlight/aw99703.c
> > new file mode 100644
> > index 0000000000000..ef310bda74513
> > --- /dev/null
> > +++ b/drivers/video/backlight/aw99703.c  
> 
> [ ... ]
> 
> > +#define AW99703_REG_LEDLSB			0x06
> > +#define AW99703_REG_LEDMSB			0x07
> > +#define AW99703_REG_TURNCFG			0x09  
> 
> [ ... ]
> 
> > +/* TURNCFG:0x09 */
> > +#define AW99703_TURNCFG_ON_TIM_MASK		GENMASK(7, 4)
> > +#define AW99703_TURNCFG_OFF_TIM_MASK		GENMASK(3, 0)
> > +
> > +#define MAX_BRIGHTNESS		(2047)
> > +
> > +struct aw99703_data {
> > +	struct device *dev;
> > +	struct regmap *regmap;
> > +	struct regulator *vin;
> > +	unsigned int brightness;
> > +	bool enable;
> > +	u8 pwm_cfg;
> > +	u8 full_scale_current;
> > +	struct gpio_desc *hwen_gpio;
> > +	const char *label;
> > +	u8 ovp_level;
> > +	u8 ocp_level;
> > +	u8 channel_mask;
> > +	u8 map_type;
> > +	u8 inductor;
> > +
> > +	struct backlight_device *bl_dev;
> > +};  
> 
> [Severity: Low]
> This isn't a bug, but pwm_cfg, bl_dev, and the AW99703_REG_TURNCFG
> definitions are unused, and drvdata->brightness is only written in
> aw99703_set_brightness() to check whether brt_val is zero on the next
> line.
> 
> [ ... ]
> 
will drop them.

> > +static int aw99703_powerdown(struct aw99703_data *drvdata)
> > +{
> > +	int ret;
> > +
> > +	ret = gpiod_set_value_cansleep(drvdata->hwen_gpio, 0);
> > +	if (ret < 0)
> > +		return ret;
> > +
> > +	ret = regulator_disable(drvdata->vin);
> > +	if (ret < 0) {
> > +		gpiod_set_value_cansleep(drvdata->hwen_gpio, 1);
> > +		return ret;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +
> > +static int aw99703_set_brightness(struct aw99703_data *drvdata, int brt_val)
> > +{
> > +	int ret;
> > +
> > +	if (!drvdata->enable && brt_val > 0) {
> > +		ret = aw99703_powerup(drvdata);
> > +		if (ret < 0)
> > +			return ret;
> > +
> > +		ret = aw99703_backlight_init(drvdata);
> > +		if (ret < 0) {
> > +			aw99703_powerdown(drvdata);
> > +			return ret;
> > +		}
> > +
> > +		drvdata->enable = true;
> > +	}
> > +
> > +	if (brt_val > 0) {
> > +		ret = regmap_write(drvdata->regmap,
> > +				   AW99703_REG_LEDLSB,
> > +				   brt_val & 0x07);
> > +		if (ret < 0)
> > +			return ret;
> > +
> > +		ret = regmap_write(drvdata->regmap,
> > +				   AW99703_REG_LEDMSB,
> > +				   (brt_val >> 3) & 0xff);
> > +		if (ret < 0)
> > +			return ret;
> > +
> > +		ret = aw99703_set_work_mode(drvdata, AW99703_MODE_WORKMODE_BACKLIGHT);
> > +		if (ret < 0)
> > +			return ret;
> > +	} else if (drvdata->enable) {
> > +		ret = aw99703_set_work_mode(drvdata, AW99703_MODE_WORKMODE_STANDBY);
> > +		if (ret < 0)
> > +			return ret;
> > +	}
> > +
> > +	drvdata->brightness = brt_val;
> > +
> > +	if (drvdata->brightness == 0) {
> > +		if (drvdata->enable) {
> > +			/*
> > +			 * do not report error, the backlight is off with a bit
> > +			 * more power consumption, turning it back on together
> > +			 * with an error is probably even worse.
> > +			 */
> > +			ret = aw99703_powerdown(drvdata);
> > +			if (ret < 0)
> > +				return 0;
> > +		}
> > +		drvdata->enable = false;
> > +	}
> > +
> > +	return 0;
> > +}  
> 
> [Severity: Medium]
> Can error paths in aw99703_set_brightness() and aw99703_powerdown() leak
> the vin regulator enable count or leave drvdata->enable out of sync with
> the hardware?
> 
> When brt_val is 0 and aw99703_set_work_mode() fails over I2C,
> aw99703_set_brightness() returns before calling aw99703_powerdown().  If
> this happens during the devm cleanup callback aw99703_disable() on driver
> unbind, drvdata->vin is never disabled before devm releases it.

on removal I wlll probably better ignore I2C errors.

> 
> Similarly, during power-up, drvdata->enable is set to true before writing
> AW99703_REG_LEDLSB, AW99703_REG_LEDMSB, and AW99703_MODE_WORKMODE_BACKLIGHT;
> if any of those writes fails, the function returns with drvdata->vin
> enabled, hwen_gpio asserted, and drvdata->enable set to true.
> 
That is what's wanted. drvdata->enable matches the chip state (not the
backlight state).

> In aw99703_powerdown(), pulling hwen_gpio low resets the chip's internal
> registers.  If gpiod_set_value_cansleep() fails, regulator_disable() is
> skipped; if regulator_disable() fails, hwen_gpio is re-asserted high and
> aw99703_set_brightness() returns early before clearing drvdata->enable,
> so later brightness updates will skip aw99703_backlight_init() and drive
> an unconfigured chip.
> 
ok, another bool for initialized.

> [ ... ]
> 
> > +static int aw99703_probe(struct i2c_client *client)
> > +{  
> 
> [ ... ]
> 
> > +	props.type = BACKLIGHT_RAW;
> > +	props.scale = drvdata->map_type ? BACKLIGHT_SCALE_LINEAR :
> > +					  BACKLIGHT_SCALE_NON_LINEAR;
> > +	props.max_brightness = MAX_BRIGHTNESS;
> > +
> > +	ret = devm_add_action_or_reset(&client->dev, aw99703_disable, drvdata);
> > +	if (ret)
> > +		return ret;
> > +
> > +	bl_dev = devm_backlight_device_register(&client->dev,
> > +						drvdata->label,
> > +						&client->dev, drvdata,
> > +						&aw99703_bl_ops, &props);
> > +	if (IS_ERR(bl_dev))
> > +		return dev_err_probe(&client->dev, PTR_ERR(bl_dev),
> > +				     "Failed to register backlight!\n");
> > +
> > +	return 0;
> > +}  
> 
> [Severity: Medium]
> Should aw99703_get_dt_data() and aw99703_probe() apply the
> default-brightness and max-brightness properties from the DT binding and
> call backlight_update_status(bl_dev)?
> 
I just blindly assumed that these properties are handled by
the core. I will remove that ref to commen.

> The binding in Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> inherits common.yaml and uses default-brightness = <100> in its example,
> but the driver never parses default-brightness or max-brightness, leaves
> props.brightness at 0, and does not update the backlight status at probe
> time.
> 
Regards,
Andreas
