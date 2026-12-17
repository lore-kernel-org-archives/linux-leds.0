Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498291;
	b=VB/W4AmzLv2MM5aVcPNgu+0Kh7isUqnNv9UZKRmW9+QGNGtg7F8j2add+pTzVN1pxjgK
	 MLVkUXFZ9wc9zQsrtH3q75I+A67UB2e8BtWjZf8VDb6lgRXkE82e/7ClbCfegawdGwaop
	 eRlPddCsTkHqRS0w84djMkypmdBAfc+6o55W6vP6wBdaj0pynUHhoRPT8CeRcHBd2RlU1
	 itUYGOMYvvDEfwU5m3Zgoq17dbFwjIqSu5sG7bsWHePx2C0T9FMZ0u5FMHIFbzi5SwEJS
	 7+FnMy26K5hY2eHgbwoaT+Oe44BOpJk6gP0QZCk0PSSDpq1ZqiSb9VeeoBkQ6o99FEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
	b=L9P3QBgocxKMbk73gqe+aC2j2//r8EcTc7UOJvQW29zVrhvkdu48UEY2Y6AeM3CWHSAY
	 8brQKNt3gkikfqcAy4lQ6PBezSiO2SsaletqvbqLEb4zKj8+QBwAMfZuh0yYoWkwg29gB
	 w9R8gGvumYsIyGyFc13YGGr/N0RtQ0ssRNWPBPYxeNQ5Mjsa8jBhvZV+Q5tKu022BMwaX
	 IJ3K8e7NN1OWcEPFtZwnpeJytvkscr9ntEH5GF2//FlblSq4e3PEgJaqIplIKYabKLJRg
	 +Bynk8a2gVrKvHXPnKMrYNfwmY6dpeIvP3u6m4L2R+KauTrVxVkJyet3w3k4ilaabdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=dG66ejel;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1728606A32D
	for <linux-leds@vger.kernel.org>; Thu, 17 Dec 2026 09:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1728606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=dG66ejel
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff917a861so4474571fa.2
        for <linux-leds@vger.kernel.org>; Thu, 17 Dec 2026 01:04:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498289; cv=none;
        d=google.com; s=arc-20260327;
        b=rQwwHMToqlfR67YdfPubz6vz2PvHZrbKyphSRS30ZArb012dBXr8hl2cPG3zZTZo45
         V7njtGbFGy+fEETIbTxhwmaE4x2+khO7rO30ZhHOHNf4V6DB/6NKJbL5LdpEHadNxBYc
         L89AJsHOfBIBjA0Crsh8VHflHyzUtX4r5drae+xR8e/8c8Z7MB6O8rvfSNC9KiLZiVW8
         R3baHkW9pOn+gktX1+6ZBSYl92m4KI1CBGO7Tb5oJnrGOt/zSOuuU8INP76OQr4XJEh3
         ZvX5uSSebyLV1SHqvVGwbPoKDv/wB6d8d1ahGW/XmOPfKB0Eik8lClmqhcsMvm6+Cc5R
         fTuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        fh=GeYGnv15iXcjxZfd/3tRGRJElAbg/x5ZX440zJ2gWeM=;
        b=EJKYuLwujefgmODRsoxgofnEhh4CS/ZjTOx/V633oK7nU9vtJkXNjylUVprhMp3Zmo
         YP+zKEYgeyrX26/NPOy/BPTVY/3VhLr6dwz12Fb7S2agHiuFBFXKE80+WtU0Oobjq8J2
         w6aMbu33PMvQ9ELSGmZezzZDDUEoR++QhYmyuXiwlVLBJtt3Yqay6Go94FtL2HIc58Rx
         btMRxeMkHrr4ePplYpWOlML/sG6wgx4d0kZumoANbzf8CM5ad7qxYtl4F39MAJy5JEjC
         yUQQZbHlyhJzb+jwJeGr3pRsWfaF0waXIA0FJlL0/wJtiwYhgB+g3k5evqs0PejBoMHJ
         +Aug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797498289; x=1798103089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        b=dG66ejelMLcvBnwNGtbSzm865Ss/qO3gFHfcZNx4sPaeh+o39z0Wl3NsmUlkuv7vIK
         o4TsbZn4dZ37HAuFRTQNpdivEMtBUVjNOsEqmYtRHxSLawkofjBnr0ahQiiFYJDqw5OS
         9JC9zdi+/zLoihGAxSpN0hTwFllXTsxKoDuLL/EGEVQkwoufzU996QaVuRGt6MT3jn6D
         gInL372x6UhUzqpMd8URUV8S2S3N3Vij0jFT9ZbiuBRVNcYW3Vc2+Z5de60sZqMEmKzj
         tA+rHlJYwPgXG+I8P+WxrSH4Hv6hzXzApLyFifT8SXNsg+8a7N7aX1HdJYRp9qPAJU0k
         Iq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498289; x=1798103089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOg623/whVXj9X5SZlNyWCXFYUMrwG1d6c/WaieuiD4=;
        b=x4nkA2LCYTjLLnj9wnDp5CzJI/s+skCd2rYCod6wi7sy10TrTWF9OqItYNqPAIL6gU
         yzh46pDfxJhIiHb50mskG8WWrV0qq6j1A7BKDRzGUStaCiPzRw3jYiR46aRJ1wpPuL7/
         g+i9kiDKmKs+FHEycxYvoWQhO5dKZj8h96zZx5qNmbHzzDrNG10TcK8zWHZARtntNB34
         QOSQ4eEpHvNisKI2w0DkK3iy/+iHH7cSiy17bn9QkdGVZqeS7AbkwEQgzyAdPMqqN0xY
         CgZpQHga8iNmQBgmZfm/tAr2s8PX7GU+xxxYrt5K+Apa7HLyAsqO4Xh0a/M8Ev0NNapy
         LbvQ==
X-Forwarded-Encrypted: i=1; AL+hErG1aGc3UvYT90wUzXI2nkW6lDmZ6P7ZpasG5Xu/3YgKWMgyegOu3rg7Y6oKJB0Qlx+sz74FnbayIlpR@vger.kernel.org
X-Gm-Message-State: AB4q+uHaoZwryrfwZ3OHi/Rup+PWyctSDWYH+zVociAsC7jq4T/R4eCt
	L0c5VNEmtvhvuBcRYaGCB+2Ezl578Tgv569DY8Jenuxv+6epPj2sHsSGzqL3JTUI6ypXzKUzVI6
	dXCfghr9W2wFoyqSLkAjYSA1SxRjBtw0FKKEgkNrEDA==
X-Gm-Gg: AZFdTZdzHzDI9u+duCko4fvT73jtWNdulBSuN3bny+VmDyrl1TnX+Nlqy8uHWQnatxF
	MDDDZPgaRpKfqchmsyykxPZ5+R4EtzNzwfSPAkrIseJJTSyxaqTVrp++lSj7RY8R2GXjWRQvT/T
	6JQ31AHoM4D6nNjnGxxRMEyCUJZr7W+tDWyiZbmQjDKtEurRpDNKARkuUZrxdBwRa8+E8iU7zD9
	qdfMBFCMQvz7atfpSy/Lkih/Vj5Cy+a+naaOED01gGqrsxpO8poKZWCPWrLRTUFpgBFZhgbb9yK
	JNlsHO4bsr9QF3u/wgDL2vKbkl6v5Ef0pICY+2A2V4iUXGBWoOVpUTUMurigcHZqkApXTze8BUL
	rEtsJSJBF2zYGA0YZE2iO3OhAj3vK8Yq7S9Qj9zvL+nFQyYUIQ7QU90h9dw==
X-Received: by 2002:a05:651c:a1b2:b0:3b0:1d19:699a with SMTP id
 38308e7fff4ca-3bba60de88cmr2879241fa.21.1797498287191; Thu, 17 Dec 2026
 01:04:47 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com>
 <ayK-cabdeW4cXc6n@google.com> <ayLBOfO01IvIcyfv@google.com> <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com>
In-Reply-To: <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com>
From: Zixun LI <admin@hifiphile.com>
Date: Thu, 17 Dec 2026 10:04:36 +0100
X-Gm-Features: Aa3M54q-5v19pTsuKE1O9u9XqJigjZEEzQuC5C9EWJrNGY5QBWGbNzd3i6MPWYE
Message-ID: <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:05=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 08:55:31AM -0800, Dmitry Torokhov wrote:
> > What we might need however is to suppress setting LED state when in
> > K_OFF mode so we do not disturb other parties.
>
> I put together a patch below following this approach instead of scoping
> kbd_start() to a single device.
>

Thank you, I'm also prototyping a patch based on your K_OFF recommendation,
at a glance it looks like yours. I'll test your patch and report back.

Zixun
