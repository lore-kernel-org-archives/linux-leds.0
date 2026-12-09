Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835079;
	b=CFe4eyLtPSoQ1eHsue7Lls0xIjSFy8R95oOqZRJxHhTSaE74j9b72+vO4YHC2qBYL/dQ
	 Kg/43ljPAObzkbYRZRCIJClLB8Cf7/MWj0edjdRIfGemLticzcWpu2I8qwFp+bfd7sOPx
	 5U6BlXwcNxHAE071G/z5wTAS6z0d2f1Z/Og25yPNet/id3ffNewSplSIV0QRVtYZ7GVM8
	 DM0xt/CXyNPfk/pIKIX9gBiJC5fgh2wGDE6828EbIo5akG8+VBcyYbFiyXnUkoZno1uWi
	 a6n7dvq6uzSJBP5RsvATAmaXUfKZ1KrV8TPa+Ysp+mnc7daC3v+g6g0nMI5HJBTcSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835079;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=GhQOKTGCLiUKVe1eNy/yoZR7valGbluCZqIPB6HGMig=;
	b=Y9f9nWddGcA4YV9zteaiMImvckUhAR7ykXtNXHcjtMBheXljAGHe1onYCsvgyaBD38OD
	 /rSpm/MWZNTgvNKzRfkp2fIIAT9R3JjCTxolLnF92C4XUgzlODVCfFezwTY0kcxV4r0X9
	 IXOOkEo3WT/T93ZJvMctBcVISxmORvbQbBqC2Dn4U3Zr+fLH4Si5YR/54vtdAqne4tm1y
	 GASYTqx5wvdLTcwZrRH17q7YYKLjLXJ+Wjw/tQNcUVEQ/qFLowISboOZKLDaO59HR81Ju
	 5jyJqLlk8cXzYVcfd7KwWvTp2LK9Za7x9G3ItA+XaQIdO2qjNoxkDt8R7K6XrTUpc2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwXI1kzt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC1460A6F41
	for <linux-leds@vger.kernel.org>; Wed,  9 Dec 2026 16:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwXI1kzt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1069A1F00A2D;
	Wed,  9 Dec 2026 16:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835079;
	bh=GhQOKTGCLiUKVe1eNy/yoZR7valGbluCZqIPB6HGMig=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GwXI1kztgcJuqFEjYWJrkLypI0UOBWbq/RojdYJBZvhvHUXGDoZAT+Y2vHruVynn3
	 S+VX+6CxiqO7QgxR2IeFYcsyk0GXmrvWuzKF1Au8/8yMSLzKqPP+cppyD+zaUO5Ql7
	 Igju/PKQ4OmRrEAma+bbnN1PyOM6qiz/v7+X2m88eErvzLZ8fX06Nj3a3oBvMpXuQ2
	 2FaBrRVS5gHd+bmBwdLGD+KjOqe60WDAlL/+F3sYe6p4vAVWTODhm7+7+Nly0yl70t
	 n6m0jzwmO3+noLDxPvo9YSJeJcppkrsi6+Aif0s/7SytXCYqxm22Cg7BtEIKYcNUWZ
	 MBvcha2ZN9lCQ==
Date: Wed, 9 Dec 2026 16:51:15 +0000
From: Lee Jones <lee@kernel.org>
To: Daniil Demakov <t3127430@gmail.com>
Cc: riku.voipio@iki.fi, pavel@kernel.org, linux-leds@vger.kernel.org,
	griffin@kroah.com
Subject: Re: [PATCH v4] leds: pca9532: Propagate I2C errors
Message-ID: <179622734150.84330.12217675102643456473@kernel.org>
References: <20261128235735.246391-1-t3127430@gmail.com>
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
In-Reply-To: <20261128235735.246391-1-t3127430@gmail.com>
X-AI-Review-Draft: <20261128235735.246391-1-t3127430@gmail.com>

--- checkpatch.pl (3 issues) ---
Line 3: WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
Line 168: WARNING: suspect code indent for conditional statements (24, 28)
Line 169: WARNING: Statements should start on a tabstop
----------------------------------

On Sat, 28 Nov 2026, Daniil Demakov wrote:

Please review, explain or fix the Sashiko review(s).

> Check the return values of SMBus read and write operations in pca9532_setled() and propagate errors to callers.

Please wrap your commit message at ~72 characters.

> Unregister the LED class device if configuring the LED fails.
>
> Propagate errors from pca9532_gpio_set_value() in pca9532_gpio_direction_input().
>
> Restore the previous LED state if hardware blinking setup fails.
>
> Configure the LED before registering its class device.
>
> Fixes: e14fa82439d3 ("leds: Add pca9532 led driver")
>
> Signed-off-by: Daniil Demakov <t3127430@gmail.com>
> ---
>  drivers/leds/leds-pca9532.c | 71 ++++++++++++++++++++++++++-----------
>  1 file changed, 51 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/leds/leds-pca9532.c b/drivers/leds/leds-pca9532.c
> index c8085427696f..1c85e97e964b 100644
> --- a/drivers/leds/leds-pca9532.c
> +++ b/drivers/leds/leds-pca9532.c
> @@ -158,22 +158,42 @@ static int pca9532_setpwm(struct i2c_client *client, int pwm)
>  	return 0;
>  }
>
> -/* Set LED routing */
> -static void pca9532_setled(struct pca9532_led *led)
> +static int __pca9532_setled(struct pca9532_led *led)
>  {
>  	struct i2c_client *client = led->client;
>  	struct pca9532_data *data = i2c_get_clientdata(client);
>  	u8 maxleds = data->chip_info->num_leds;
> -	char reg;
> +	int reg;
> +	int ret;
>
> -	mutex_lock(&data->update_lock);
>  	reg = i2c_smbus_read_byte_data(client, LED_REG(maxleds, led->id));
> -	/* zero led bits */
> -	reg = reg & ~LED_MASK(led->id);
> -	/* set the new value */
> -	reg = reg | (led->state << LED_SHIFT(led->id));
> -	i2c_smbus_write_byte_data(client, LED_REG(maxleds, led->id), reg);
> +	if (reg < 0) {
> +		dev_warn(&client->dev, "Failed to read LED register: %d\n", reg);
> +		return reg;
> +	}
> +
> +	reg &= ~LED_MASK(led->id);
> +	reg |= led->state << LED_SHIFT(led->id);
> +
> +	ret = i2c_smbus_write_byte_data(client, LED_REG(maxleds, led->id), reg);
> +	if (ret < 0)

Can i2c_smbus_write_byte_data() return a positive value?

Nit: If not, 'if (ret)' is preferred.

> +		dev_warn(&client->dev,
> +			 "Failed to write LED register: %d\n", ret);
> +
> +	return ret;
> +}
> +
> +static int pca9532_setled(struct pca9532_led *led)

Why did you split this into two functions?

pca9532_setled() only has a single call site.

> +{
> +	struct i2c_client *client = led->client;
> +	struct pca9532_data *data = i2c_get_clientdata(client);
> +	int ret;
> +
> +	mutex_lock(&data->update_lock);
> +	ret = __pca9532_setled(led);
>  	mutex_unlock(&data->update_lock);
> +
> +	return ret;
>  }
>
>  static int pca9532_set_brightness(struct led_classdev *led_cdev,
> @@ -196,7 +216,7 @@ static int pca9532_set_brightness(struct led_classdev *led_cdev,
>  	}
>  	if (led->state == PCA9532_PWM0)
>  		pca9532_setpwm(led->client, PCA9532_PWM_ID_0);
> -	pca9532_setled(led);
> +	err = pca9532_setled(led);
>  	return err;

Why not 'return pca9532_setled(led);' directly?

>  }
>
> @@ -242,6 +262,7 @@ static int pca9532_set_blink(struct led_classdev *led_cdev,
>  	struct pca9532_led *led = ldev_to_led(led_cdev);
>  	struct i2c_client *client = led->client;
>  	struct pca9532_data *data = i2c_get_clientdata(client);
> +	int old_state = led->state;
>  	int err;
>
>  	if (!data->hw_blink)
> @@ -255,11 +276,18 @@ static int pca9532_set_blink(struct led_classdev *led_cdev,
>
>  	err = pca9532_update_hw_blink(led, *delay_on, *delay_off);
>  	if (err)
> -		return err;
> +		goto restore_state;
>
> -	pca9532_setled(led);
> +	err = pca9532_setled(led);
> +	if (err)
> +		goto restore_state;
>
>  	return 0;
> +
> +restore_state:
> +	led->state = old_state;
> +
> +	return err;
>  }
>
>  static int pca9532_event(struct input_dev *dev, unsigned int type,
> @@ -328,15 +356,15 @@ static int pca9532_gpio_set_value(struct gpio_chip *gc, unsigned int offset,
>  {
>  	struct pca9532_data *data = gpiochip_get_data(gc);
>  	struct pca9532_led *led = &data->leds[offset];
> -
> +	int err;
>  	if (val)
>  		led->state = PCA9532_OFF;
>  	else
>  		led->state = PCA9532_ON;
>
> -	pca9532_setled(led);
> +	err = pca9532_setled(led);
>
> -	return 0;
> +	return err;

Just 'return pca9532_setled(led)' here too, then you can drop 'err' completely.

>  }
>
>  static int pca9532_gpio_get_value(struct gpio_chip *gc, unsigned offset)
> @@ -352,9 +380,7 @@ static int pca9532_gpio_get_value(struct gpio_chip *gc, unsigned offset)
>  static int pca9532_gpio_direction_input(struct gpio_chip *gc, unsigned offset)
>  {
>  	/* To use as input ensure pin is not driven */
> -	pca9532_gpio_set_value(gc, offset, 1);
> -
> -	return 0;
> +	return pca9532_gpio_set_value(gc, offset, 1);
>  }
>
>  static int pca9532_gpio_direction_output(struct gpio_chip *gc, unsigned offset, int val)
> @@ -435,6 +461,10 @@ static int pca9532_configure(struct i2c_client *client,
>  			led->ldev.brightness_set_blocking =
>  						pca9532_set_brightness;
>  			led->ldev.blink_set = pca9532_set_blink;
> +			err = pca9532_setled(led);
> +			if (err)
> +				goto exit;
> +
>  			err = led_classdev_register(&client->dev, &led->ldev);
>  			if (err < 0) {
>  				dev_err(&client->dev,
> @@ -442,14 +472,15 @@ static int pca9532_configure(struct i2c_client *client,
>  					led->name);
>  				goto exit;
>  			}
> -			pca9532_setled(led);
>  			break;
>  		case PCA9532_TYPE_N2100_BEEP:
>  			/* PWM1 is reserved for beeper so blink will not use hardware */
>  			data->hw_blink = false;
>  			BUG_ON(data->idev);
>  			led->state = PCA9532_PWM1;
> -			pca9532_setled(led);
> +			err = pca9532_setled(led);
> +			if (err)
> +			    goto exit;

Please use tabs for indentation rather than spaces.

>  			data->idev = devm_input_allocate_device(&client->dev);
>  			if (data->idev == NULL) {
>  				err = -ENOMEM;
> -- 
> 2.56.1
>

-- 
Lee Jones
