Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129549;
	b=TZfhzZjLQL25jIkfSKm3VKpgCoQnq+AqagTAxHmDXWautSciegxM4wACFYjTp3BBMnJI
	 8V8IHrxUqipAqlcGGTJifDHvZHTPIREQ8SEj0N5cW0FhJRr15fxGFB7FP3AyBpWL5/Mrv
	 srn+vNrCgoWtGHsOBA5wOKEskBnC57l5U/SkDQedYu2F6/7Y4WtVQss9/YBSEDNiobOj8
	 uNFeQEJGM9wn/Tu2M3j15tdWFLrNCJb9r8k4X+u9KfYuPDNpQC0R8vQHcpgz9W3MG7/pN
	 OVW9L0jJTXgd07v11cvC+MzrjB7ZmvEBhF0ajKp13gcRjIP+2Z/bSeYTddq+hzpt9eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
	b=HxkhcvoyCIiwHgfyiLo7cy6F3QBkGX5TWDRGhXKbLPfiv3RGbmEwFDBDiaV9n3IeBYgR
	 CHoUnZAMkOJeBDGcnn/1hx9Ob8LqmRNV2hvssThvFpyMRACWXm8YPUy8dIDV45f0ch1Ju
	 dvwFmdVk0vzn6WrvXAdKiSaZgP1vCPIZ7Ks+Yky8ZYFHyt54RLvyY4AdD6Hxig7PorTND
	 lUCjA5Vo7CQbSiYkj3ep6soyZAEzLYY9wyLPq95+kzK7g7sBXHsYzX9jEaK9oCjEco5Gm
	 dHIPurZEWEN8pCF9h5g3IY1v10Vbd9IWpUaM1HaRQTZDVLZLNzg1FmuOwJxGjub4h9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=i8ggl1tB;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D466606A33F
	for <linux-leds@vger.kernel.org>; Tue,  1 Dec 2026 12:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D466606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=i8ggl1tB
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5188e4980fso1015757366b.2
        for <linux-leds@vger.kernel.org>; Tue, 01 Dec 2026 04:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796129547; x=1796734347; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
        b=i8ggl1tBEp7xiH4CSbKFa7BaQiEh0JbjV019gSPzBqNnzlyT8BHU1e3+p6qyUlUyec
         tEV8lDywJcltqcg9yXGhh5YXLULVNq06mDQcjMGCCjy7Ge9zRLhktwrYqQfKwaOZs4mt
         5qBxwAGe2iuu0Zaq4GQHPE9KagJNPQQGaTXoQN7VbXi9PSNONYOq+PjgAMgMJC8ohIDD
         EjEADbaAnLrTtvBsAZiivnMShdhrOGqN1USd+Lluef9BJ01LTHfmPo77zozR46p0eILm
         90iJ0PfAloEnJyzTjnjzz0zlKJMxZSZbR8xRla5pHtu1Yrpo8W1o0mRHuGSfuU0/P2Je
         TXiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129547; x=1796734347;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSqqOmNlhBxTnrg4jzogbckZAEJxlAZFqrmDpSF751o=;
        b=v0rQJyD1hh1zi0asrpND5z4yQXa1U3pvhxGongvyxk03lQGw3WgrA67UBQvbfFZ7jG
         1wQCwlfKhoKZ2f59p2XjS1MNjHWnRMtesSr061cUlogRnXvu1BYYEKYH+Wsiq0qOeYSE
         7bpSuAmH4dATnrClvuPyjtiIEOMPOEAALjJ3LSlrVuI8MjoVw8l6KSDLsnj142QE9w1Z
         vfIecfCL0YZeK4dLg0FSdXzA8yEaPO5kAGMsKyDqP+oHlUgQIdxv5EqYcylq99boAp00
         851m7cCKlVptehvRr/Djk45Vy6Wf+/5WOVmMyRGF/S5L0FPkUf+EawXTS3g6N6GrfZ2F
         Pa+g==
X-Forwarded-Encrypted: i=1; AL+hErGxmHppUF8IZhUCbytvKZmASM3Z8IXNd9S+xuFiAXpTLIIz8stiMnXzwA9XYnCCMRHiBj8kay72yjxp@vger.kernel.org
X-Gm-Message-State: APuU4Z+gvgbeVjZR/K7eOVMk00Z+6ZaNcEUapyEk9wH3Bf1/30uqride
	jJ2X1bsEF3R/xz4Ydr+6iDqmweeu0FBzZ3h+aCEwya6AyxjdTG/6TdDzbybHbZNv/OPf8KPKwGN
	GjuJp
X-Gm-Gg: AZFdTZfUJOgmYvyl2HtX1hfb5AGH1Xxx6mqpQGTRzzbHGdopATXG37hDQDNsB8+lxI4
	wMhiprGalrbxiY8X1NEanV/MXlQkvF2pROnDB3h1GGVTYRBly97lVbcGlzGpQXwAKMAcbmf/SAR
	9aNmn+oyO12k6jimu5lJRabuYsrLDIShnH5BBrdNfJ1PirGllW2G3W+isV7tNmNQvuaA/10YJfb
	D82Qc76m2Qb9PsDiZ9us1yDo1+YfyquP4ShO7Cl7y0tFSTat9GBIwP675KaCHPrNEnfqfBO81il
	c8ZVst6HjML23CNfj2GClF4HZYPYcb1XqZMmZBQ+Ns9gDpmRjSWjgldNo5NUQN/K6N1HqH+ZdEB
	meMnR+puhO2X0QpjpM9NspVc4rcZGp/EKbf+VPJe/XZV5IgHfNrfqtiaMCpZKgkE7rl/7fsgLiX
	pFjyKf1rLS/G/xY3YM/WD72d6ab8HfLq4Ix5avyGo/GnVLakpNIkchYdZ9qKYCrLvkJgrOcARFu
	hZkPUvwCCqL8/S2HGffFBCFXli027aUZRS1F+uvGVBTVKsm/xgMeAWUYyyMvmoipzo6CCkGURba
	CL7/af8MgBSYM0uBsrfarZx3jI5N1pjce82RGx/Hqz3huT9cr8nJH/6LwmP4omYPIUmtp/SMEWg
	=
X-Received: by 2002:a17:907:bb48:b0:c2d:c98f:4824 with SMTP id a640c23a62f3a-c513a9af930mr2726444066b.30.1796129546688;
        Tue, 01 Dec 2026 04:52:26 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm335580566b.52.2026.12.01.04.52.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:52:26 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 13:52:24 +0100
Message-Id: <DN9ES9WQ5M0A.14IHQ8U8RREL9@fairphone.com>
Cc: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <quic_fenglinw@quicinc.com>, <linux-arm-msm@vger.kernel.org>,
 <linux-leds@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/3] dt-bindings: leds: qcom,spmi-flash-led: document
 battery supply properties
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, <lee@kernel.org>,
 <pavel@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261201120403.2467722-1-xiaqinghuan@mail.ustc.edu.cn>
In-Reply-To: <20261201120403.2467722-1-xiaqinghuan@mail.ustc.edu.cn>

On Tue Dec 1, 2026 at 1:04 PM CET, Qianhui Xu wrote:
> The driver (drivers/leds/flash/leds-qcom-flash.c) already consumes three
> DT properties that the binding does not declare:
>
>   - "power-supplies" (qcom_flash_get_battery(): fwnode reference used to
>     locate the battery power supply that backs flash operation),
>   - "qcom,battery-current-limit-microamp" (read at
>     leds-qcom-flash.c:248, clamped by FLASH_BATTERY_CURRENT_MAX_UA),
>   - "qcom,battery-voltage-min-microvolt" (read at
>     leds-qcom-flash.c:256).

All of these three claims are completely bogus. Either your LLM is very
badly hallucinating or you run this on a completely different source
tree.

Regards
Luca

> DT nodes that wire these properties therefore fail dtbs_check with
> "do not match any of the regexes".  Document them, require the two
> qcom,battery-* limits whenever "power-supplies" is present, and forbid
> the limits on their own.  No DT or driver change.
>
> Found while auditing a board that enables qcom,pm8550-flash-led with a
> battery-backed flash.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates recorded in the send report; the design decisions and
> any errors are the author's.
>
> diff --git a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.y=
aml b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> index 3bfa24ff5..e65630d8d 100644
> --- a/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> +++ b/Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml
> @@ -36,6 +36,35 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  power-supplies:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Provider of the battery supplying the flash controller. If the pro=
vider
> +      exposes multiple power supplies, exactly one must be of battery ty=
pe.
> +      The battery must supply open-circuit voltage, current and internal=
 resistance.
> +
> +  qcom,battery-current-limit-microamp:
> +    description: Maximum battery discharge current allowed during a flas=
h.
> +    minimum: 1
> +    maximum: 4500000
> +
> +  qcom,battery-voltage-min-microvolt:
> +    description: Minimum loaded battery voltage, including the required =
droop margin.
> +    minimum: 1
> +
> +allOf:
> +  - if:
> +      required:
> +        - power-supplies
> +    then:
> +      required:
> +        - qcom,battery-current-limit-microamp
> +        - qcom,battery-voltage-min-microvolt
> +
> +dependentRequired:
> +  qcom,battery-current-limit-microamp: [power-supplies]
> +  qcom,battery-voltage-min-microvolt: [power-supplies]
> +
>  patternProperties:
>    "^led-[0-3]$":
>      type: object


