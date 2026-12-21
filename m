Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849799;
	b=0zSLTf0Qxk+C8HqBncdAAkEBiJN93gEuFssYyeQe8MxdllzU6j4iH34TLa/Ox166E+9K
	 EJD5BrKgcXr6q9neihzVz1KlfAJt9lIHTV3RnBfVPCYiM9a96KYr1exzuwNxTBvoOG9nn
	 KECEhl2WDf1iIxfEdqm5uzBl4Uo+czeJs1iVvZJu0t+fj6/cdOOQ0hjXd7uY4KHzxsv/j
	 ubLOW0CZ687AaVLtRyeEmay5bNqE6Np42M8V7Qgtgq9f405gW1frpLfhapg/V2PIAbk2T
	 AnvsNI5211vNn/tcVjyOEiAIEOD+Ejm7rjE05JL8jHbt5zi+cOxj1D2HYVwL+5Ag50w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NEfSBDXnC5HYyNvrJn9fM3x6/PMW/qfr2hRd78USEaM=;
	b=YJTv8b3MYJbsQQlnSx5s1IY5LY2xnldzN5q/27j91bMowt5SSOTdfgMau6fk+GehiVYO
	 glvfkEYjF2yCIld/XMx0xYurDGtscEwj4QpXfgZJLWz4c40rWsX9wl6fMf7zHJUR4Hk17
	 7BJkCnqiLR0SVgQJJyxwVtCUBsy0QvjFZan52bjllCIZpn4pHljrQQnE0PBxENC4ZTLAB
	 HRkNR+a6jjh8QizJC8uQ/TDz5j9wm3P0YrJM+wXqzY2M26nkKASIS2YQR6Y5wiKkdW609
	 keLd5tPIMo+cQeiJ7RhALHZJoXLLPOCkDFIUJbGVJN9+6DKu7iOHkrZj1oQSMBOV8Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNm+nBCs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887FD606A332;
	Mon, 21 Dec 2026 10:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNm+nBCs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D56A31F000D9;
	Mon, 21 Dec 2026 10:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849799;
	bh=NEfSBDXnC5HYyNvrJn9fM3x6/PMW/qfr2hRd78USEaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NNm+nBCsn6+biioJT8eZzztfgstgGk1lcAlFVJ4ELyjwLNeQ+vk/FJCtmFGFVM94R
	 KbLDvRHMZd105n791a3TDdOwByG1XOkClMW+g16NiOYYJL05eZVNyh6ZeGXGYQIzM+
	 quysGbqAKYLOLka+sLL0rDj+5X0PD6iWdJxMqf3xiXxy9hCvG9MyQ/P2ymcehFkaKD
	 ykkFt9mOyFBM534ON8geCTczd7OyS00h2YkAEaygIn7G5bQPGhuz2e0XdFRqZEUNZJ
	 JPZVjLAHTCb1to7R2VEkXtnBZNQJuFQlnqTfWCmgPYlxIYAv9seOmb2UuCPG7qEE9Z
	 brwaQ3ouRuMvg==
Message-ID: <sashiko-outbox-281499@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: leds: qcom,spmi-flash-led: Document
 PMI8950 flash LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261221-pmi8950-flash-led-v1-1-47b6344ae892@proton.me>
References: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
 <20261221-pmi8950-flash-led-v1-1-47b6344ae892@proton.me>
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
Date: Mon, 21 Dec 2026 10:43:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: leds: qcom,spmi-flash-led allows invalid odd 12.5
  mA steps
- [Low] dt-bindings: leds: qcom,spmi-flash-led lacks PMI8950
  per-compatible limits
--

commit a999ee6241508a0b43cd5ea2338de7e457394d6b
Author: Devon Openheim <devopenm@proton.me>

dt-bindings: leds: qcom,spmi-flash-led: Document PMI8950 flash LED

This commit adds the qcom,pmi8950-flash-led compatible to the Qualcomm
SPMI flash LED binding, updates the module description for the 2-channel
PMI8950 controller, and adds a 12.5 mA step range to led-max-microamp.

> diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.y=
aml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> index 3bfa24ff58cd5..cff116d171fad 100644
> --- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> +++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> @@ -12,11 +12,12 @@ maintainers:
>  description: |
>    Flash LED controller is present inside some Qualcomm Technologies, Inc=
. PMICs.
>    The flash LED module can have different number of LED channels support=
ed
> -  e.g. 3 or 4. There are some different registers between them but they =
can
> -  both support maximum current up to 1.5 A per channel and they can also=
 support
> -  ganging 2 channels together to supply maximum current up to 2 A. The c=
urrent
> -  will be split symmetrically on each channel and they will be enabled a=
nd
> -  disabled at the same time.
> +  e.g. 2, 3 or 4. There are some different registers between them. The 3=
- and
> +  4-channel modules support maximum current up to 1.5 A per channel and =
can
> +  gang 2 channels together to supply up to 2 A. The 2-channel PMI8950 mo=
dule
> +  supports up to 1 A flash current and 200 mA torch current per channel =
in
> +  12.5 mA steps. When 2 channels are ganged, the current is split symmet=
rically
> +  on each channel and they are enabled and disabled at the same time.
> =20
>  properties:
>    compatible:
> @@ -30,6 +31,7 @@ properties:
>            - qcom,pm8350c-flash-led
>            - qcom,pm8550-flash-led
>            - qcom,pmh0101-flash-led
> +          - qcom,pmi8950-flash-led
>            - qcom,pmi8998-flash-led
>        - const: qcom,spmi-flash-led

[Severity: Low]
Should qcom,pmi8950-flash-led be scoped with an allOf if/then/else block
instead of sharing the global current and channel constraints?

Adding the 12.5 mA branch unconditionally to led-max-microamp lets odd
multiples of 12500 uA pass validation on the existing 3- and 4-channel
PMICs, where qcom_flash_register_led_device() silently truncates them to
5 mA steps.

Conversely, qcom,pmi8950-flash-led still matches the 3- and 4-channel
branches, allowing 5 mA and 10 mA torch steps up to 1 A, single-channel
flash-max-microamp values above 1 A, and led-2/led-3 or led-sources
indices 3 and 4 on a 2-channel controller.

> @@ -64,6 +66,9 @@ patternProperties:
>            - minimum: 10000
>              maximum: 1000000
>              multipleOf: 10000
> +          - minimum: 12500
> +            maximum: 400000
> +            multipleOf: 12500

[Severity: Low]
Does this range allow invalid odd multiples of 12500 uA above 200000 uA
for led-max-microamp?

PMI8950 supports up to 200 mA per channel in 12.5 mA steps and splits
current symmetrically across 2 ganged channels, so values like 212500 uA
exceed the single-channel limit and cannot be split into 12.5 mA steps
per channel, causing the driver to silently truncate them.

Capping the 12500 uA step branch at 200000 uA and adding a separate
25000..400000 uA branch with multipleOf 25000 would match the hardware
and the existing two-branch pattern used for the other limits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-pmi8950-fl=
ash-led-v1-0-47b6344ae892@proton.me?part=3D1
