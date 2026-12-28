Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479028;
	b=i/AZV1H3sbhWOJZV6t4QxtS7JyMfkAdtzApaapfFW1QqoLpzXR0GaUAfLhJ1y1icLQxR
	 Bgxrf6EoQeykkHUK9n6JjRX2pU4bV2oRpm/IUogO/n0q1NAFbDFjUUuL3V3922diTj2Xx
	 zm0cWXw54VHOKdcStVubfHRks1tZkqKtS/oOdM1wQZOdWAPskwDQS1P+3cFSOt5Xz48Ud
	 sey1sObr0CRdoK2yCy9h2dh3EwkL6ZbiLrsfoWfK+CxekrlrrhNjeoBWRKQXTorgXooZU
	 tVkQpaS/aHqUSbdMSqSvdZ/GirEod+pYQNCG5a73zu+zhdIAFU9RfaORIEDDxkdOb9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
	b=ctD9/1eTLPF21sj45P970x4vl3Ij4pD55/ZmNr7LYBVb/jXwE1IT94uhFRIrTuHfdVip
	 1xnE2YBKItJNUWoFskTp5f54tT2hYawkPk7Nj46yjbimigxYJvg/ORFmBhnwfonqfI1AA
	 wj0REU9XcUTRM2xILhU60sFEVYIxfVRP7MIZGbQ+P2DXrNvmUspCW8iSbPsizcqoRfq+m
	 C38TGAPr5Bfn/nmerqrPAt8K5K+PJ3t+6taqV7ZYuvHnsqTmWzG+WEirnSOFGKYYZBoVM
	 YHfaZ670nbffRbKzrl8OCsZV05Q5FDYvqc0XdU9gHTIDvR83A0GmgOicZzNlFUu15ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0r3AQIR;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CFE606A31F
	for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 17:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0r3AQIR
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so3516553f8f.1
        for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 09:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479027; x=1799083827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
        b=n0r3AQIRosPQLjolq8FXa7qcFBwQ0AQS9eSr+1dPIZ5baPWTNTscRcFnvv1WMtHK1Y
         F/bonnaT9ftU6ZSOC1zt0fs9+eFlXL+hsvdZsXI5fuI3F4d+T75IvI6ljiu4wMLsr0ne
         ugs51U2KmKNzkCsk9lIl/p6ld1/XDTD6rHtJ1oBCXxceCf5dU23UeCtWirRT7H9oKq8l
         t2AjAcu8JuPAY1K62P6MDvC7H/ewhb+9frywOWargapjVKL572mUKI+huSKuW0XhPiAv
         Lm1AErcogV0FhxkYKG72ICZ64AUTqvAEQztvzpZelD90OOibF9gbhiJQGnvnMsaVHfAK
         X+Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479027; x=1799083827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2zRKzqVvh0hRmMRmPEogi3z01gT75SfX+XJ/T2kPrQ=;
        b=127zK+XJxoKV4PFW1kiuZF804n7N7uDq7Hmu0rtMqzG/SdxpIlZaQ6T1gQ4gpVgYaL
         +ylE1FDF5lcYonLQNpU9yZo9x1JAqtZcVv/LVBYZ5+XJcckcDUCyxtdARwCny2RwfTUY
         YDqxRbUjdEYb88XFnKKzyUcWPbU9BE9nIIF8oPQTVpgHNhDiU+PiJOSat+5k9OKbkSkW
         yyBfVPeWBgX/ZSKfma3XswPeK0EqmTQ4bMz7T01k7j5hKXytmqAgf47I2RX8Opli3ZYD
         5Wj3+ROmYZfcvJ7Y47+CrrTuS/PNoxblzfWNlHetfYMYfJAmPpSsr3+1B1ZmwjU9tpGp
         q74A==
X-Forwarded-Encrypted: i=1; AL+hErFMjD/oD7H6HCsAWKAoxwroQWHelPVll+SeRudnlz82/XrjgJqgiykWEo2oLiQmy8y0k8u2nRERP0IA@vger.kernel.org
X-Gm-Message-State: AB4q+uEh9TVKf4bpv2QXVX9XlQ1P0cj2pIi8R1Qe8didLqFg9tmEMU7f
	4ghhhQbYB0DWfrtlHZnOTjDQrRdN/l2teBoX+0MVL0Smjdi9t13KheiQ
X-Gm-Gg: AZFdTZduT0jUJzOqP2sO9xQB9qGFuq0992S6uf9dZ3yMwjeREE9aqqQEJgY1QYld8jL
	O0lI/BqEJITziMVQ6KEB+p5Rte4hZfs7B8jwxTKHyvbIDJw+pTUCKh5C38RjMrRyySOXpa9JDLT
	ZoihPkSnUXdUAVXlzK3arF87Cg6cZMVQgIArFdo+FC75tOex2KaD5RLxlbUI6uw6+gI22v+iPu3
	tlYOn0O85aLsQCQrZLi+WlaEkknmp44ornRf5wev5FcMIENPr/n1PCn2jkG9JnNFGvA3jgNcTtE
	a0rO7eKzmZR62J6Nx9cDXypUKr5jRNd+luNxxnTSGjG23ZuJ9GjYxUtXXp5s5kToZjlhVNqwrRn
	V/BrOdhecbRppvuETmWE6yyq2UcnwxewZByILCaUL2/3CbTSLl6nsLgaAsFUYEP3fCe3aDVWxQ1
	ZhLUdWz5+dUv77Cf2NGQTxUwmzSpKGJ94sKUQVyXCLX235cusEQW1yj62rxkEP1De5NMcNF5sNY
	iWS67xAnwTSWnukv44e9f4kg7gVqMOKhcX8l8aovCvEldOwJPs0rlHhfuXe6BZsniTp+p5oFKpK
	vD8kQZTRUh/zNog9G9M/iiIrbdMG1zEM1lFbfnNUPahnvHo1cHfZBqy3MCSpp0mDc5a+mF/J/r+
	z+iF3q47g786EVgP3VKyms7qITslLhQ0tpoTGAdzBBobGKtzQPgUncCGAQryOQO/DmajlsSpX8e
	K/W79fZZcUZaMspHi9mENxIaqG
X-Received: by 2002:a5d:5c05:0:b0:4ef:6f5e:7bbc with SMTP id ffacd0b85a97d-4effbcc8530mr31445787f8f.28.1798479026299;
        Mon, 28 Dec 2026 09:30:26 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm45977857f8f.47.2026.12.28.09.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:30:25 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703 backlight
Date: Mon, 28 Dec 2026 18:30:21 +0100
Message-ID: <20261228173021.55758-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205105528.33771db4@kemnade.info>
References: <20261205105528.33771db4@kemnade.info>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 5 Dec 2026 10:55:28 +0100, Andreas Kemnade wrote:
>> +  awinic,pwm-input:
>> +    description:
>> +      The PWM input pin is connected and its duty cycle is combined with the
>> +      brightness set over I2C.
>> +    type: boolean
>> +
> Hmm, shouln't this be a type object and a phandle for a pwm intput.
> But no idea what is a sane way to translate brightness input into pwm
> duty cycle and brightness register setting.
> The driver can just ignore that for now.

Neither the Nexphone nor the Kobo uses the PWM input, so
for v3 I can drop the property and the driver will keep the PWM input
disabled, if you prefer that? If a board needs it later, it can be added as a proper
"pwms" phandle together with a way to split the brightness between the
two.

Thanks,
Luka
