Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154000;
	b=1encVVQ81VS+RB+3NKy3tabkc/HDPbG/ABsnNqLL2ho8mUBbZ1ITuO/RIRygCC7RG7Jh
	 PjqBvXIuGomvVBkvWAyybujGTpbCyTSWkmcNjaysJutRCX72MMtehPss5MDabiTtgfqck
	 GPH6K3ariAKSbvnQjIMBf5pub495tZBLIG8EMKSP/VlbUG6lXxOTKeXUA1V2DmOmmMLc2
	 89x3sfCP7cobo8WC3dYS3ozTVQtuPRWGZsx/W4wO2KSPsoeug0mgmyft7eBdQ5S74LIGc
	 5PXzLoqLWV73UovTGIWo2ocNvB3HxTH5ja9yvoQnEaa/v1DEhmo6mtRwYpRIiVrzqWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7gX7fkDNT8NE5GY1bFZxRAlr9Dq4SFzv19JSBrU2nf8=;
	b=AYP1GvJV5bzEUdcCwvx/rILTKrnxS/eQ6Ed68z7HzDN4ps2NS45O8lgIME0MNyaKAgZR
	 6LVCedV74sb1ogvnPSCY6epSKSkOWnxxKFa/H4ADo5gjn4g+HmtUeePSVUlmK7cJ6T7HF
	 Bl9QVKa6iS/wOWIry57xiQoo/DhxL/NZd0jOPlc5EyUdBghuPd+6VvkGZdkxVpc4vshE3
	 95bdthHkQ+pu6YDXuRZljxVTuNqxyJoWPu6gQlb5i0R/sF4ng2l5IkGDb5UB0bwbH0guw
	 84Oqy6796GlEF7EHxicGUTh3RF3ZycUmdfRONAkiei092oyRA6QUo7taWjjHlHS5ojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdScGppf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91810606A31D;
	Sun, 13 Dec 2026 09:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdScGppf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF0671F00936;
	Sun, 13 Dec 2026 09:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154000;
	bh=7gX7fkDNT8NE5GY1bFZxRAlr9Dq4SFzv19JSBrU2nf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mdScGppfkwMro0IdKPcgx0ZM/Sq8CkqOgP6eruCuIVOZ0/nuiIlVsbqobPghnhcuP
	 KPxJKj3BN6mwfGPmHx52cX4YMh3OzXCFMD43T7bn/QO7FEhJwzpWyXcqZ3K3oUHnh9
	 L9wlnL6S4nHr1Z0VM7iKWF8x4CvhLJSAG1CWnRuTn/dWyG6p7c6tvfLjh6c1j9C4Jb
	 0niJ/bidptreU/0iIWOG19hrCe4hjeqGsMwbFQBalsCEWu8k8dc1lbVrCycLUQBtNi
	 juJr3G/h3bO+L5pp1OhkwZ9zU2yvh7Rdo1AOvkvdh3pMRNh1EfXBg7JXnR+kVMZHF8
	 h0IUj68kpAJLw==
Message-ID: <sashiko-outbox-266554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] media: i2c: Add SK Hynix HI1336
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-camera-v1-4-88d84cb310dc@yahoo.com>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
 <20261213-aries-camera-v1-4-88d84cb310dc@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:26:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: hi1336: unbalanced xclk disable on error in
  hi1336_power_off()
- [Medium] media: hi1336: double hi1336_power_off() on hi1336_probe()
  error path
- [Low] media: hi1336: ignored __v4l2_ctrl_modify_range() error in
  hi1336_set_ctrl()
--

commit 4dcc4a84327ea0eb7bc7fc1fa3156483317c737f
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

media: i2c: Add SK Hynix HI1336

This commit adds a V4L2 camera sensor driver for the SK Hynix HI1336
13-megapixel Bayer sensor, supporting full resolution output over four
MIPI CSI-2 lanes with a 24 MHz input clock.

> diff --git a/drivers/media/i2c/hi1336.c b/drivers/media/i2c/hi1336.c
> new file mode 100644
> index 0000000000000..79486249246b8
> --- /dev/null
> +++ b/drivers/media/i2c/hi1336.c
> @@ -0,0 +1,470 @@

[ ... ]

> +static int hi1336_power_off(struct device *dev)
> +{
> +	struct hi1336 *sensor =3D to_hi1336(dev_get_drvdata(dev));
> +
> +	gpiod_set_value_cansleep(sensor->reset, 1);
> +	clk_disable_unprepare(sensor->xclk);
> +	return regulator_bulk_disable(ARRAY_SIZE(sensor->supplies), sensor->sup=
plies);
> +}

[Severity: Medium]
Can this leave sensor->xclk unbalanced if regulator_bulk_disable() fails?

On error during runtime suspend, regulator_bulk_disable() re-enables the
supplies it already disabled and rpm_suspend() restores RPM_ACTIVE, leaving
sensor->xclk disabled.  A subsequent hi1336_remove() then sees the device as
active and calls hi1336_power_off() again, double-disabling sensor->xclk.

[ ... ]

> +static int hi1336_set_ctrl(struct v4l2_ctrl *ctrl)
> +{
> +	struct hi1336 *sensor =3D container_of(ctrl->handler, struct hi1336, ct=
rls);
> +	u32 frame_length =3D HI1336_HEIGHT + ctrl->val;
> +	int ret =3D 0;
> +
> +	if (ctrl->id =3D=3D V4L2_CID_VBLANK)
> +		__v4l2_ctrl_modify_range(sensor->exposure, HI1336_EXPOSURE_MIN,
> +					 frame_length - HI1336_EXPOSURE_MARGIN,
> +					 1, sensor->exposure->default_value);
> +
> +	if (pm_runtime_get_if_in_use(sensor->dev) <=3D 0)
> +		return 0;
> +
> +	switch (ctrl->id) {
> +	case V4L2_CID_VBLANK:
> +		ret =3D cci_write(sensor->regmap, HI1336_REG_FRAME_LENGTH, frame_lengt=
h, NULL);
> +		break;

[Severity: Low]
Should the return value of __v4l2_ctrl_modify_range() be checked here?

Reducing V4L2_CID_VBLANK below the current exposure while streaming causes
__v4l2_ctrl_modify_range() to clamp sensor->exposure and write
HI1336_REG_EXPOSURE via hi1336_set_ctrl().  Ignoring an error silently drops
that I2C failure and leaves exposure out of sync with the new frame length.

[ ... ]

> +	pm_runtime_set_active(dev);
> +	pm_runtime_enable(dev);
> +	ret =3D v4l2_async_register_subdev_sensor(&sensor->sd);
> +	if (ret)
> +		goto disable_pm;
> +
> +	pm_runtime_idle(dev);
> +	return 0;
> +
> +disable_pm:
> +	pm_runtime_disable(dev);
> +	pm_runtime_set_suspended(dev);
> +	v4l2_subdev_cleanup(&sensor->sd);
> +cleanup_entity:
> +	media_entity_cleanup(&sensor->sd.entity);
> +free_ctrls:
> +	v4l2_ctrl_handler_free(&sensor->ctrls);
> +power_off:
> +	hi1336_power_off(dev);
> +	return ret;
> +}

[Severity: Medium]
Can the disable_pm error path call hi1336_power_off() twice?

Runtime PM is enabled with usage_count 0 before subdev registration.  If a
bound bridge notifier triggers a runtime PM get/put cycle during complete()
or unbind() before v4l2_async_register_subdev_sensor() fails,
pm_runtime_disable() completes the suspend by calling hi1336_power_off().

Because disable_pm falls through unconditionally to power_off without
checking pm_runtime_status_suspended(), hi1336_power_off() then runs a
second time and double-disables sensor->xclk and sensor->supplies.  Holding
pm_runtime_get_noresume() across registration would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-came=
ra-v1-0-88d84cb310dc@yahoo.com?part=3D4
