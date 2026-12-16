Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438589;
	b=p4Pewp/kWEVXe7h+caOaJsUuAmoTlOSKUbq52QzfIm1xkPGX4NEoaoTgdBXCl9bglWBA
	 aYxPEpsMIc59Qe5OpbGj8bujyo916ZXyToaVuntOm5Fl+gidTv0VID4t1qa6qCbx3G5io
	 ALhRubjRKA0eykfI8yZKcyWa1av9nOBxfxVYrHRJc/znzZ2UxJgcL6vwwRBEHYcyidvf/
	 dv8dOdyq5vNuERlEVH0FRhBfBFyoqabnE2E1+KLk7JoRBT7w8qvll0CEhEmiw7PvtWaKT
	 oSSO6XpRuL6Ya3b9h6sUS3LpVaWFmb9zcf1GMqaua+w6jw2wVShkNpjmJpBEND3jXFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438589;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ejqz0KnNLoCOI1vkJk81po/PwZNzep7eCjjnEg5HB84=;
	b=x71XMfnAvaRlvFR3OvXLI2A9VQAZtSjDI959ClC9ojGEwBD85vXg4KVmuarnSSvXFQxa
	 CH+Fm83wjjKqzlMIF/72J4UJMdKIBjpPTjCMCx8prxWwaeRLN+DKo9olcSIKgXDGPdINt
	 q9XRYeO14GK8XsJSxQauVt0fifALNoh+sm+y78omRPjVTCeLGUlNNQbipUg3MWS3qdl8U
	 sjdWLWEyYI7bVhVkyjSrcC2X+gpNypJhkNr3nNShQBYUi/QJQSK8+fTNLCb4x+lhDKUjc
	 qWM0n2qP0L5glyQLqAnuiI5j+D2XTrSijCbv09Gx6jlIInKUOwba8EM2tpCgDFSOzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lW2WJB4K;
	arc=none smtp.remote-ip=95.215.58.160
Received: from mta1.migadu.com (out-160.mta1.migadu.com [95.215.58.160])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB6C606A32C
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 16:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB6C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lW2WJB4K
X-Envelope-To: linux-leds@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ejqz0KnNLoCOI1vkJk81po/PwZNzep7eCjjnEg5HB84=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797438586; v=1; x=1798043386;
 b=lW2WJB4KnYPNsdIW5OrfZgyvgfujQ2Aa1XoISD0M5wj5jA+WQew6N2w+/T8Cbb0dZtsl7kEE
 epEP0Qdx19kqJXWzxVbPrbD7etYtbiZd2rYLJzcp6aKrw3be7XlVgpVJZyztliPfQgd2O+cuiVH
 eN5Ts6hTOAe+Oy3GK7sIpnzg=
X-Envelope-To: linux-leds@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 96a5d85bdc325305;
	Wed, 16 Dec 2026 16:29:45 +0000
X-Mizu-Trace-ID: 96a5d85bdc325305
X-Migadu-Flow: FLOW_OUT
From: Andrea Cervesato <andrea.cervesato@linux.dev>
To: aambrozewicz@nvidia.com
Cc: lee@kernel.org,
	pavel@kernel.org,
	i@rong.moe,
	jye836@gmail.com,
	W_Armin@gmx.de,
	david.lee@trailofbits.com,
	dominik.czarnota@trailofbits.com,
	griffin@kroah.com,
	hansg@kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	corentin.chary@gmail.com,
	luke@ljones.dev,
	denis.benato@linux.dev,
	ilpo.jarvinen@linux.intel.com,
	linux-leds@vger.kernel.org,
	linux-input@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/5] leds: trigger: Do not attach a trigger to an LED being unregistered
Date: Wed, 16 Dec 2026 17:29:43 +0100
Message-ID: <20261216162943.174482-1-andrea.cervesato@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261215-leds-unregister-v3-2-aambrozewicz@nvidia.com>
References: <20261215-leds-unregister-v3-2-aambrozewicz@nvidia.com>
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

On Tue, Dec 15, 2026 at 10:56:36AM +0100, Adrian Ambrozewicz wrote:
> Registering a trigger can attach it to an LED on leds_list with a
> matching default. led_classdev_unregister() removes the LED's trigger
> before taking it off leds_list, so a trigger registered in between stays
> attached to the freed LED.

I hit the same race independently with a small test module.

With the whole v3 series applied on for-leds-next 0e99ba6ce299 the
trigger is no longer attached and no KASAN report is seen.

Tested-by: Andrea Cervesato <andrea.cervesato@linux.dev>
