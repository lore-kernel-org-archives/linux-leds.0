Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070961;
	b=yEVZ+PmjftVL11PQ8mJkHVhhzUtiORpSHU+yuvgXYpSJ6RARFVHdcp3rn9qYOHKjh1FQ
	 zZmHoC+6mFRYYx++pF+/nN8Eyd83ZxKKcdaovOqAUegM8b4anr+Ra+GxPrgJhY8oTRnjQ
	 1eTre8P7BN3TQrcE/KaJTsAstYu7Kz9E9rMoN9R5NNNHvXqEeQ9DeNlMUsKjBtatsFdc+
	 Kv2H0xrSUQmSc9qEtZ10WQMKNKk4ADYx7SO3RlIvEouU82CMBA8Eq1pkbKa5LmCxbihje
	 QZgKFMe3CgyjDh/8RhKLx/N5WGRLUcqwY1CDXJc5l1I+eN8Qfuq6NHJVZqekCT8PuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070961;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BAXKv6XViuBwr63ApfyeFS2CBHiTFGso25jjIZELzfc=;
	b=zpC+wuRJ8Avasb1yluDgx3NBN2HUrTv05hbYUutNlsY5Zr+lrn1z4pl4qLW6F1shcsJO
	 clNAYMRQcRo3H76SAaTMWhH/yYyGQdu9xxKoZSYvx0PBa2Xl1XF4nS1jZtfeYtoi8muAW
	 JcsyTDROLZ3BKSn2lvrlAgVRkscQ5RnK3qv8j+HwotekPpsSIxXYcMq52DUaVGFEOIsaG
	 Fz7bSDVesvokARDfAApV85CQziZIjRBryDRjGq0gaGx2kKqLTz1CTUKhscToZDeEQa+oG
	 lPNML58uWOBvZmWRaj43iMwUvAJsMwYoCtsYCkmbm3t7mFyIs24c2RGHdG0ClIR1gNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=R4Jwf1Q1;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6251D606A332;
	Mon, 30 Nov 2026 20:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6251D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=R4Jwf1Q1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=BAXKv6XViuBwr63ApfyeFS2CBHiTFGso25jjIZELzfc=; t=1796070961; x=1797280561; 
	b=R4Jwf1Q1a0cRb9MbTpQBY4v5CVVWHxoQSjYMZ7t/uroVMAqmzaEmF+u5qmSjPqBjlDKXyWnTdfq
	bv46XDgHNDtETAFG46PqRLkYVOWPqonIOm8Q4ztjKK0wMYIew/zvZrY4e45htpTw23J4C230bQGtj
	Z1NguCU+9QbGK2bpuLa6ONF+ifS/SyaTO/R58fGAcpKJNsb380VLxKmL+zFF0+HcmDi23RacseU70
	GkLP3QDh0faMJdHoCpYYY6kMXEDkcXXP52S46AKDQfPeFJCfN+e5mRL5NckuF+wSDOWIxaQpXfhSa
	qno2TRl6uf+kkESIXuGAAhAULHpeR4WtSfBw==;
Date: Mon, 30 Nov 2026 21:35:53 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, lee@kernel.org
Subject: Re: [PATCH 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261130213553.344cb78c@kemnade.info>
In-Reply-To: <aw3aMx2A5I7o79m2@SMW015318>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
	<20261130-bl-aw99703-upstr-v1-2-986a15505ad7@kemnade.info>
	<sashiko-outbox-241908@kernel.org>
	<aw3aMx2A5I7o79m2@SMW015318>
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

On Mon, 30 Nov 2026 14:18:59 -0600
Frank Li <Frank.li@oss.nxp.com> wrote:

> On Mon, Nov 30, 2026 at 07:24:56PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 11 potential
> > issues to consider:
> > - [High] backlight: aw99703: wrong pointer in PTR_ERR() in
> >   aw99703_probe()
> > - [Medium] backlight: aw99703: extra zero typo in ovp_level_vals[] table
> > - [Medium] backlight: aw99703: unchecked aw99703_get_dt_data() in
> >   aw99703_probe()
> > - [Medium] backlight: aw99703: error code overwritten in runtime PM
> >   rollback paths
> > - [Medium] backlight: aw99703: ignored error returns in init, resume,
> >   and brightness
> > - [Medium] backlight: aw99703: I2C access while suspended in
> >   aw99703_set_brightness()
> > - [Medium] backlight: aw99703: PM state desync and unlocked resume in
> >   aw99703_set_brightness()
> > - [Medium] backlight: aw99703: leaked PM and vin regulator enable on
> >   active driver unbind
> > - [Medium] backlight: aw99703: SET_RUNTIME_PM_OPS() without pm_ptr()
> >   breaks !CONFIG_PM
> > - [Low] backlight: aw99703: recursive standby write in
> >   aw99703_set_brightness() on resume
> > - [Low] backlight: aw99703: positional i2c_device_id initializer and
> >   dead struct fields
> > --  
> 
> Please these issues
> 
I think I will just drop that RPM stuff, have just system suspend and
disable that fade out stuff for now. It can come later maybe with a sysfs
proper interface.

Regards,
Andreas
