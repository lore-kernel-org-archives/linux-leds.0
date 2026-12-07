Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623703;
	b=5MTKRsJanZ7APBMI148zSur+y8+PHqyVQot2Qxn2yTq8mjrGwIJHrRa8YMEZbqOxxVpg
	 vb2D9xV784x9mmx6GWSPSNmDKMoiTHj8asn+gqopqz17dmBmuNOm+AOZ43J12twBssYot
	 QZGp0jyVdvGUbh74rDe1t+ZqbIQw+DViVfCqPr06UO3N++VRjb9l1aN2JxXrP25BLp5Z1
	 K57KvK7dS59yq1FWQloEalUfvbudugSiM07Vb7y41DnzQvejHcGIDUHI41NG8oC/m2HU1
	 VtsurBevar/W1UiHYXHdbPMo5cyaaGWNo7P0Jw1fbYlEG+Ib/fnU5rXbfWBfmxFDsDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623703;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=992FS6ofFoG43zr2tk7M8GC231vfT4xQGzLbodcw40A=;
	b=rYOr4oKkV45F6kz/9FOf7GQyoon3JLYQacNkoTujAsb4Er0Fu4MhyJSUb5PjeBDw5jXk
	 b6Z1eNm56L5LVAs+fhflE78qeOFM/NZkH/SX/xIEVtcAj5tBrSh0SRA+haMNOWV+rFxq/
	 Jw49791PkRajnb4Fv3mknRoSQ8MdI3gOZ5wJ8977+H6dsu90B5PpZyE5XrYhUP+cJBBmg
	 rcYhOnCD32gRHIpMJ008XZDHmvgvuvi58eKabJmPwZ95cySqiU/JBwPnPARFfq2re9Hrs
	 F3PLFuOZcr/XecMioRtZYskXEHm65QwuK4UvTqtxHEREEmpyJAcwaRARAPGKO3yGHsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMitxrC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDD4606A31D;
	Mon,  7 Dec 2026 06:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMitxrC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC7B01F00936;
	Mon,  7 Dec 2026 06:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623702;
	bh=992FS6ofFoG43zr2tk7M8GC231vfT4xQGzLbodcw40A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TMitxrC0LluGAcG1nOX0eGd46pYHxhc8+tgCy2vRbOCOvuI0Ah3jdov8SmOtBeiMS
	 eleucCEaGnq0eXTxa3MC3PQQu7XHCQrf5jEjKf+RXOEI+rknjqxtu6TGlge5ofY0WM
	 faU0GWD26wuJ4Tb5kYTbSYN4YtH6nPe9WTnYI0zyWdRJk6gbzTKs4dt84cFU1BONpX
	 in7Wsf85DBgLUyPOQOIjfLGkrqExOf2rn0nzgd/NpEUeiBUNU6iDAmmEp9k1UalhRE
	 XswHKDOu4NCh5IkjLw7KIbdtiML9wnWZOcXr56QJaqFcypmljGRuomK5CxA588hzyy
	 aaEc6iPc/zrrQ==
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: leds: Add StarFive JHB100 heartbeat
 LED controller
From: Krzysztof Kozlowski <krzk@kernel.org>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204020702.3787-2-lianfeng.ouyang@starfivetech.com>
References: <20261204020702.3787-1-lianfeng.ouyang@starfivetech.com>
 <20261204020702.3787-2-lianfeng.ouyang@starfivetech.com>
Date: Mon, 07 Dec 2026 07:08:18 +0100
Message-Id: <179662369860.586375.3998357378933147225.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 10:07 +0800, lianfeng.ouyang wrote:
> From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> 
> The StarFive JHB100 SoC has a hardware heartbeat generator that drives a
> single LED. It outputs a pulse with a programmable width and period,
> both derived from its input clock. While the CPUs show no bus activity,
> it uses a second, longer period instead. The output can only blink, it
> cannot be held permanently on.
> 
> The LED is described by the controller node itself, so reference
> common.yaml to allow the standard LED properties such as "function",
> "color" and "default-state".
> 
> Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
> ---
>  .../bindings/leds/starfive,jhb100-leds.yaml   | 57 +++++++++++++++++++
>  1 file changed, 57 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/leds/starfive,jhb100-leds.yaml

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
