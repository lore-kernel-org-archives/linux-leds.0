Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458506;
	b=DLbRWJLDvzJ0K/sEnaIpHGE+git5uweRoAYJ50vATyvPDxVSTPTkzLp4OdRCGXG/qIs9
	 Jz9RfA63+ecA3vwBnVdayFTBaN7lCxiZ/x3zpmDaDSZar3k7uwn8ZLjYiVqMSuvTLghQi
	 ujWoeLgXWxKqfnVlwU7etfTm/HCdpbGLygNrcCqZku17c4Do4FvoYhvTGGDoxykWDg8hW
	 0vjHev3j27z+rAyhyiSWapH178SSnGJDmPuC+YlDoMrse1rGXfAEwon+WfqCb0rLEYdQk
	 gk0va+cUCI2gyxtXfXQ44jWslbmOjN8LHcooRaR1tsmIc9+wfrPAZvAqe1Ao7UafyXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=z6RScg+0DTqRfvgpQGSGTQ8gzkQZ+HYcUlaJCphCNYM=;
	b=kP5rcCCsD8j8ai15l5CQWPY/LFNmy8HF2HLegNOGneVmD9ru9fdPC7MyWijf57gaIBnu
	 Ap63z9Ynm/gJdr/8sv5Xan4I+GW82QlMSdFzC8EG48/23tuwT0z/Yf2hrrqEVEiSLzcSm
	 VjLxf0YmXxhQ3aZG1j0TbHcn+OLD62DmTug/QKULFzGF084IIvT/pmZbZ2Osxq4KhM3PS
	 5TzVtjMN9LAcHaEY9AmZlC/UPSNbuUm0G+ilqIQvOj1z/ZIHsRM874CPGHOzIhtaz/7py
	 I6PPwbLTTFks96aw4d21ATABoN+enXNM6aCytKUC9Nh5kbkCcFMAZ0GkmaEhjt2vO3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJHu+SnD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C29606A322;
	Sat,  5 Dec 2026 08:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJHu+SnD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 199EB1F00936;
	Sat,  5 Dec 2026 08:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796458506;
	bh=z6RScg+0DTqRfvgpQGSGTQ8gzkQZ+HYcUlaJCphCNYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aJHu+SnDSK/0mtqFGN1LnZiOXX/UuLHDqaA8t/a1fSLe07OyaDCw12zfO5AJR4Oiq
	 zAJv4KO7Lbs3xfyYlZQzlOMNGWC3Mzcaw2v14KaEN9K3Qq42nX2kyNgJUD+k9EPoR9
	 sY2JwTJuYDNvTdhQxzLK1c8lWilKPL/LsCO5snqlA8SGflKSO2fx08HzUU7ESPeyLR
	 yMNRIunQhQisOXq9UKPS3ozGdhB8k0CFnZG7B0ZlnzQsdVN750Z4mChjCmscoGT06B
	 sXsJGAU6o+qszKF/t2/b0MWLldszHExdfnKBWY9qnDuYMehWKrIqqvD/jKDOrLjbQ1
	 eIteCJJZ5wYDQ==
Message-ID: <sashiko-outbox-251259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 2/2] net: phy: dap8211r: add PHY LED control
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Artem Shimko" <a.shimko.dev@gmail.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204081448.3199171-3-a.shimko.dev@gmail.com>
References: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
 <20261204081448.3199171-3-a.shimko.dev@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 08:15:05 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: phy: dap8211r: dap8211r_led_hw_control_get() ignores LED
  force mode
--

commit 85921fb87a4aee5097a4e8dcd4ee62712d18ce09
Author: Artem Shimko <a.shimko.dev@gmail.com>

net: phy: dap8211r: add PHY LED control support

This commit adds brightness and hardware-controlled netdev trigger LED
support for the DAP8211R PHY, along with a dap8211r_write_ext() helper.

> diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
> index 1fe20efd394d7..c6d18312c8c34 100644
> --- a/drivers/net/phy/dap8211r.c
> +++ b/drivers/net/phy/dap8211r.c

[ ... ]

> +static int dap8211r_led_hw_control_get(struct phy_device *phydev, u8 ind=
ex, unsigned long *rules)
> +{
> +	u16 led_reg;
> +	int led_mode =3D 0;
> +
> +	switch (index) {
> +	case DAP8211R_LED_ID_0 ... DAP8211R_LED_ID_2:
> +		led_reg =3D DAP8211R_LED_0_CON + index;
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	led_mode =3D dap8211r_read_ext(phydev, led_reg);
> +	if (led_mode < 0)
> +		return led_mode;
> +
> +	if (led_mode & ~DAP8211R_LED_SUPPORTED_MASK)
> +		return -EOPNOTSUPP;

[Severity: Medium]
Should dap8211r_led_hw_control_get() check DAP8211R_LED_FORCE_EN(index) in
DAP8211R_LED_COMCON and return -EOPNOTSUPP when force mode is active?

When force mode is enabled, the PHY drives the LED from DAP8211R_LED_COMCON
rather than led_reg.  If an LED is forced on via brightness and the netdev
trigger is then activated, netdev_trig_activate() gets 0 with empty rules
and reports hardware offload in sysfs while the LED stays forced on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204081448.3199=
171-1-a.shimko.dev@gmail.com?part=3D2
