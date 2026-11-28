Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903019;
	b=OiYKy3QJ0TCrQTCAxLObVjezksrCBD/T9Vb0JVpQxBPvB9j9xdmRPApblbDXf3vfNycL
	 cMHLTHKUrlVWda9xA0XUEd8AlBmrsTQsGPpdqOTWaqwUHU8ftUUhnrRjixf7Vm+yO/BsD
	 lQ1gGVjE8cT3fs31K2gV+lmIx9HvpVZXtpYR5w1Gcj029gCr1HygktliOGmrgRO/fVf21
	 dj/pw3C/dI49BUpc4HBKR2Aioyveaysfvxmg7vwwmxQy0RLMcAfrsZ6Y+5qswDBXySZUT
	 N6yNNJqn+lE4O5p2kVLSGnByuE+/aBELcNx0YP79qi3X877gDtIKITRHAbo/zABTG3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fcKU2LgNOjjTfnRDZn04lxMPoFk/qREQy0np6Q3tlAM=;
	b=o7Z7i45qix+niFtCZ7lKv8QpiTHeUpWnpKnkj8sWha/cX5kI95SzFM00nnZZUBAxqI1+
	 YlweLNYuinfyt7R/RVSKyQMZSbbxRIQnPu7uJiWEeZpaiQNpFf3XyiIk1n7AkcCi67NWV
	 hzXF+zl+isEI2mMrPyUT6PCvsgMWbvMIGTI5OvlCeIJG7qdYs25JHH8Q+WVEWCe1woddE
	 YZHgB/VI+PiR9BWFYxslnIPJOvGEPm834tOimnpruWsRE2Kwh2433/y488FKhGzJEeOqY
	 MOrh4IAPEcQB9cSNtK4tpyUulgKW2t6BixNxG/ZlhpwsR2LDOugZ4oll8L7FTbMNQDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcoasT0O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A2E606A686
	for <linux-leds@vger.kernel.org>; Sat, 28 Nov 2026 21:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcoasT0O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7271F00926;
	Sat, 28 Nov 2026 21:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903018;
	bh=fcKU2LgNOjjTfnRDZn04lxMPoFk/qREQy0np6Q3tlAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PcoasT0OPjOJ+tKFCSGzttTBOE+1QXu6rTaE718fruIvzVyYU1Osc2etuzmm1DAiR
	 olqc/rRuXd/eHHCHv2cXP19SuND5PLPZ+pgsFqE6H+ka+n78aLRq3QggekCDujiyE+
	 ZBEo3QWoHRF4dW1lR0zSg4yP6ZwnuiEHst8AXpEaC8+ExTb7nR/My1FkEkY7nSdVbF
	 1g/XfPEDz7khuO+ibmgf48kmSIMaag2eBzZHWEV64XB4ECbyl28rWXEaXw7CJ3TE1m
	 S18gERstCCMYuJYqDV3C+r8qSu5XLXQntYzcvQ5wvyjARFVGta4wbMeuXmFkdufkih
	 AiJLzM29jl6Ig==
Message-ID: <sashiko-outbox-239057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] leds: Fix "(null)" LED names after registering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261128215230.66205-1-github@szelinsky.de>
References: <20261128215230.66205-1-github@szelinsky.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 21:56:58 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("leds: class: Fix the LED name in the debug message a..."): 1
  related pre-existing bug noted

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128215230.6620=
5-1-github@szelinsky.de
