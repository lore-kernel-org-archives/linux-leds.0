Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415156;
	b=we8FeFBYYhKAd6AUOIt14JzHp10S6h/IcTqE2m0/oorkpMDSQ0KN2XDAE28g8J8okrcy
	 1ZwyY6vhDTHvE8I72wLQJfsXfCdVO8Or4skQ56vxEAHskgbDPN7VWgPztZJ2AHpVhpkn3
	 lWsjM2L1azIhcMbDAsh9jRcd50LzdqPYFN7FoSmjksIM6Q1ZlxEcL1tR0ThNk5YSfonzx
	 O+gAIpyq12lofTnEGvhsSTtC3rnv7006rfaMsveM6OiJZga2c2x5jbE3rYWeyfmgBBfWF
	 PCRVexVnafIMPA0tUDSkbZuxrlimkHm2FFLFzf8KUxlvm33tM/txHWNh1+XTYeZGhPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=WPBSr36PriQ3zNO+B3GuxulBVuc713ONUo8GDpWXJzKs+2ItEl++1xC+CFlDTUosaimS
	 nlj/hi58S+6aoUmg7IQKJ6glnyDQKcY1lczUKKlb5mJV/iu257z8H5lcpoIdKTskXs6++
	 Vdrqkw3NoOWFqfK5YOBE5O560Pauyx0GB+DEiBOtXSPjWO7NOPpR54Xl1ctGhGHBnX/Uj
	 akpAj6/q4h0Tr8ih3u52HMSgXhl38+2ljbNATfa4NrqrpJCfV97g2k7MZcfLLv6YgPye/
	 CZDiR433SvytqsmSTJZ4U7u2d8PZl6ZD9WiY2whFsoYWFRuJiLk8fONRgHnNN7/8puw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC7E606A339
	for <linux-leds@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC7E606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso1245762f8f.3
        for <linux-leds@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=OOhWYnTnvXBFEEDR0PpIina00XKI1sb4O+UCHmbz7GFM1/7xMQlx0EuEYI/D0MDcix
         0kUl8oNWW3PIknxuwhaNDMA9qqopyNnm8r0rz4V1MNuZ3NPxZh7qP+ucNoqVfhuT7foK
         dpO7WkEp3mCTmdLou5lLo7DalZunMwlcGS/AOge5YzJVcd4ITRuQMdUwY9Ijd6W0WX/b
         YwtmpnPq88E14I0/Xi/4CV6d75S2wtOjh3e4BLj3idsol91JzbDbkF6RCaPO3LcRa0O3
         Bcsswti7xD69a//gqheN8nM5czINmYlrHi2tqClf+36dP4m4Xg0G8lOyYFyfXi7TuB4v
         rpZA==
X-Forwarded-Encrypted: i=1; AL+hErEG2gY7tMB4fJ6gjjXmIJ7jweT2QuTyCV6bCLmN9U1aTS7JrGwS5NNRjQ2YEvXhtwYChXLn6YHYF6om@vger.kernel.org
X-Gm-Message-State: AB4q+uHyZcT2+Z3kaKbLbJT3PhYAOb1+oYIiLFv2CKdT4SxppBMMlOxc
	kSv6ToQ5hLRyKSg6Rssm0fz5ouXC+InrNubKmxCKfiq+nuzKnKUiHzK1twb/9DVAw7g=
X-Gm-Gg: AZFdTZezQ+OWETqasEOwBN2VN2A+SSssDR3RPE3NwEvSLgny/XtDkpfi9RTFpkmXNxI
	r8POx2dJHXrcOO3bf1+pjTtg+NrhZ9mPpbhaPzTa/XvnunrNk50+FnwrrhEKTJKZgZ3JGsq0ixK
	nEVrLGONyO+AZRZW736nnBDSjLvOVOhAOPfGuRCRcFZyT5pAayjmWJsQZaMuwR7S8VhaJ9Vs4T0
	Ry1BtCsUXueQX0o8y4f+WOjragb38U8YuLq5AL6Vnj+3HM0PcL0BSavFmsUU1NNkrnlG1qqVQo7
	U+CBDYYcigONO3pfgGsoG4co6X7zT9jzT9JneTmb0pxK6TfvKuOTmUzsY5taZbiAnRhPUYPFkEh
	3KYen0MKrbXZ5iPcqe+eaSPslIhyZDu+PApXQBJ1FnCUzsIE+IdLSOliWJb579nZRcqvDLxC4/K
	KfTi1e5pJHXa/WoEVzxKkzfaDOILSK56RKm5HUfZylyiZ8tBUSw6SizsljbrZcYWchcnde5PvT1
	TaFlDqqhinM1of0lSIBo9YdsiEcDcpF3amesvW1emPHdteTeGHGut1+GYMwDYIqITut5NOHxFUV
	KwRqCOYwjKqX4KfS8CgpNax3jia2STYSZZUZR9kwznT/OKnCyuIZSzmM695JAA==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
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
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
