Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324935;
	b=SbzuntBn7G4bQw9Ez/Rb+n0o81mFrus4hDVg1ojmSFe2Jkk0wg4sA8cMb1QylDCbXUK4
	 xTiAQy5sMl4BPwiPlWLjTyuWX7TNqPRZ+6oM2fBwDRwQKvkQShsTC1ZdkBz8Npl8xB4le
	 sZsfScVqJuRowDMsPFdVRFpX0Tenk5BdVtTrUll38Cd23yF1mCZnshulRkNPanmoWIEyl
	 OQyk0LxZvW3qNpyAGztW17nvnpMOaAwvWXXwh8wubfeI3AEFszl++kYe69SZhl2bNaCEI
	 nr0xRPWCSySBFQ0ZT1tXuL1PQPcXYeuXjrbTDnE+UCgDU6XexugUU/al6fpFJJ5puFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324935;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xR9X3qIiYwZYVgUL5Vkv7wJylzX2QWSwA4+uDRAQ3h8=;
	b=j/W4G22rY+EfUAo6YxQhtt1NT3zxJmAvVd2+Y5MGHXkDDxAQQWUD6WMDpQUUHCLLfZNM
	 KEGAlH0Hx80rfSFZWIXOo0SKdyYxb6t2nXEy6wBKUEqjKZOI6PBD4iYW/FF5XBy7DENYi
	 5K9ORyga+pD465Y8R+uDGBlGVeuWQvEJc4Pgace7zjINHJNL7sC3omT3rP+MFX6IkNFib
	 7AWawHXimcN6kRldj5qPG+DsygsMsonqWd8QRnMC/ib7ePzSao/m4IPCGwNEF4KM78VbI
	 nY+O85OqRLF4KEQmYBc0qDt3mWBbXz8HwelVPeIIbK9rtaf/uFLyVytY8Xc7Ubm8qqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=et7ewzYU;
	arc=none smtp.remote-ip=91.218.175.214
Received: from mta0.migadu.com (out-214.mta0.migadu.com [91.218.175.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC07606A6B2
	for <linux-leds@vger.kernel.org>; Thu,  3 Dec 2026 19:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC07606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=et7ewzYU
X-Envelope-To: linux-leds@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Hfj3tcx99gJ/0udvILUCZhx62sSM2d1Ex8KEUs9Ir5w=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796324932; v=1; x=1796929732;
 b=et7ewzYU4nqGwWrR7jaxgh7ptWVR1ji8B8qvHTLqfyBlQlhJKHNVt+HArc7F//3FpkspnLzl
 ZDsdEctdt7w66FImlZcSVxts+blXEWZng/vao+/Z9UsFlUgfSiJzkF1hm3kVc+1nF4jsRv5EvoJ
 FiTHTf64brcimgV7vq6Xxd15CAIyMZvPTxGFKFt+ZRitdsW6kxQwft5fBArp0B1b/cAWdLnkpLE
 8c1qRuLJnmUKM8ywEJoi5ptnkQfL+SpwPb3hglzsZlKigCGpgRMA6v3L8D1ody8VLBlHnBx78Ea
 2/WxGGy9Y569krrO/YPdPD8BCIiXMpLgcyJv/eDqOWHww==
X-Envelope-To: linux-leds@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fe75eafff5b9c17a;
	Thu, 03 Dec 2026 19:08:52 +0000
X-Mizu-Trace-ID: fe75eafff5b9c17a
X-Migadu-Flow: FLOW_OUT
Message-ID: <17452920-b9d5-42f2-bf92-6f4c0b9ad147@nura.eco>
Date: Thu, 3 Dec 2026 12:08:47 -0700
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
Subject: Re: [PATCH v8 4/4] leds: aw2013: Add AW2027 support
To: Lee Jones <lee@kernel.org>, sajattack@postmarketos.org
Cc: Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nikita Travkin <nikitos.tr@gmail.com>,
 Alexey Min <alexeymin@minlexx.ru>, David Heidelberg <david@ixit.cz>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Nikita Travkin <nikita@trvn.ru>,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht
References: <20261126-aw2013-aw20xx-rename-v8-0-b6960baa102c@postmarketos.org>
 <20261126-aw2013-aw20xx-rename-v8-4-b6960baa102c@postmarketos.org>
 <179622740097.84330.8400831410006108725@kernel.org>
Content-Language: en-US
From: Paul Sajna <sajattack@nura.eco>
In-Reply-To: <179622740097.84330.8400831410006108725@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 9:50 AM, Lee Jones wrote:

> Why move regulator_bulk_disable() after aw2013_probe_dt()?  If a default
> LED trigger activates during devm_led_classdev_register_ext() inside
> aw2013_probe_dt(), aw2013_chip_enable() will enable the regulators a
> second time and then disabling them here will leave the regulator
> enable count out of sync with 'chip->enabled' or cut power to an active
> LED when the last reference is dropped.

I needed the regulators to be active during the probe call for the 
register write to set the max current.

