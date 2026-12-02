Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255127;
	b=b5f5sBulWExtcSP55wvGsBCtj7pJDY6/+t5EJpOtui2CIkaYodGWw6W/eL6kXj0MAXOe
	 lZzSAOVCLrAvw91yq1PPNc67pNJr/MeWJextlgtKN0TUXswCODij1P8vkz5Dp4G7UyANm
	 Cjkz058OlDWlG8dHJvpcTnadxOyBzQ/tOjXMboxQA5830q2Urz2tWlYQzHOm1CpWpv1Os
	 N8HuSg42uGsFFygggL3/Z5c1bIrWHYNKtwlbsU6tumTigowjVSwjKIPmLMgIU/x2jFqKL
	 +nWUtWUF73UtqHvPELaqIUnXoK2RS++vKc99Abub2TGGWNHHqdIwx+cr/a4RJkRivCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255127;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IMuyln4mhrV2oup5LI26A04wQz6Xw+76+Yxg6po7i64=;
	b=0gqP6xemwandi424giExdvGU9bEgca0/34Zwb0tXOZuPelMyf43XqJgVWNsNN3sNVpAc
	 5P2WIGwqYvAvwHvAPe1nsDBxkxPWUxmnGsONiC3fWgVTo7UMrbZbzePfwfrPCBcXTDRgG
	 5lWrwaBeRq8YR6tmNM6Ah1kQjZeemWHSu2CNjRUQ1ygQeEb6tkJt66FVyJ5CM6kM7g79h
	 RZgVYTMTyP76myAfOkVOwlWBfatY+EyxTYs4TiFlD5gK8o4opBzdIrbAgwnS8ndRSvNj2
	 YFzxTIApwMZHJONIE550UfZOGhBfZocJLln95tftDe1YbHt9JxR+3xPrSY/lvyAddGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=DkuPfSaY;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3E1606A32D;
	Wed,  2 Dec 2026 23:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=DkuPfSaY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=IMuyln4mhrV2oup5LI26A04wQz6Xw+76+Yxg6po7i64=; b=DkuPfSaY1XJGftvB58+dKUsgQM
	pypMw1Qfq0GUW1uXBDE/mn008XlRCgFtzfkv7t62pljygkpSMbgL4aUAA//tZ7ml/orL96/l8/SuO
	Se88GXvwxNR7rhwofl2CPPXB3ujiK1pSQk+6fL1rodMFH9Gt5v6uzdcaK3GCF075FtoE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYu0R-002ubA-Sd; Thu, 03 Dec 2026 00:44:59 +0100
Date: Thu, 3 Dec 2026 00:44:59 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Artem Shimko <a.shimko.dev@gmail.com>
Cc: hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	maxime.chevallier@bootlin.com, pavel@ucw.cz,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org, netdev@vger.kernel.org,
	andrew+netdev@lunn.ch
Subject: Re: [PATCH net-next v8 2/3] dt-bindings: net: dptel,dap8211r: add
 LED nodes
Message-ID: <6bead654-3177-4326-909b-c7b52fa4a4ee@lunn.ch>
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
 <20261202144329.3167956-3-a.shimko.dev@gmail.com>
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
In-Reply-To: <20261202144329.3167956-3-a.shimko.dev@gmail.com>

On Wed, Dec 02, 2026 at 05:43:25PM +0300, Artem Shimko wrote:
> Document the optional "leds" node supported by the DAP8211R PHY.
> 
> The PHY exposes three configurable LED outputs, each of which can be
> assigned a color, a function and a default trigger.

It this needed?

>    - $ref: ethernet-phy.yaml#

contains:

  leds:
    type: object

    properties:
      '#address-cells':
        const: 1

      '#size-cells':
        const: 0

    patternProperties:
      '^led@[a-f0-9]+$':
        $ref: /schemas/leds/common.yaml#

        properties:
          reg:
            maxItems: 1
            description:
              This defines the LED index in the PHY or the MAC. It's really
              driver dependent and required for ports that define multiple
              LED for the same port.

        required:
          - reg

        unevaluatedProperties: false

    additionalProperties: false

It seems like you are just duplicating this.

   Andrew
