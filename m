Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796283054;
	b=3vNG7pfSgNLx9eZeYrGLOm6zURbpVbtFGGr1FbHCmxJ5LSKLtKbN/eWDM0xX4RPkIXRG
	 /w2SkxgY07/z86w+F+8xsHoRee/Qn3wH1Z0hvV0bfhzxr/h4x+CnTrixMIdWlnPzpnyJV
	 Uvh4gutJA7XKYMRksbvlT5TeRRNPOEuKxfxZeVVNqRcQLNR4Fp+GkMjTxELFztYw0K+ti
	 /GRMLys+FNR6Q8jp1nmh0Gj2Dh6t1jE2BGr9DSJ0vxD904kVJDEW2ESRYHKiZf0IaxQin
	 OoAyoNADcQnL0bpt+aVaQawFoq3hO28Ouw6GWWqeljc0h7ZMjccBVI+BIgGAsVgDzTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
	b=yQaRkQuBkb6c6ik6DA4g1yTUT0sJXSqurcfwKLadg+eC4rmUX6F10fPB9c0rK/ty+w2Z
	 Qtn4B/n4zB1meUkNJBWxXtqkA+pvu7Lgx41jV9w1Go1OBDmyLm/rxFaknwAjm/M/zl6Vd
	 M+9BqG7vX00lX/HCVGr6SQwE/gm6NLYX1ugX+mDjbDuy1anKcyBFiODMii3RSc999XQEG
	 7UpnYnAjoIfQttoD5MHKkC4Npsn9OHEZ9vCTFkkDZ0kFGeVPx5SwiFaq1FiD9zJq1Tvv7
	 x8cQL9S6l6SX78eFZenHVQw9RDx0fyfdQnhT/CXfu9KKvfzOED9wEgMze44nmKqOwpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDZ2GqSD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4520B60A2602
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 07:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4520B60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDZ2GqSD
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c511c0e2826so1639316566b.0
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 23:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796283053; cv=none;
        d=google.com; s=arc-20260327;
        b=tD5yAnFGKka2kMDW/1VVVYhgiJSWwxzGOMHWzYhphp3IExN6fnOAtKEl/RW1MGApOu
         kIfFWLY9bmO3+IOrT6myQ+aVEXidHv2AEnEgSvkDjnk70jnohNbeGCcNWBUEzcalP0BP
         WIyQtQTxvV8BT4rD01Vp2JGImwdAZHy7mg2hpA+mzSbDm7jP5EKKb2pgzByfyVagNOEy
         Kd/twpA863KE8j0Rcz8Ypn7MERyDz7T+bz2zgIu3s1AuAb22udSgoSeio4gailmrvU5G
         pQKOE9SbH/3vO20tih5n9GkTDYdpFmzogmz4nKWiyhxwFuNNrvr7nYCYyJDl3zWqr7Vt
         tFTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        fh=lJzEOhcJ9++LubaVUG5brepRjzHnxhOqtEd+KNq2/4I=;
        b=XVnrbggS+K+WOebt+WqkuZpxVzt/vnUiLJ/yDaxZUw/N/O4aKZ/kKNPIact0gR9UbA
         s2OJG6fsDOgQ+zKdgojN0s56BGLkAVrPjqBZY5a6iiZ1fBdJV296xO9RQfXhLRnU6LZ+
         Kxit4pItoqJ7/con2jZMnZxe0Iky4e+k5dE8scWeFc5UzVzGIWvtKAWwrLTAnMq1Y4G0
         YLTtsQTH6TO+RjtwryB2wBnAgPqG1jJz0nqIKhW3EA95FPL/+9+o+QF1ElBXb63SAN1N
         bCaav+aMvT08bBA+K9+w/n1YSvtFzwVgNDI4+SG2aXm4EokFqewstUTjZza56ZRQYFT2
         WnfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283053; x=1796887853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        b=hDZ2GqSDxfwJW5QRM5Tb2vcF0B01gTQMGLefmqa8LW5pC3c4sNmANJ5zWnFz/EMngu
         5ZaILuvLLXi6on1m3F+Rj2r2GBG6F8mpoaGynLv0PxuWtejdGOC5X1Ucf0SDE5y/J7xu
         Xfi0hWyGNBjj/uBXq1ZOKB40w3pmOMvlwhVHqjCULyEO1LKcejDv1i1+n+TbiAaeMrm8
         ybg6l8twQ79nl7d5jHyhG7anDRNMBGPiQgUvBt/fVzSZ2CftIoQgJoFHb7GtSb5+Fxf6
         MLIRTtOUC//YoixIfWV0M/ivNHA/Xf+var31e29qZRNe4q8fUv23m6SkMMFZPbaS6EXL
         uDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283053; x=1796887853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        b=27PPNK/2Ayq1KqlwbOOeJOK7LwKqU2iulCq2uIU5aqAJDHtJtJNoUm/enLIC35SXze
         fUSd97QihlHuBWcsApHLMmyA3vln+B8dDFkFY7sgxWGjlkjK4htFe4viWRXFhFrqBvZ6
         Cq1NHm5iB1fzR5GtWHvAIU8F9psuHhTbDQJtWunOQ4/L1ocrBwDHwXYllByYiOYJHWI9
         ZL+H4TPe8+/8rgOhQ5DxqDlPlpQhid720cg6BBJzMuNBWGabjyxFjP9plyaEHX9j7OlI
         yQD69vt6PBdIBq5o/Ie74ZVmL6vLEChIBm0P63dJZ5G6vqVTWSg8zrpcT/cWLgXF1QY8
         WiLw==
X-Forwarded-Encrypted: i=1; AL+hErFPTP0FxmqaIDYZpIoNaVs0SWh4tSxIAeDkJ8LFIzKaBYzbQMLZZYBb8t8aZapEICjipw6tLqQboLB2@vger.kernel.org
X-Gm-Message-State: APuU4Z93D05R+cpBrkrF41WTRjXkQ+mz4SWtOSOhPDKzhTdZ5Cp52jra
	HAMIeFbEWmho2NXDESgqWKe/iRl5JtTf7MZyT42TwGwKFlRkvKK0pQqbcc2qOlbO4Ys3B3PhoPF
	hbVmn3wL8UDIWI4gK4hs3OjwogcF54WRl9bdX
X-Gm-Gg: AZFdTZfRbsD+n4PkkQAvQFD4pdb2qd0T+wsgA0vll29jlXZ4D2MWP9oF+oPpLhrtwuq
	4KP68jr1QcLc7BFDaJvXEgaXRQupEPKjQ+UVlmO+Qk+I2C9oEe3mcbZXKHjDBbztsYPF/AsZUC0
	8GsQ5h3EHMWa8BSEi8426+tEpUR0Wt7zL4qwS5vhAU9KSvxGHGLRjTzW1zgINWQ0uyPXJxNMHoI
	/Oo+6AaZyIarqYb6rJUWZ0EnC2GjpT2rYP4rfUr0WNfb15MMZGt1noYMTVQ+O3OGTmqnhkgilqO
	qpc4ciqs0HC8aDbQ9GwXjuExK3aYyOyVZLuicmMqIRNEfM0tDTDXHNKT0ZOoDYesu0DIOeysxS9
	KUunaxp9blyRHQ9OhbnB3Bfd85QOVyTG9hQX4rA==
X-Received: by 2002:a17:907:1b0c:b0:c51:e6ed:9e0c with SMTP id
 a640c23a62f3a-c51e6ed9f6emr1435486666b.12.1796283052603; Wed, 02 Dec 2026
 23:30:52 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
 <20261202144329.3167956-3-a.shimko.dev@gmail.com> <6bead654-3177-4326-909b-c7b52fa4a4ee@lunn.ch>
In-Reply-To: <6bead654-3177-4326-909b-c7b52fa4a4ee@lunn.ch>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Thu, 3 Dec 2026 10:30:40 +0300
X-Gm-Features: Aa3M54orhhWg4qLKwoH2VQPwEAYExSF3hC4NvRp8vtZn8eDonszx2DlDJT34Do4
Message-ID: <CAOPX744wYc7JLrjcePWWpAyU_Uzbd37hsxBfjwAmUYRwu1nWow@mail.gmail.com>
Subject: Re: [PATCH net-next v8 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
To: Andrew Lunn <andrew@lunn.ch>
Cc: hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, maxime.chevallier@bootlin.com, 
	pavel@ucw.cz, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrew,

On Thu, Dec 3, 2026 at 2:45=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Wed, Dec 02, 2026 at 05:43:25PM +0300, Artem Shimko wrote:
> > Document the optional "leds" node supported by the DAP8211R PHY.
> >
> > The PHY exposes three configurable LED outputs, each of which can be
> > assigned a color, a function and a default trigger.
>
> It this needed?
>
> >    - $ref: ethernet-phy.yaml#
>
> contains:
>
>   leds:
>     type: object
>
>     properties:
>       '#address-cells':
>         const: 1
>
>       '#size-cells':
>         const: 0
>
>     patternProperties:
>       '^led@[a-f0-9]+$':
>         $ref: /schemas/leds/common.yaml#
>
>         properties:
>           reg:
>             maxItems: 1
>             description:
>               This defines the LED index in the PHY or the MAC. It's real=
ly
>               driver dependent and required for ports that define multipl=
e
>               LED for the same port.
>
>         required:
>           - reg
>
>         unevaluatedProperties: false
>
>     additionalProperties: false
>
> It seems like you are just duplicating this.

I was initially doubtful about the necessity of this commit,
since neither maxlinear,gpy2xx nor other PHYs (realtek,rtl82xx,
motorcomm,yt8xxx and etc) have LED descriptions in the yaml bindings.

Yes, let's drop the dt-bindings patch, as ethernet-phy.yaml already covers =
it,
and the number of LEDs is verified within the driver itself.

Thank you for your review =3D)
--
Best regards,
artem
