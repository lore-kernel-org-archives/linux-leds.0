Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029990;
	b=3ep8TraqOZnzgJkPrORhxpSCSgGUS1S/3OplUiEhyG0MOojlNN6yK8/NtG+DbzEABESK
	 yccEqV6m2d8/ZgGvWXH2oD8cHbO/5VitZa2r6n9ECQ9igdJ4yJICod2FeJdwqZf9s+wPK
	 vjo9rtD6afSc5gApXGpoZYphjku0FSHl2ZSpYpOt7r269ip7/dU8qVH7ITXwbWIA32Sg3
	 q31AjW8OvOntnYMU1x17MvvZ6p0w6JIANRWaKOTqCEmOqFVTQ9QDqUHwxKJiEM0oQ815J
	 kEbYp9JO/RjvHKI8Re4/O7+feBX7aVUEoR0cmsQ7ESJK/Qv/pr4iv1Stpz8PUO8lkDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029990;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=boGDrxIpQRE7gHdBjN3NtcYfxD3bsGYEzC6/ucUZ7Yc=;
	b=2iMhH4aj8kzbF6kQhlGW0kous8nAZscs+2Z2voaqFbR9bzreoxbu2NAnICtBWQIyDjb1
	 iSkmZ/cOOzNnKFKkw8e/3Q+RffYEooel8idCtf+B42LMsERCSIQBfRwab00pIkCxkZONz
	 ac5Ja5nnvpBza2jmPNa4QJ04dbfiyxOZxX0MxcijsRQgGZvQk/FKp9cYF01VH3KNRQr9i
	 0SDGgB7uzXZzc5jstHvbS8bgoXKD6o4B4bNcLfpy+lyQ4G4THveZb8rIgxBPaUOIaro5a
	 5CxWQFcxdmVJ5KHZolaP+7V6McJYWq14CW4CGFWlVaMMkK1iYuJXNYp3j0yF749s4/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=FiBTWVA8;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85B8606A31A;
	Fri, 11 Dec 2026 22:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=FiBTWVA8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=boGDrxIpQRE7gHdBjN3NtcYfxD3bsGYEzC6/ucUZ7Yc=; b=FiBTWVA8MNA1CW7sthUcl8uDt9
	JezrU7CinDbTuS1Sj5bK09dF79l4G3Q7iFgSKOLZFyXK5ZK/cDNrRhgVPgrFzJtaNplqBLwxB4lNo
	TJTV0ubqgRBe+k8s0NBVPaUnPqt+uG20nADu1f2WDVX+DVGwLflyiJxtw7B+fEpqO5m0=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xc9aR-004guK-IU; Fri, 11 Dec 2026 23:59:35 +0100
Date: Fri, 11 Dec 2026 23:59:35 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>,
	linux-leds@vger.kernel.org
Subject: Re: [PATCH net-next] net: dsa: b53: add LED support for BCM53125
Message-ID: <30e1478a-1fbb-4ed1-9a03-d1686d097eaf@lunn.ch>
References: <20261211-b53-leds-v1-1-7570fd4b1a87@telaak.dev>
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
In-Reply-To: <20261211-b53-leds-v1-1-7570fd4b1a87@telaak.dev>

> +static int b53_port_setup_leds(struct b53_device *dev, int port)
> +{
> +	struct dsa_port *dp = dsa_to_port(dev->ds, port);
> +	struct b53_port *p = &dev->ports[port];
> +	struct led_init_data init_data = { };
> +	struct device_node *leds;
> +	unsigned long seen = 0;
> +	u8 num_leds = 0;
> +	int ret = 0;
> +	u32 reg;
> +
> +	/* The LED maps have bits for ports 0 to 5 only */
> +	if (!dev->has_leds || !dp->dn || port >= B53_LED_PORTS)
> +		return 0;
> +
> +	leds = of_get_child_by_name(dp->dn, "leds");
> +	if (!leds)
> +		return 0;
> +
> +	for_each_available_child_of_node_scoped(leds, np) {
> +		if (of_property_read_u32(np, "reg", &reg) ||
> +		    reg >= B53_LEDS_PER_PORT || test_and_set_bit(reg, &seen)) {
> +			dev_warn(dev->dev, "port %d: ignoring invalid LED %pOF\n",
> +				 port, np);

I would generally return an error here, so that the broken DT gets
fixed.

	Andrew
