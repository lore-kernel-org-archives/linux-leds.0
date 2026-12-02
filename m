Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222724;
	b=kH0f17WGfO6n0v5BQDw5l7376+iBoH0qtckSbkF0VLu0Jg6MGqa6HSHaBHjrldBSio4t
	 Ty+ZHnmftNksCgpKYcuHTmIBi3UoyuXFbTmSyH4bM1mjDT2BcPW7ZCzZwToo79bRm8K1w
	 Uzi1HVDA5cBBmJab7b6yj0q6ND0ItR1Nnua/M9ebIhzIdC50/3cVWwO274T2ZX0QGdPmU
	 6H+79ccgIcqy1wihtEBIIVooFjk9qvlEEjaQyvp16DoNH8KzmyPUzQxoBK6sb41XNsBta
	 Wk9LZaqx2emYIzuWKGJrz6Q+veOfhFS5F7ezjbGRgJaVaccStGD8Z/xmaiwsje7bzYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
	b=jNdbcjAnAKi8z7tRXFHLepO7HY1TlLqOhxTWvssIcmpgy9DK5sQORIdmYONB0C7AgxcO
	 VOSYIpbN3luNUlE2palb2cU3Hi/vBIAt9XnRtUpuIDanneFHaQxWO7GmoSn10YSEqklGb
	 W2B/mFJfG6a1LhGrFfYrvPaq91a1LJUI+HfJDqpg37l6H9v+rmB969VEjpqmYUesv+Kpt
	 GRcoSsGpOkbQYH9msf0TLmKq3bwt1mkpg6Kgcc/OSGJwUfsn7Pr8Mq+Ow1iVYHLuwjnvR
	 Lxc/Je7YlKdkOD2KnGsCqa5hJmOXlLL5M4YR/OXyZSKujtxrj5QAzgfH3kZ4+zEHdNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd2Sttb+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33133606A31A
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 14:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33133606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd2Sttb+
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5118deebcfso1980586766b.1
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 06:45:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222722; cv=none;
        d=google.com; s=arc-20260327;
        b=nI+9vZhRFM5aYU7WmVniNNH9+loUCUjvdojXwKIY4IpzWM6uixHsmwKgOlBeNqw9iW
         gFGZZvLimu8p1QkmGx3Et7oUnW4mIfGSzo5vLJfpWh0a5yshteY8dC5CfF+3xMShrzKZ
         80xQA6RsjV8LB0Q/WVGNBbQBrulk9PZf7hcucuxekHIbUrAwOq38x07lWTJkAq3FmqIT
         yVzUCC03eBee/o20GJnpi+xkOfJHPBf3rN+fi+ioErEyXW04f4RAw+m8uOfWLa2czX5J
         A4qT7KfKn0YLPyJdNCWl4wGDiZQXYNwUT7MS4TP+zcrMDqry9JxE7WfWVyHfMme2Os/S
         twsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        fh=Ysyzt9hbsq9bprEO3GgZ5iz5XPB4tXRMXFi0eWi83pA=;
        b=I+mpgXdgwatAcOleX/UsnYhRilt3WhhsbKl/CiX6zwzoHSIQhYzOsiestOpmDh1MPw
         O7EJNbwRT77cL+7OQ5LfW829RFZD10VCa0cW7sjMv/yQIxKvm1XmavNT+hMIPzt739eQ
         bsgQq8RWBAoZSNdI7b3JbEe7CGATUE9k3w1mmHrPYXdufkUGtDsm5nTVzvVQwjJ5bbT7
         SJPV7znBskYg5UpjlZ9LZXiHHblwmQJMQFuxf+ULiERRn8x8T48bC8GVNrAbqgy/ZRCM
         9ad/mBCMGGieBqXu/azd6GIxTwaeCYbuKHrFZjDoDCJGd5QVqPZcWo4vOX/S/jh3/dab
         8ebA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222722; x=1796827522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        b=qd2Sttb+IiA0eT8Vo+YfXE0tDYlAKhpzysBlhRsP+HLS83dftvX3J163UJLdZ6Vx5q
         gvuR65xK7Y7HQA0kPk/oiqLVk2oVOMGQRXk6JWolrq1SmqHU5Hwdu1oogK/gDuUWbxV5
         XSUaRoqbDphpAAkGxJC3INUW9TcRlXDyTkOr3ItAkE2qDTdgoGDniR5MS0BUJS7WuWv2
         Luc0IUiGVtkgHCSYtJZean0czybK51nH3nGJbI9eNZPPrbDR8OJOSvPyA83LCJB0wfMB
         gamRuV5auf114ioaCGbC5ZVQpjXaG6f+Qs18WBwTT6moFpWd2fh6XUZgysFV/CU76Ge6
         028A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222722; x=1796827522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        b=Tjx5IjMCANWnypzLwDiGZ1VZJOeXYNmt09N6CqLq9ghYKxbFmhiB1FJOTk9op+XfgO
         1+FC1GGZPUiQiKLfHMOpXHdLunzQGkTAFd00xxM+uWmb4q8uYV+KDfOReAA5/e9ACNNi
         jaBByaBXaTPmL2lsW/Cx/wrgA/98Mgf+LqgyzUrZXRPPMS06q3vExbeEFARuW/ZWsbk4
         /w7goT22ZM+UWyNl3d2WprkvZ3ntKcfuVvZqCdDFt7ZAJEl+Kzz7xATQkWcfQX9SJbNN
         e62LV+Q1vQHcrdAFQwVGV/9+VvsA4LvB2U5QROjv5bezDrptvdjW6DrAMuJ6WmsNdZgW
         zv9w==
X-Forwarded-Encrypted: i=1; AL+hErEQHXrS7sUYlZgBitnISQeYjo2eFZ0+sJgh+ZEo4IZWcuu6uld7sNOESxzfDNOfeARqDJU6blBr2sa3@vger.kernel.org
X-Gm-Message-State: APuU4Z/RjX9EJY1VOQTN2XwkuY/Y4I45upaxlHuLv3z480yZ4gc9/ZWh
	QUa+m1je7q3E3BPMs1KpC+adKDnRDOlixpKUqrnqjZVCE5cFSlQMXTYf2BGIktGbADVb5+8WQKS
	TSupfJJnyqH/HYfrjUurGnRnx3HQNils=
X-Gm-Gg: AZFdTZeOcrchFiZZ4YkZTMqR/CeKDdccSESm/v1uuR5LhSIKAgtSZyL9zRJgGJBgP9s
	X6maYNQp5l8qBUmXCe+6BMfsJXEjjukB2KACQ/i33fA09+s7BSqEjK5nPKzNcf4pobroz5kfrsK
	9XT3EF9TYMLLipFsZ/eoFK+GvZwPXLXtufJLX8GPMxpBDScxtBZ+9FXMUaGxmlXOaA1TGnYfBIB
	h/Jvp1X/HwJP/ib9GRe4sdMo9uRNut+2H8tPkxJ/TOGjrRHCLJHbBbub+5zJ5+gR2d26qfojeUZ
	wy23xwrhkXDmMOU43nDGlR87z11mLcMBonEBeV72S7zbOzijMj4lLKhwMIHmrK2w0F/3ultbotO
	aXAZ/nj7cP2HNPvhDviIirg9T4VPKF9Shddp4UQ==
X-Received: by 2002:a17:906:81da:b0:c51:1d9a:323c with SMTP id
 a640c23a62f3a-c513a88b0d1mr2627973266b.15.1796222722017; Wed, 02 Dec 2026
 06:45:22 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127063708.3074433-1-a.shimko.dev@gmail.com>
 <20261127063708.3074433-3-a.shimko.dev@gmail.com> <20261202-vagabond-metal-hyena-8a2bfd@quoll>
In-Reply-To: <20261202-vagabond-metal-hyena-8a2bfd@quoll>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Wed, 2 Dec 2026 17:45:09 +0300
X-Gm-Features: Aa3M54o_ewgoC_avJGMnXc_ErQELb3oFJxxkc4XCGMte6lecyKQB0BzC0lkbrWw
Message-ID: <CAOPX747Csn-J_pBnDVQCNfxymw0_6DRMC+9-e4QrQuqmCJWgQA@mail.gmail.com>
Subject: Re: [PATCH net-next v7 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	maxime.chevallier@bootlin.com, pavel@ucw.cz, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, 
	netdev@vger.kernel.org, andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Krzysztof,

On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On Fri, Nov 27, 2026 at 09:37:04AM +0300, Artem Shimko wrote:
> > Document the optional "leds" node supported by the DAP8211R PHY.
> >
> > The PHY exposes three configurable LED outputs, each of which can be
> > assigned a color, a function and a default trigger.
> >
> > Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
> > ---
> >  .../bindings/net/dptel,dap8211r.yaml          | 41 +++++++++++++++++++
> >  1 file changed, 41 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml =
b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > index 4cd0f9730d95..84efee27400e 100644
> > --- a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > +++ b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > @@ -20,6 +20,7 @@ description: |
> >      - IEEE 802.3az-2010 Energy Efficient Ethernet
> >      - IEEE 1588 SyncE support
> >      - Internal packet generator and checker for link diagnostics
> > +    - Three configurable LEDs (link, speed, duplex, TX/RX activity)
> >
> >  allOf:
> >    - $ref: ethernet-phy.yaml#
> > @@ -45,10 +46,31 @@ properties:
> >      maximum: 2250
> >      default: 1950
> >
> > +  leds:
> > +    type: object
> > +
> > +    properties:
> > +      '#address-cells':
> > +        const: 1
> > +      '#size-cells':
> > +        const: 0
> > +
> > +    patternProperties:
> > +      '^led@[0-2]$':
> > +        type: object
>
> missing additionalProperties/unevaluatedProperties false
>
> missing $ref to led common schema
>
>
> > +        properties:
> > +          reg:
> > +            items:
>
> Drop items.

Thank you for your review, i'll fix all the above in v8.

--
Best regards,
artem
