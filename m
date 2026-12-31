Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715887;
	b=ZJwCPW4+kX4/8N7EbE3l+/0gyP6FYQ5cFGWBxdk55fzeP1Z66vUVlQGH8ZroIECrCxrK
	 Ox9eOh2dAbAHhGxY9TL/ZKIctJiw9UEeATpE5sgmxmvzQMhy36PcsPVAiEPBjMhuKz70g
	 z0gKLvKMmwck4r4SSZ6paRFhj/b3j4XkC0lAfZBf8jnx6AwMlf5FYogfAijgFpD897pC7
	 3eGGFpH+6UJm5NGk0ESJlPu1seDAdhdZlHCksnpKHAYUY5W8ryyyL/c8F6XzkHU5ydSql
	 Qm1BCFnkxY4mDi3rIDf+KI1YBdpMS53zOT4vDwbA0zetpuGJl5PjLD7qsogXwSKFoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715887;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HnuyUQS32qDdZjAryxaPLjNdtYiNPRD/k3V6+x9kFw4=;
	b=SLShi5S/nF/E7xgmEjIF3lI4WQqxT/NXaieVJ2LGmKssflDxEOkaPMQY7DGg+p3amjk+
	 sX+PhigR+BoxlVQewwRDyT9IqrqYAGmCBhqJ9eMh1IIjgfN54qOUQCp5M56/tEey4qYAb
	 HeffDtpmCUCZDEjhqvRKOKZf2TWjxINci9Xwaf5HQbZfXRN6mHtjqaSZ1o64JnxzZC43X
	 0arM/HjXWwYwK/tJA/WWOJOMETTlyW1UAw4wosywhXdDoi7B6Hb7dLo8R7TXmOHBBJgpe
	 anwA4zcZ8PNfgmOkAd8wLx+TE/MtVDP5c0+5Pl3VBRMIauwfI3nrqdkgtef1SaJmNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fo25yTX+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE28606A31F;
	Thu, 31 Dec 2026 11:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fo25yTX+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 308811F000DA;
	Thu, 31 Dec 2026 11:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798715887;
	bh=HnuyUQS32qDdZjAryxaPLjNdtYiNPRD/k3V6+x9kFw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fo25yTX+M3X8EjZFvJh9dOLoW8fLOAKCgnXZ7tdMcKb/4vyNv0K3gTc+eqYKOtx+G
	 Ao7uvBb4nUOOFrTeSaj/2QZTSCFJLCKlxU9pka02sYTU6QQrxUtUFjsrfCqftUC9N4
	 ABgGmkBurSOfwNqIdYm+XXynmNVHW86zDu4ecx22gfILDH5I1Ww0iTEoYT7b3n9lkW
	 k+T0aANmrEzN1AtkBDKELNLdvlFuAVwEoy2Pv70VcVGLpOTRZX2cbknZQ16PXbOdH3
	 ZOO84K2I6Gp19E/vrBW6BNRM1+FqPpsR0rH6GvBSlrDj6U/rqsllMRbYxBjnNkLjJc
	 uEBVza4VEgc3A==
Message-ID: <sashiko-outbox-293897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/5] arm64: dts: qcom: Add OPPO CKB01 board support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bai Yunquan" <liaic@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-leds@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <BL4PR22MB5958246D73B353E899863F01B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
 <BL4PR22MB5958246D73B353E899863F01B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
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
Date: Thu, 31 Dec 2026 11:18:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: disallowed dr_mode on usb_0 and usb_1 wrapper
  nodes
--

commit ddf3115b8f7cd9ddd913fe5a5865ab84bff472ac
Author: Bai Yunquan <liaic@outlook.com>

arm64: dts: qcom: Add OPPO CKB01 board support

This commit adds initial devicetree support for the OPPO CKB01 (SoftBank
Air Terminal 5) board based on the Qualcomm IPQ8074 SoC.

> diff --git a/arch/arm64/boot/dts/qcom/ipq8074-oppo-ckb01.dts b/arch/arm64=
/boot/dts/qcom/ipq8074-oppo-ckb01.dts
> new file mode 100644
> index 0000000000000..64892e76b3b8a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/ipq8074-oppo-ckb01.dts

[ ... ]

> +&usb_0 {
> +	dr_mode =3D "host";
> +
> +	status =3D "okay";
> +};
> +
> +&usb_1 {
> +	dr_mode =3D "host";
> +
> +	status =3D "okay";
> +};

[Severity: Low]
Should dr_mode be removed from &usb_0 and &usb_1?

In ipq8074.dtsi, usb_0 and usb_1 are legacy qcom,dwc3 wrapper nodes whose
child snps,dwc3 nodes (dwc_0 and dwc_1) already set dr_mode =3D "host", and
dwc3_qcom_probe() only reads dr_mode from the child device.

Documentation/devicetree/bindings/usb/qcom,dwc3.yaml does not allow dr_mode
on the wrapper node (additionalProperties: false), so these properties fail
dtbs_check validation while having no effect at runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/BL4PR22MB595822D155=
C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com?part=3D5
