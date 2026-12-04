Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387845;
	b=H+WJulZCnd4DmMDcMTjAV0GIR8RSrTPujrXSTmMvW6+maeYHQ3w7JNwZs9AJUYMajgRg
	 FnqhYMjbvTv9vdig2ZMrHdxoG2Oj+RLcxIA5Enp5cVSGohdB5XvjGPxNLZ5uxT36w9oTK
	 uwodPAV9ojOTpcFZfHixEGZ+gmt5ww9xvqORX/eWnH3nHkpH8PYeJMA1tvACbaVuzp5rZ
	 r/yjCReilzi87jDxjvywnVKLy8ELHYcAEV9Vzrj8MMuLXvbJgxpf/Sj6Pc29STk0zhmcZ
	 hYmN4a5p49zihaR7tLZfqznVJ5OVfxUCF39hgzjno8uNUXtTTERFMFVcxGX+WFILyjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wN/li2bCcLXCI4LPuVjgefgoZMs3Kz+IcjQnk58tG9Y=;
	b=Ide9aUmfqBwiNrTq52PXOTYKXr2cW1bUzatRISU6R/YTO9EDs5XbJCNiyAQKNlFRsSnw
	 ZNDZzULmIOW2RlLSyziPZl4PgprxCsBVbvOlG6ER/pWhfNe3P/SnUeLYxkfg8/U0X04u2
	 RTublsJUbOwP6+lofQMC97+JdEASkm5iswzo1mp2sInH8rKDBcq7GNOSCKaHVDfxnZ318
	 CbVk0Dnoub3edyu6fCWlhrx2+EtBGg99X6eOp0j5ji8jBjHoU2xly0RnFcHKonflPczk5
	 aZRWmvMRg6dXQqxVLS3xZjGQpP5x/DYiwW8qHHRbu6dgXh7olGpfkjq9/1vZwVdQN/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jnk9o3/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1D7606A322;
	Fri,  4 Dec 2026 12:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnk9o3/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98281F00897;
	Fri,  4 Dec 2026 12:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387845;
	bh=wN/li2bCcLXCI4LPuVjgefgoZMs3Kz+IcjQnk58tG9Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jnk9o3/+apad2xZlnlx/6/l0RtBvmPtMV3xnqelmJDZTz13km9gjFVrL1SQ3xf7fl
	 zlrRUiNi3Dg2SGJR0Jzc7KpcLax07u3uNgOBTO/r4GqSCgrqcRdmTzJ0TaxK81VVd2
	 Jiv92WkZnfPww7tJEwNPQdXaeug7h5XkPSVCV5uzgX5gWPIzbbYqAL7URYsnuYbKyi
	 gsgCRm/v09IwpHj1V+xljaqlmYie3M4jd+zQaogvGINxDANKia6S2d+OV7/CGbUtgH
	 lEqnsiAXqe9CQkKCrohB2A8CT7gg0Qs9w2oACaPndTWd+QoEcAzuNKovDOy4xgO4G7
	 Sdbp2cq7F7ltw==
Message-ID: <sashiko-outbox-249815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 1/2] dt-bindings: embedded-controller: Add synology
 microp devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Markus Probst" <markus.probst@posteo.de>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261204-synology_microp_initial-v19-1-33fd992bf049@posteo.de>
References: <20261204-synology_microp_initial-v19-0-33fd992bf049@posteo.de>
 <20261204-synology_microp_initial-v19-1-33fd992bf049@posteo.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:37:24 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: embedded-controller: missing parent serial node in
  example
- [Low] dt-bindings: embedded-controller: 2-space indent in DTS example
--

commit 8fe6bccc5e36d162abef34bba8a8edb8b0eef808
Author: Markus Probst <markus.probst@posteo.de>

dt-bindings: embedded-controller: Add synology microp devices

This commit adds the devicetree binding schema for Synology Microp
serial-attached embedded controllers found on Synology NAS devices.

> diff --git a/Documentation/devicetree/bindings/embedded-controller/synolo=
gy,ds918p-microp.yaml b/Documentation/devicetree/bindings/embedded-controll=
er/synology,ds918p-microp.yaml
> new file mode 100644
> index 0000000000000..a441018843224
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/embedded-controller/synology,ds91=
8p-microp.yaml
> @@ -0,0 +1,100 @@

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    embedded-controller {

[Severity: Low]
Should this embedded-controller node be nested inside a parent serial { }
node?

Documentation/devicetree/bindings/serial/serial.yaml requires
serial-attached embedded-controller nodes to be children of the host UART
node.  A top-level node will not probe via serdev and bypasses serial
child-node validation in dt_binding_check.

> +      compatible =3D "synology,ds923p-microp", "synology,ds918p-microp";
> +
> +      fan-failure-gpios =3D <&gpio 68 GPIO_ACTIVE_HIGH>, <&gpio 69 GPIO_=
ACTIVE_HIGH>;
> +    };

[Severity: Low]
Does this DTS example need 4-space indentation instead of 2 spaces?
scripts/dtc/dt-check-style in strict mode rejects 2-space indentation in
YAML examples.  Once re-indented (or nested under a serial node),
fan-failure-gpios will also exceed 80 columns and need wrapping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-synology_m=
icrop_initial-v19-0-33fd992bf049@posteo.de?part=3D1
