Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351219;
	b=LydXJ4oN/UFSvMDVlig5uoloJRJIQsLBwpslL3cBqKSikhfp77Mnnl6l0wj+t2Fe4Z2j
	 Psvg/BzuX9n6aIiefUE6Dy1XNHO/BzRDcMhUYkTbiNnoSz13DFwNhZLdSs+sFmfkcFnN1
	 wJQTAzbrHfcFNIIprnrTbjbCe3w7RAP66YwpcAjOwRXuEn6mowK5DBqCPM+FDzGFMcMeY
	 yytErQvfux/qAC5BBYexJtu7UjVWBOIyr9hW+YcjrRApIA6JbBYp7zwLueZUjBWi2MYsp
	 0DJt8DIiBrmY3cJepK8WR+tmvMTyEHtlAEYh32dUCNOHVZerL8/AxhnbPpeQ/KPdDUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
	b=cbhgPZr5Ze8hwxD7FnNRjGH1vsVUtFUJ2dKvGm18NfvxFH5yL6Vak8cJsz2/kyL77jfo
	 MuLFS0PZt78X203K7oBYJGlkN+VlmJKFPvY2t9R/3sB7sd5o1uT5/S1gKF5qIy4Hk/I1C
	 RCGFSEYBhw/ra9Des6LmjI9lvkvr5NJ82hgbM3mGJViMV+Br/+7bmISgH523ftwCrAImJ
	 lOiqB5dm7BLk6toE51HMYvZJ9hO7yDwbagdiJE3oaWx8HSoagFlWtIghqNya7yritJZ66
	 Dy7mBB3FlvI++VJfO+hXgNbIl55A696c27kmu3CPA7jNGsIjoordFM35IWjrfMefZ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqsSRINX;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 090B6606A32E
	for <linux-leds@vger.kernel.org>; Sun, 27 Dec 2026 06:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 090B6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqsSRINX
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so4455189c88.1
        for <linux-leds@vger.kernel.org>; Sat, 26 Dec 2026 22:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351218; x=1798956018; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=HqsSRINXxXc/iRPCA+mvZK49nTuStnaF4vD0Jeh51ApP9D6rbyDO7HdVNNIFhjL4wj
         RW4ijztTIHt1Izu+kQNu9+D1DH4ljkKPR14OzuPwZBKYgQcgir4oGBwQAfyVs5k6bPkf
         4PPg9MqAomNT5ZQufQomtoN9AIvd9+FBLKMSfEOOe+Tyu8xqqi35ZcmcsfSpD29/16Zi
         vAT0Y2n+JB/INzCET0GrIksbm+KSuzcL1+/y7qm3cn9+1SMYGAFlLpKNw1H14easenEO
         AYMpiC2kzGASBL1mS6/57vf6T9M7dCk98kquudRcbwP0L35klRb7s+KCio0TYEMemDM/
         aeAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351218; x=1798956018;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=LYZC3x9J2wd3mBHIIebUdLs4ieewWlpIodlDM2Xf9S2vFtm6oKnb/LEOSWHZTadE7I
         QKDEyrl7wrnRAzw064kywBiRxjT6I6MT5UcrQCMk84PYhMjdPibqtDRn89R7dQ+bl7I7
         mlxsRbJlMQ5pInDQOxEJRCsF0xEK1ISTnXtA3YpByM1q4mXVr/b+0O89KGBq5QQ7JBCT
         2eHlmfCFPX7pwwzljNvoiIIyY9zTzJP2h4X3gBhheUfcnoyv5xo4uxwNARDtqKIE6BGj
         rKEnk1CvcEEWjpUXoPdf7c4eCB7PWo0y88l61tA6YamW4qmnOyHOW98NPiU3jHl8FMDm
         8ivA==
X-Forwarded-Encrypted: i=1; AL+hErFgi3DZbIExpx3iwBc9cmk1IANddt8F2f7UNkMaC2dzrwFUZoztvoYdK9Q1IwiRxgLj8VOEFfliFKh4@vger.kernel.org
X-Gm-Message-State: AB4q+uHBsyCGPURfvWpViBdeJjbFFD3eoF16oXf61UWIXl17yOr7B9Nt
	nCmN6HYrBdZQB7IVJs9cqgJ5I8U/MgzwQjgAFVSE5u6AwgCsY/VyiJww
X-Gm-Gg: AZFdTZem1Z4uRcJYxetLeaqnwMljBMMqzjByTLdWLZa5Hi8zMfsp2tGzJ7d0aTphP6l
	eMOGd0gokGYBZhtHl0R50pUC2iFMREJUgSUlkPU6UNg4Gq1lP6gE6ynZWGJ9ZHhPpiAkLjo+IIx
	TwG7RFJ3lFVwCtGebKXv+KqKeX7fgEvcBl2gdBhk9fG7/KENlXxe1dXL+UPI2q59rMOJe8Lw3lm
	lfijY2CzsYLK1/CQkuEbTIrQJmbjH7+KbtA4Pic2YEfTVesVcE5dXST+3gc6VTvCQ9PY1Lw8FV3
	sycGGv8y9pBzCGgmj9PhMIrjWGCLIII+DWRBmH6VH2ipC77/a4iunJQIMHTZjEGOsymxT+cHmoD
	jluSgbeZCFTu9EZl4Py6O8JX5UHWPK/R0HXQoOtJD8S+RSAyBvFaDLPH0Hx5sowwdf3SO1c+qZF
	SgRD7dn7ukCVD+P1+YhzsO5JoWM84VNqSIygtOJN9UCVVJX99G+QOEt2F8+96pEbN9dDUjIrWcP
	tFK//VwBPY5F7ui+sOQXrBq2HXgvTpV5KYigW/eXZDwn+cr+zmynL0CspaA/IWfWq/35tLrzZA4
	1lbw3u1tEzEfDDdZpVccM6KZoQ1tm4TEL6hVW1FkBGXds6BRjS5PfxZo2Kkb+UHmivIqlh6qTby
	mDZ3VNg+3W56DCOA=
X-Received: by 2002:a05:701a:cb86:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1c9b893e7demr15812470c88.19.1798351217908;
        Sat, 26 Dec 2026 22:00:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm74160311c88.5.2026.12.26.22.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:00:16 -0800 (PST)
Date: Sat, 26 Dec 2026 22:00:16 -0800
Message-ID: <f8c0b248c4b5740043911e91e8430d64@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sá <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sebastian Reichel <sre@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Nam Tran <trannamatk@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH RFC 22/48] Input: pm8941-pwrkey - support devices created by the PMIC driver
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com> <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Dmitry,

On Sun, Dec 27, 2026 at 05:55:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
>
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
...
> @@ -290,18 +292,28 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
>  		}
>  	}
>  
> -	addr = of_get_address(regmap_node, 0, NULL, NULL);
> -	if (!addr) {
> -		dev_err(&pdev->dev, "reg property missing\n");
> -		return -EINVAL;
> -	}
> -	pwrkey->baseaddr = be32_to_cpup(addr);
> +	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
> +		error = qcom_pmic_get_base(pdev, 0, &pwrkey->baseaddr);
> +		if (error)
> +			return error;
>  
> -	if (pwrkey->data->has_pon_pbs) {
>  		/* PON_PBS base address is optional */
> -		addr = of_get_address(regmap_node, 1, NULL, NULL);
> -		if (addr)
> -			pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		if (pwrkey->data->has_pon_pbs)
> +			qcom_pmic_get_base(pdev, 1, &pwrkey->pon_pbs_baseaddr);
> +	} else {
> +		addr = of_get_address(regmap_node, 0, NULL, NULL);
> +		if (!addr) {
> +			dev_err(&pdev->dev, "reg property missing\n");
> +			return -EINVAL;
> +		}
> +		pwrkey->baseaddr = be32_to_cpup(addr);
> +
> +		if (pwrkey->data->has_pon_pbs) {
> +			/* PON_PBS base address is optional */
> +			addr = of_get_address(regmap_node, 1, NULL, NULL);
> +			if (addr)
> +				pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		}
>  	}

Why go through qcom_pmic_get_base() if you are already calling
platform_get_resource() here? Saving the resource pointer and using
res->start directly avoids the duplicate lookup and lets us drop the
dependency on soc/qcom/qcom-spmi-pmic.h. Something like this:

	res = platform_get_resource(pdev, IORESOURCE_REG, 0);
	if (res) {
		pwrkey->baseaddr = res->start;

		if (pwrkey->data->has_pon_pbs) {
			/* PON_PBS base address is optional */
			res = platform_get_resource(pdev, IORESOURCE_REG, 1);
			if (res)
				pwrkey->pon_pbs_baseaddr = res->start;
		}
	} else {
		...
	}

Otherwise this looks good to me.

Thanks.

-- 
Dmitry
