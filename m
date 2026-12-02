Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230238;
	b=YyPpOpCm/812b+OEoDcriQOBx74B+zwCB57IfM5p49+260fdf5vGXXV6hpOkBD8Y5Kmz
	 dcj41XpHmErxJgb5iSk/tgbBQ11Bd3mXi9OgOKtL66HYrHZ48jXgQb1T8LKqq3hY+t/4u
	 h/+UfBK4qsnVuiRO8VcUaKI3PnVrdDWe83gpW3fidarK/CRu9SaA/tY3WmzLspSDE2cFf
	 q24E2Hcme8/Af8SknVtT0Hk0Y5l2/u5aWEsYDJ47OUbOsQ+0gELhvqOOhH5YN4VZ2QJPg
	 Ibq3U5mPglqwaCprmiElyWQVkQC7nZWsbI8LxNBcKb8w2yakBm0Yti9ZUi/zZGakdwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230238;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=3up3qPRpRShHIibHGbwZoExlQW/R98LloUSGEdJGWAU=;
	b=PeNNYKoJh+SGSA8jXPdmcW2PF2Ezg4UJ0wKx6XE1LebHSd/oTLrI70PtTq1c268SZwco
	 ws+D/59klxhDnWvXtJoyOT85iwAhV9X6yw5O8TNwedXMTuPLgnAnS7hXgEvrWMhRymvqH
	 9YpZn3BTPEAa70cKOoTDMEv/vjG8EyfQ+KGO0gEprbvNlHVVMykYulMKqjooMDF/a2J2N
	 oLgY/qw+BFHxsoznMOJdl2qau0pW1dh6EuHhUH0Bi9OINpN1CEnGTxpQWwRRl+m+kMkCQ
	 WyyIBB8RKynv60AYGDzxVO2ZeQOivWaaM6o667SX5mJJiTlOQPz05N07xmFP0d13zGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctxqtumc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FAE606A339;
	Wed,  2 Dec 2026 16:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctxqtumc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CE961F0089A;
	Wed,  2 Dec 2026 16:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230238;
	bh=3up3qPRpRShHIibHGbwZoExlQW/R98LloUSGEdJGWAU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ctxqtumcGm1Y2SIXL08LK/vX5e2Jjw4tqqOMPRHR629G8jcGTCNXdJVb5pzVcSSAf
	 w0FLQ3H/VFaGEhqDUcsxJw4qznmdfQjPfBnLebGnnc3zvpWOVdDonyryPm8IWLkkwn
	 CvjJ/w5cigAHVqiSmMZSSPQyRHYsWhibbOV2aQ3Zz13nnCId8y+esBOvyM/A0FZIqr
	 6otke5zpW8lEpKODHWYZfQN6KYVY71jU12lJ9rIiD6/xIIUtbjt8DT3bGNRaChNGnU
	 DzSeOQJ+cM0X+5Yvk5tqNT3RtwMlsmwgc6cqmYswyFwVImgn4GIKHM9aKXVF/XrEqE
	 94tDFheJ/1QBg==
Date: Wed, 2 Dec 2026 16:50:32 +0000
From: Lee Jones <lee@kernel.org>
To: sajattack@postmarketos.org
Cc: Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Nikita Travkin <nikitos.tr@gmail.com>,
	Alexey Min <alexeymin@minlexx.ru>, David Heidelberg <david@ixit.cz>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nikita Travkin <nikita@trvn.ru>, linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
Subject: Re: [PATCH v8 4/4] leds: aw2013: Add AW2027 support
Message-ID: <179622740097.84330.8400831410006108725@kernel.org>
References: <20261126-aw2013-aw20xx-rename-v8-0-b6960baa102c@postmarketos.org>
 <20261126-aw2013-aw20xx-rename-v8-4-b6960baa102c@postmarketos.org>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-aw2013-aw20xx-rename-v8-4-b6960baa102c@postmarketos.org>
X-AI-Review-Draft: <20261126-aw2013-aw20xx-rename-v8-4-b6960baa102c@postmarketos.org>

> From: Paul Sajna <sajattack@postmarketos.org>
>
> The AW2027 is basically the same as the AW2013.
>
> It differs in:
> - the max current (30mA rather than 15)
> - the number of current levels for colour-mixing (16 rather than 4)
> - the supply voltage max
> - the charge indicator (unsupported by our driver at this time)
>
> The max current register (imax) also moves from LCFG to GCR2, and the
> selectable current levels for colour-mixing (LCFG_CUR) take their place.
>
> The current driver implementation provided here sets the global imax to
> it's maximum, and scales each led to the closest value using the local
> imax. It's the best result achievable short of adding custom sysfs
> entries and mucking up the linux interfaces.
>
> Comparison of all AW20XX chips https://www.awinic.com/en/productCompareList?id=47&ids=1022,74,96,75,72,71,928,927,73,76,578
> AW2027 datasheet: https://doc.awinic.com/doc/202507/77b87097-27bf-48cd-af9b-9b615064c1e1.pdf
> Vendor driver: https://www.awinic.com/en/driver/AW2027DNR/454
>
> Reviewed-by: Nikita Travkin <nikita@trvn.ru>
> Signed-off-by: Paul Sajna <sajattack@postmarketos.org>
> ---
>  drivers/leds/leds-aw2013.c | 180 ++++++++++++++++++++++++++++++++++++---------
>  1 file changed, 145 insertions(+), 35 deletions(-)
>
> diff --git a/drivers/leds/leds-aw2013.c b/drivers/leds/leds-aw2013.c
> index 7fe7e9dae903..246f6ac1fd15 100644
> --- a/drivers/leds/leds-aw2013.c
> +++ b/drivers/leds/leds-aw2013.c
> @@ -1,5 +1,5 @@
>  // SPDX-License-Identifier: GPL-2.0+
> -// Driver for Awinic AW2013 3-channel LED driver
> +// Driver for Awinic AW20XX 3-channel LED drivers

Can you convert this to a C-style comment please?

>  #include <linux/i2c.h>
>  #include <linux/leds.h>
> @@ -20,13 +20,15 @@
>  #define AW2013_GCR 0x01
>  #define AW2013_GCR_ENABLE BIT(0)
>
> +#define AW20XX_GCR2 0x04
> +
>  /* LED channel enable register */
>  #define AW2013_LCTR 0x30
>  #define AW2013_LCTR_LE(x) BIT((x))
>
>  /* LED channel control registers */
>  #define AW2013_LCFG(x) (0x31 + (x))
> -#define AW2013_LCFG_IMAX_MASK (BIT(0) | BIT(1)) // Should be 0-3
> +#define AW2013_IMAX_MASK (BIT(0) | BIT(1)) // Should be 0-3

Here too.  Not sure how this slid through.

>  #define AW2013_LCFG_MD BIT(4)
>  #define AW2013_LCFG_FI BIT(5)
>  #define AW2013_LCFG_FO BIT(6)
> @@ -51,6 +53,16 @@
>
>  #define AW2013_TIME_STEP 130 /* ms */
>
> +/* AW2027-specific defines */
> +#define AW2016_23_27_33_CHIPID 0x09 /* vendor shared same chipid between several chips */
> +#define AW2027_REG_MAX 0x7f /* copied from vendor driver, but only up to 0x3F is documented */
> +#define AW2027_LOCAL_IMAX_MASK GENMASK(3, 0)
> +
> +#define AW2027_GLOBAL_IMAX_15MA 0
> +#define AW2027_GLOBAL_IMAX_30MA 1
> +#define AW2027_GLOBAL_IMAX_5MA  2
> +#define AW2027_GLOBAL_IMAX_10MA 3
> +
>  struct aw2013;
>
>  struct aw2013_led {
> @@ -60,16 +72,91 @@ struct aw2013_led {
>  	unsigned int imax;
>  };
>
> +struct aw2013_chipdef {
> +	u8 chip_id;
> +	const struct regmap_config *regmap_cfg;
> +	u32 default_imax;
> +	u32 local_imax_mask;
> +	bool gcr2_imax;
> +	unsigned int current_levels;
> +	unsigned int current_max_ua;
> +};
> +
>  struct aw2013 {
>  	struct mutex mutex; /* held when writing to registers */
>  	struct regulator_bulk_data regulators[2];
>  	struct i2c_client *client;
>  	struct aw2013_led leds[AW2013_MAX_LEDS];
>  	struct regmap *regmap;
> +	const struct aw2013_chipdef *cdef;
>  	int num_leds;
>  	bool enabled;
>  };
>
> +static const struct regmap_config aw2013_regmap_config = {
> +	.reg_bits = 8,
> +	.val_bits = 8,
> +	.max_register = AW2013_REG_MAX,
> +};
> +
> +static const struct regmap_config aw2027_regmap_config = {
> +	.reg_bits = 8,
> +	.val_bits = 8,
> +	.max_register = AW2027_REG_MAX,
> +};
> +
> +static const struct aw2013_chipdef aw2013_chipdef = {
> +	.chip_id = AW2013_RSTR_CHIP_ID,
> +	.regmap_cfg = &aw2013_regmap_config,
> +	.default_imax = 1, /* 5mA */
> +	.gcr2_imax = false,
> +	.local_imax_mask = AW2013_IMAX_MASK,
> +	.current_levels = 4,
> +	.current_max_ua = 15000,
> +};
> +
> +static const struct aw2013_chipdef aw2027_chipdef = {
> +	.chip_id = AW2016_23_27_33_CHIPID,
> +	.regmap_cfg = &aw2027_regmap_config,
> +	.default_imax = 3, /* 6mA */
> +	.gcr2_imax = true,
> +	.local_imax_mask = AW2027_LOCAL_IMAX_MASK,
> +	.current_levels = 16,
> +	.current_max_ua = 30000,
> +};
> +
> +/**
> + * aw2013_microamp_to_imax() - Finds the closest current step to the given microamp
> + * @microamp: Desired current in microamps
> + * @cdef: Chip definition
> + *
> + * Return: The closest current-step to the given microamp, rounded down
> + * and limited by the max current step possible for the chip.
> + */
> +static inline u32 aw2013_microamp_to_imax(u32 microamp, const struct aw2013_chipdef *cdef)
> +{
> +	u32 max_current_step = cdef->current_levels - 1;
> +	u32 closest_current_step_floor = (microamp * max_current_step) / cdef->current_max_ua;
> +
> +	return min_t(u32, closest_current_step_floor, max_current_step);
> +}
> +
> +static int aw2027_set_global_imax(struct aw2013 *chip)
> +{
> +	return regmap_update_bits(chip->regmap,
> +				 AW20XX_GCR2,
> +				 AW2013_IMAX_MASK,
> +				 AW2027_GLOBAL_IMAX_30MA);
> +}

I very much dislike abstraction for the sake of it.

Just use regmap_update_bits() directly from the call-site.

> +static int aw20xx_set_local_imax(struct aw2013 *chip, struct aw2013_led *led, u32 imax)
> +{
> +	return regmap_update_bits(chip->regmap,
> +				 AW2013_LCFG(led->num),
> +				 chip->cdef->local_imax_mask,
> +				 imax);
> +}

As above.

>  static int aw2013_chip_init(struct aw2013 *chip)
>  {
>  	int ret;
> @@ -81,11 +168,25 @@ static int aw2013_chip_init(struct aw2013 *chip)
>  		return ret;
>  	}
>
> +	if (chip->cdef->gcr2_imax) {
> +		/*
> +		 * AW2027 supports 4-step global imax, and also a 16-step control for limiting
> +		 * individual current per LED. This doesn't map to the single value the
> +		 * devicetree provides super well, so set global imax to maximum, and
> +		 * local imax to whatever gets us closest to the value in the devicetree.
> +		 */
> +		ret = aw2027_set_global_imax(chip);
> +		if (ret) {
> +			dev_err(&chip->client->dev,
> +				"Failed to set maximum global current: %d\n",
> +				ret);
> +			return ret;
> +		}
> +	}
> +
> +	/* AW2013 only supports 4-step individual current per LED */
>  	for (int i = 0; i < chip->num_leds; i++) {
> -		ret = regmap_update_bits(chip->regmap,
> -					 AW2013_LCFG(chip->leds[i].num),
> -					 AW2013_LCFG_IMAX_MASK,
> -					 chip->leds[i].imax);
> +		ret = aw20xx_set_local_imax(chip, &chip->leds[i], chip->leds[i].imax);
>  		if (ret) {
>  			dev_err(&chip->client->dev,
>  				"Failed to set maximum current for led %d: %d\n",
> @@ -291,9 +392,9 @@ static int aw2013_probe_dt(struct aw2013 *chip)
>  		init_data.fwnode = of_fwnode_handle(child);
>
>  		if (!of_property_read_u32(child, "led-max-microamp", &imax)) {
> -			led->imax = min_t(u32, imax / 5000, 3);
> +			led->imax = aw2013_microamp_to_imax(imax, chip->cdef);
>  		} else {
> -			led->imax = 1; // 5mA
> +			led->imax = chip->cdef->default_imax;
>  			dev_info(&chip->client->dev,
>  				 "DT property led-max-microamp is missing\n");
>  		}
> @@ -303,17 +404,12 @@ static int aw2013_probe_dt(struct aw2013 *chip)
>
>  		mutex_lock(&chip->mutex);
>  		chip->num_leds = ++i;
> -		if (chip->enabled) {
> -			ret = regmap_update_bits(chip->regmap,
> -						 AW2013_LCFG(led->num),
> -						 AW2013_LCFG_IMAX_MASK,
> -						 led->imax);
> -			if (ret) {
> -				mutex_unlock(&chip->mutex);
> -				return ret;
> -			}
> -		}
> +		ret = aw20xx_set_local_imax(chip, led, led->imax);

Why is this being written unconditionally when 'chip->enabled' is false?
Since aw2013_probe() just reset the chip and leaves it disabled, won't
the first aw2013_chip_enable() call (for instance when a default trigger
activates during devm_led_classdev_register_ext()) reset the chip again
and overwrite this register via aw2013_chip_init() anyway?

>  		mutex_unlock(&chip->mutex);
> +		if (ret)
> +			return dev_err_probe(&chip->client->dev, ret,
> +					"Failed to set maximum current for led %d\n",
> +					led->num);
>
>  		ret = devm_led_classdev_register_ext(&chip->client->dev,
>  						     &led->cdev, &init_data);
> @@ -332,18 +428,18 @@ static void aw2013_chip_disable_action(void *data)
>  	aw2013_chip_disable(data);
>  }
>
> -static const struct regmap_config aw2013_regmap_config = {
> -	.reg_bits = 8,
> -	.val_bits = 8,
> -	.max_register = AW2013_REG_MAX,
> -};
>
>  static int aw2013_probe(struct i2c_client *client)
>  {
>  	struct aw2013 *chip;
> +	const struct aw2013_chipdef *cdef;
>  	int ret;
>  	unsigned int chipid;
>
> +	cdef = device_get_match_data(&client->dev);
> +	if (!cdef)
> +		return -ENODEV;
> +
>  	chip = devm_kzalloc_obj(&client->dev, *chip);
>  	if (!chip)
>  		return -ENOMEM;
> @@ -355,9 +451,10 @@ static int aw2013_probe(struct i2c_client *client)
>  	mutex_lock(&chip->mutex);
>
>  	chip->client = client;
> +	chip->cdef = cdef;
>  	i2c_set_clientdata(client, chip);
>
> -	chip->regmap = devm_regmap_init_i2c(client, &aw2013_regmap_config);
> +	chip->regmap = devm_regmap_init_i2c(client, chip->cdef->regmap_cfg);
>  	if (IS_ERR(chip->regmap)) {
>  		ret = dev_err_probe(&client->dev, PTR_ERR(chip->regmap),
>  				    "Failed to allocate register map\n");
> @@ -390,7 +487,7 @@ static int aw2013_probe(struct i2c_client *client)
>  		goto error_reg;
>  	}
>
> -	if (chipid != AW2013_RSTR_CHIP_ID) {
> +	if (chipid != chip->cdef->chip_id) {
>  		ret = dev_err_probe(&client->dev, -ENODEV,
>  				    "Chip reported wrong ID: %x\n",
>  				     chipid);
> @@ -403,21 +500,28 @@ static int aw2013_probe(struct i2c_client *client)
>  		goto error_reg;
>  	}
>
> +	mutex_unlock(&chip->mutex);
> +
> +	ret = devm_add_action(&client->dev, aw2013_chip_disable_action, chip);
> +	if (ret)
> +		goto error_reg_no_mutex;
> +
> +	ret = aw2013_probe_dt(chip);
> +	if (ret) {
> +		dev_err_probe(&client->dev, ret,
> +			      "Failed to parse devicetree\n");
> +		goto error_reg_no_mutex;
> +	}
> +
>  	ret = regulator_bulk_disable(ARRAY_SIZE(chip->regulators),
>  				     chip->regulators);
>  	if (ret) {
>  		dev_err_probe(&client->dev, ret,
>  			      "Failed to disable regulators\n");
> -		goto error;
> -	}
> -
> -	mutex_unlock(&chip->mutex);
> -
> -	ret = devm_add_action(&client->dev, aw2013_chip_disable_action, chip);
> -	if (ret)
>  		return ret;
> +	}

Why move regulator_bulk_disable() after aw2013_probe_dt()?  If a default
LED trigger activates during devm_led_classdev_register_ext() inside
aw2013_probe_dt(), aw2013_chip_enable() will enable the regulators a
second time and then disabling them here will leave the regulator
enable count out of sync with 'chip->enabled' or cut power to an active
LED when the last reference is dropped.

>
> -	return aw2013_probe_dt(chip);
> +	return 0;
>
>  error_reg:
>  	regulator_bulk_disable(ARRAY_SIZE(chip->regulators),
> @@ -426,10 +530,16 @@ static int aw2013_probe(struct i2c_client *client)
>  error:
>  	mutex_unlock(&chip->mutex);
>  	return ret;
> +
> +error_reg_no_mutex:
> +	regulator_bulk_disable(ARRAY_SIZE(chip->regulators),
> +			       chip->regulators);
> +	return ret;
>  }
>
>  static const struct of_device_id aw2013_match_table[] = {
> -	{ .compatible = "awinic,aw2013", },
> +	{ .compatible = "awinic,aw2013", .data = &aw2013_chipdef },
> +	{ .compatible = "awinic,aw2027", .data = &aw2027_chipdef },
>  	{ /* sentinel */ },
>  };
>
> @@ -446,5 +556,5 @@ static struct i2c_driver aw2013_driver = {
>  module_i2c_driver(aw2013_driver);
>
>  MODULE_AUTHOR("Nikita Travkin <nikitos.tr@gmail.com>");
> -MODULE_DESCRIPTION("AW2013 LED driver");
> +MODULE_DESCRIPTION("AW20XX LED driver");
>  MODULE_LICENSE("GPL v2");
>
> -- 
> 2.56.0
>
>

-- 
Lee Jones
