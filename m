Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=5W8Pd9eUayuWoujqVO2bcZJQ3t5ZWUrQrgMxgEy4ufe24ZvmtefIuSs4S/eMYSG514Yl
	 lQWqfDpl8Is5KtkSEHkbfazKLbiPnxnUfeHx+jDZain6W4RppLx844+HPNro/HFN07o3V
	 v/6GwYCGWcUD6KNBYAIcZdCsKT/XjTJ5ej79sEGBz1HYqknxOCfC/EF93JRQR/JIiX7gB
	 WWqfqXjw7lPRy8KOz6V8Y9MY3/K7hja94aQf7wOzmFR1GCWtT15tzgYy3ubdR5yMt43EV
	 RYLXQowqSYrbi8NC1qN/Lq2yYGa0WG1wx6bP+8wJgfkbSR1tHi/qbGV4v7sZWRG/vew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=qPjoWohCWI8TUf1nf/zvAEKRCrVtWFpc7OKvtRBh5Fh53MnA1s5nTKc1zyOXFBQQDlZk
	 wFFdUvJNqeytac6IB7Lw49AFyI7Kf5xqDBr0Dqdn4MmRWG6u5dhhYwFxV2zsRwuUnLQ0p
	 BGoXnMXLTf5iWBYboe1Ux+S6vUxh232v3nvw/DC9oD93eX80uPM2LIoSH2qZ3XE43yJBk
	 YJ76c6tW2IEqZVZ7IyYTWS0nqqRscmHZ5NplIT5iXwkP7XjwqjWrkdh+SjMHRBDRpwovE
	 GKnLA14uaVXs5tgCLbr6A5udPjFQYl0m0sDm8cHgoJOASpx+9/7KztM+Rgd7SoErROQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA32606A32C
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA32606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386c71feeeaso1723194eec.0
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=OQj0Xdg9C06Fa8/6IXWQ+c1Now0DARr2F4aWLuUlenoJikdjUxRu1wDHb4/bGkZLDo
         5Kin9/A2BDsQUJpeIG3aY/NsOZsB8hI/yCg35QuqRA50AoOEYo06WWR5STSnFr7DAyPX
         JeiwQ5A5XAdOFd9owSynCi/EwEIncAuSAYENKiEgcVbNfFxpVgVE2M3Kf52I4/EBVgCW
         3mmQAvqLDSxKpWtw87TpI4Ffl9FKk8pCAn7zei+dEwBRP6lRo2/XI+eHAsrsNcxyraqV
         j0fdrtsGXA4v+B1eu/UwQa1tidfgfPATfhQkxi+sqO9Fo4HvjtTj2GdykjLCR4shcw7k
         Pk4A==
X-Forwarded-Encrypted: i=1; AL+hErHOFUjG1qX3gIJPsqAiHb5CXV/BlsTI3tKoJjByazh3vPzS+R1gkgp+VS7kKF4veS4W2LNSvLLdJKzy@vger.kernel.org
X-Gm-Message-State: AB4q+uG5r2s48epoWzxIp/aR2YMeiLYY/0vEn7h9y2+Jsccu5nNch5Mi
	sgwc0ga06usSloBMOgprYTmLwdnrF8GfXePT+W38ouZXDqgqWdA3lWhGa2uh
X-Gm-Gg: AZFdTZf0sjJF7Tdd3WqFoEGy+5vBTWf4g5z455yFAn6OzNv4rTjzddXxspRau9cupEn
	ZXp8q7uxqfhjBrTnvoJVojO1NIVhc0IDapwbcqeP08YqNuUazP1VkKgSWeTzheEhrVXKNploSIu
	Z/XDCaolZcx3vxRPT79z/owkfo5cqcTyKzarKYw+QOKUtULcWH8cHmsHnIazFcvhTdTqa11nUJx
	sd0hphZ7sNoHyQPNJMd5R5NecfbR/G2adUKeDanz6bfj6IaVgXot+o6NgM5b+DSBfK1sq/oOXW+
	iPotaZNbUIBlAIWg5dQdu00EMNoC5PwQhzyjUdTVAQhmohspq3OFkhh+TyIOMEiw9wLHn7hUx59
	69WQckakX1KVzyb7e5/fVva6hbBleeeDB7I8k6pUYA4m28wffQkb27he/Oe1Mu4RfyswcEuAFEu
	WKLHjT7eTuzgzokS02FZeICqvkf8Y3AX+V8/tihYQqqqe5UZsvoCeimdQKL3sHsgiDkJY8JJ+18
	O+2XeyURlWU644q5QrbwBklaRPUxwOP8yjZQWsCEdOUhhPRmNIMrC5HVqtFKsswQ2EB5cpnpZ1V
	xSbmERIMc4VoCYm7Nphvg3JBjtKguBHOba4p5w1ewWPK9dHP6K1uyM8ihEaJBQ==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
