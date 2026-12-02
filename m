Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220322;
	b=tNuk6IGgPkVjNb2s32A3WH8dfN5Uy8VHCIOpgSHryA2Z2eP/kuh37oCn1eHVaaNNh8FF
	 Y5sCs85BlB5VZPh9zMD5gha6kNXvnpj7asqpRIlYTt+7P1NAwJ/U2i66Mf0qbXW0OLCs5
	 HFAG+Shqk67wEhSkcJDRYEyxkxAb/4ycGMBcOdXZhDIJ9dgbSLI5EQZYbChkLo4EghKTK
	 Ez4p6zfZfLziZNeH6nVYB7DQJvIasOaT2OOBREkEB/EChkRlhFwD/ZXdfvvqN/tucBrh8
	 2TqvLk+nz87QdxgGJw6/DE+7LY6jvpu68nA9n1AgpftQla4vy3bA7IY0pzJSdAMWgiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220322;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=QRAl7Ohz8MM4ge+7YV/mm7r0Yw3BqgqWUBzFIxy1LC4=;
	b=B1R7oqaIkTunSaZjeroBuEuI4RVlBu+u2u2Ttk0Z2nAUe/rfRvqr4DxO/AiLSl/54tXp
	 7GlxV4JYTbEppjuF7B3jDDq//uWbgnYgkhULV+jh6wzARhyerbU6LTviC9aZd2M1vYYr+
	 RlLIW7vs08um3UBv3QqYqeZ/jgIfgpEkVz/Ojow4GB81qvJrIWVZVFAucHrmxAHEWG5P7
	 TGNaONhQOXgKqS+t2nDBPL0EVbHpd/HodOrKp5c4R5dKAxAX0sctnIwY2MX3/Y3DekvzV
	 Ovbe3dsghUcAxh76DHi/YnZuSEaZW57tYE0GiC5yTFKdjEnYO4MLKDkHQcN9Nga8opA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTcbGWDY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D15606A322;
	Wed,  2 Dec 2026 14:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTcbGWDY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3D911F000C1;
	Wed,  2 Dec 2026 14:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796220322;
	bh=QRAl7Ohz8MM4ge+7YV/mm7r0Yw3BqgqWUBzFIxy1LC4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OTcbGWDYb8IlW2mtKnJkUhifrAEjU22FEizmF88MVSzliLzjq2SaCV3aObzpLtV8x
	 Ko33GPzyv/dtWVDOv2mDFeDVRX9MhMYPT+cMfObh7B/PNRfb7v/NK9GY6HH5vz9Opy
	 qTVfUcfQyYsh8jRqDFdUsMawtAIz4rJXnfmWmHlzCh7q3cCnuFw2XqqSRHpFWaXCX3
	 +BQY3IkLaZk2GO0HQ2YIWmNeNHWU15Wm718ZdtbtUWxjMWF81vORbOAXIo0w2rFh5I
	 F/xJRlwRenFp2bB+R3w1bkNA+twLJ0THUPNxRDCY0tVY8Ncka+/8xat5dyXtc/lAIk
	 P9p+k7YZdqshw==
From: Lee Jones <lee@kernel.org>
To: Matthias Fend <matthias.fend@emfend.at>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Cong Nguyen <congnt264@gmail.com>
Cc: linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261124101102.3884922-1-congnt264@gmail.com>
References: <20261124101102.3884922-1-congnt264@gmail.com>
Subject: Re: (subset) [PATCH] leds: flash: tps6131x: put the LED child node
 reference
Message-Id: <179622031924.63525.3043996572727384387.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:05:19 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Tue, 24 Nov 2026 17:11:02 +0700, Cong Nguyen wrote:
> tps6131x_parse_node() gets the LED child node with
> device_get_next_child_node(), which takes a reference. The driver never
> drops it, so the reference is leaked on every probe error and after
> remove().
> 
> Drop it with a device managed action registered right after the node is
> taken, as leds-tps6105x does.
> 
> [...]

Applied, thanks!

[1/1] leds: flash: tps6131x: put the LED child node reference
      https://git.kernel.org/lee/leds/c/6881bcee6db3

--
Lee Jones [李琼斯]

