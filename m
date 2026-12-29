Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563628;
	b=5FNq6EmtwdIvMA+D3ylJaDw5PLlOtYJd5Vsc3i7VbvSz8Vtm3d/pO9wc7n+mtCmd4LV3
	 roT0jVLXvWBtFnGcLN9bkiyVDVN1yXnr9IFCb67ojBimATsqAeL/Z664b14FJrZPSwW+I
	 inZH51TlRuU2NRdgPmAQ4BhQ7Izh5beHZSM57BdQiQVIbnxu21eckFCtJGNuzrU5LzcNM
	 +dEW14//tG0sD0RJlSBswwxIybw0NpgSuwYDYyzUPEx2pKVqtWp6Be5ONbOjDQtDKmj9E
	 F3C3dWz12HpOcsxVpFjqPlSqz7E6GUiwLuD4PqHtNi5wz5SJS+Oxm+UJGbKrQyZuunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=f3j9QBSdZJRcsA8lWS/DFxQ5Y4RmoDqzlCxXs1jaPJw=;
	b=XDEtdSI184znJcW4o50LVNKeTo6yqyox7OFi8RL858fDtvF9VUMQ2kq4wVzt48Qts5KV
	 u1uWaD2RcLYWrCYKYY2ZIp8JqUJidSXPwtbBlLEOFgX/Inh0wsTm2lCSc5xdpNrnfyu9/
	 YcGoEeW7CrCVikrXjHZ6y6z3ZmE26l4Si1A/BNs+qPlv6Ss8wL/AcDiHHhVL2Fya0WI3L
	 peuICvWwliDO19tkl/tIOH3h/CV7AbueaTptBmDinnGZW319g9EKlkh6hYgtWrAYRnFhO
	 lwpeSF/bvudRUJRozKBlZH9ZGJj9IFZvAYdloDhZO9z8BPpjRPqUBAcKnFPOGb8TLQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5XHrPrE;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7B6606A31F
	for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 17:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF7B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5XHrPrE
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so58097255e9.3
        for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 09:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563626; x=1799168426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f3j9QBSdZJRcsA8lWS/DFxQ5Y4RmoDqzlCxXs1jaPJw=;
        b=B5XHrPrEtAncGwM4CPxhw7Ap2zB5groxd2Vjt4QalO1iIuBs0UugIhHOD6fjCc+ZVJ
         Ai/ZevtFBTLmK5RJc2Ly3CLufoJfvkyTJiXPgc8vhkn6eqC8mzEjy8EEZQdBcWMUYUwH
         kj4gYrCVi83nIpE5hyp4MofE5jaheOCfxBrQqE9d9pRzMpC5ZGtzU4pK7WzMTHlZ80AI
         VznCvdr8Kx+4BrXDGlrw+e8AKA+h9h3roukCYj4pUPnutoBH/RWRXB38KK6tvawBkS4C
         M3gbPqZsWL701gPKwqVjV1boQkaoEII5Oz86+WfzAPPjG1iNkbPi4jI+j8KHbyDCOdwk
         IF6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563626; x=1799168426;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3j9QBSdZJRcsA8lWS/DFxQ5Y4RmoDqzlCxXs1jaPJw=;
        b=0rCF6LnyWlUJ6fGHhIby7hIMKJ0NuJoJF1ji/hd/SFTVP2BUm4/EyD6PzGKblil7Jo
         Gic9KFSg8gxbnyzZXrnMxRvlU8PhouikQQRR6AnzvCbwHsrICX4w1GiPMED+h++XI74t
         Qn4IXxQJ7y7hgAMV44G56aEewg1o5sc9sZW9pfYZkYU+1Xx2HSgpyU3b/KddZvKi1i9D
         b3pqZI5IM11aFxERVoIqrR/DhpGvu6W2a0D7Nxm1aNpVBcnB7/M02hV65Lba33T4ATTN
         yEIXgSCUK7k+FuP3JZAwbEuXhyvEZZH9npLe21Gx9EbWrv+RgyVD+6jjfW9CYBKdBjwX
         q0gw==
X-Forwarded-Encrypted: i=1; AL+hErFSNEgDz5jGFigziR/Vju9MFGbDXiR8UnqqIR57vBDFsQqfCSLUcdMaJTYhX3CLVvSkYV+IEhfFoG/K@vger.kernel.org
X-Gm-Message-State: AB4q+uHJC6YGuCDO/VymBMz+tzcSuznx9Vs5r8aSlDeY4YF9grj3LNOl
	Z71VNdDcIMeIaZEDdhK7p1dkKnO7tKH3Zqiqxrs6KOHqsHlMtve+l6oM
X-Gm-Gg: AZFdTZd2gZS+RxwvgaXtnpsnr19mLsQJeg7MbnxMZexi5WBZiF/iFctfsOKbdcYuupN
	23M7z4KOcFvAGhlxDpi2AAdvjkL4wH55w18UOid0ubfeS1Ee9ON6NFDenRR0er/t2hiKSmQmFcB
	ZlGlsQqW3yfCI7aT+co7/PRcOV84h9mQ/mA17zIIgBfGlOrCVKPwBVwn6LeZbFcYsLaM4LoQUQb
	+Mqf4tn4ECXYEdZ6QA5QBjoFTSCM3xyq1U5oOOpinKm0KjiVXcp8B3mSlabuaLoQz9Q9w2e+ymR
	tk8hZFLQWjA/Zk1Gzmk77O/VXm6/qX1joh5Nyp5y71An9JQsqS40K8TSEOI1fKkCc5kibgXgFHy
	xOSNRZi9J1F7lCOEx086aWy5oKs9ro0vrDd9RyzClz6t6h7R1xJOhTkub913J8N3kYZTXaMMzom
	Ya9IWhlUfRqGq9zCxhxmTecJA7i4dtiTwo2X1OPborERLNPVRVI1F1U12BgkRaEg2CppTXHkVKD
	R4W4brohPt0rsBM33PgZIwgA0r0JCRQZ1KErjupP36qJ1c4lZyPg22LfRoSl0cB4V8/z5/IG7DR
	VYWanGpKTrxPGgTmwqofpOpqlPjSRqLvUOk6SDtUb5Nq6Mzq2/pZWrTbV1RR27WiShWCQVbpd7G
	mXmLW/zfjistZNpWgriyXll6aZob/LGOmPkw=
X-Received: by 2002:a05:600c:524c:b0:4bf:402e:9a2d with SMTP id 5b1f17b1804b1-4bf402e9b6cmr35632685e9.33.1798563626055;
        Tue, 29 Dec 2026 09:00:26 -0800 (PST)
Received: from [192.168.1.102] ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm400623925e9.0.2026.12.29.09.00.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:00:25 -0800 (PST)
Message-ID: <fe69a70d-a591-4eac-bcd1-1d91c7312a93@gmail.com>
Date: Tue, 29 Dec 2026 17:00:22 +0000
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
Subject: Re: [PATCH v3 4/4] leds: flash: lm3643: Describe the LED on the
 Lenovo ThinkPad X9-15 Gen 1
From: Rillian Grant <rillian.grant@gmail.com>
To: Lee Jones <lee@kernel.org>, Ruslan Koreev <koreev.r@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Pavel Machek <pavel@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261011191026.149338-1-rillian.grant@gmail.com>
 <179198409516.839288.2293417415100693160@kernel.org>
 <20261021144034.1636708-1-koreev.r@gmail.com>
 <IvA-bOWrRpaeGbjjXz1l3w@gmail.com>
Content-Language: en-US
In-Reply-To: <IvA-bOWrRpaeGbjjXz1l3w@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Ruslan,

Following up on the ipu-bridge integration you mentioned, could you 
share your branch, even if unfinished? I can test it on my X9-15 Gen 1.

One thing that might impact it: Sergey Lebedev's VD55G0 v5 series adds a 
similar DMI table for IR illuminators, so it may be a good base: 
https://lore.kernel.org/all/20261114095815.74012-1-lsa.uz@pm.me/

I'd prefer to keep per-board limits matching what the Windows driver 
uses, including the 400ms flash timeout, rather than sharing one set 
between two machines.

Do you plan to post the ipu-bridge patches yourself? Either way, I'll 
send v4 with just the binding and the LED driver minus the DMI code.

Thanks,
-- 
Rillian Grant
