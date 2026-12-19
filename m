Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797675641;
	b=Npjpdo13oIf1z3L3yejNMufuioXeSkcltZKEQ8DNAF1GeI7JTjbxza8Q/N79AUexMX9b
	 tHnYNSU0y3uQ/8WZHKX6yKiERj8pvnCjCJ7uAikXn73Dvrvrzd3WASFzOdjhaKwanu744
	 4OEuT/PW7asheeUoMgOJwx64JRbqqAkDLsgHdFhrnWNczYAA+xhgZ4w6Nq8uCpGo5T8Wl
	 b+MQdDA/drDHYhZ9Ji1V+2JEhFB05ZUGKO1XnMR+XFvFuewkk9haFz/NFcb7iIYG0E9Y0
	 fccRF2p+eLo3lBpN4cUX+kByPqq2RCvWsc+gr2qsI6i7ea73p9axhT7ldrEvf/12KQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eb120eIURvbG2CHcv7q+X/+BwRzZmPoAfQOVTrkJ6h4=;
	b=ATKsOjSMiNl1dqXsAInsx3K4ixxcwUppZIc7fcQ+oKNcaRZEiFtJ40sFxdwvFOeL8vvT
	 SkDgg0G9dBrC/+05fbMpFqntoCLOehY2MlEO4D0aavEBigJuirn/gUE5NPQa8sq2Qc0AE
	 xT6YGEw07SmgNx215uZPR9i3DFJrywjj2kHFLxAe4caz+Qw+sE4Ht7DQMmCbymue84+2U
	 lijHSBGJCO673l31uJaoEPUHv8G06YB/VfFj1YDYmQpa67icvo6BxQSbpBAuyMk27UGbE
	 6cLF7vtYIQjtBHeNtdwuXeQoow4Vw7XbpNWbKB7rkAd395XShw1ojnux1UwjZdcR87g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pn2/+80s";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B052606A32F
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 10:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B052606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn2/+80s
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a192844so404928266b.1
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 02:20:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797675639; cv=none;
        d=google.com; s=arc-20260327;
        b=VOyFGCyw6QHEnHmlviJKoFcxo+kvlxg+5YLoxiE8UP2i+Vnvu25H6Rcj+CTcVK6gIx
         FDildhAhAqZbC34QioxQTMkboTGHb1DcuQqwAuBKxaoIY4IGRQ1vqQ4jNMm42W5UUxLD
         2TlwpbaBPf7Vs+g3LQ29C8GzPINi2ElqtFv3Bv/CN3cqs3w1TKkXmBwor7gLHg8lDy0x
         e91jVDQR9/A9k5mngEA2VPHVtPDIY+7Zk4NfBnU9ncf/PRs6pNO2huxtgiXR2U/Tg4fV
         M1dQr+52IlFiGc+G1ntSLFuZoOPQhGv+//RX4nOqAd57NmqVhP9ozJw4J3i04rXjHQad
         KetA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eb120eIURvbG2CHcv7q+X/+BwRzZmPoAfQOVTrkJ6h4=;
        fh=ITdZrf4Vwh/cIOC/A8wHornF5AyMccnv6N7fszKUE4o=;
        b=DNYvXXUWSZUVdqRydxbAjbHu/e3oYAfQW5Drry7PlykNEnia9/OPpxQWvczaL4AFxG
         9VQMCpupZ98FfcIQo5k/IM/gi+nULGLdkRbFlN1//JkGxEwEKd0uGoFDFGN6OdkWE6rO
         tHUnCsAMHztoNKYDLeanYAvd94t1J2Bt4yLsp4TJB4EJdfJG9GvRF4nmA2hV4npUkfDw
         NGszmZBT0SYNijLIuyv8ungGbOHs/Roubyl9/ENrPhP7aXy+Mb8ns4a5LXx5p/nyu6ER
         GCvU0wLwiUaY280YjbgxXGH8hub6PVDyGChl/F/ZHcgrafrSA/E00G+FW5SG+EHXE2WP
         C1PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675639; x=1798280439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eb120eIURvbG2CHcv7q+X/+BwRzZmPoAfQOVTrkJ6h4=;
        b=pn2/+80s8Ckqe72ksYDHFXQ8agAM336TfhdnfRZxJjvZCOVLufzBJ16ROpiPCJ2lbq
         wey9iKGE8XSHd/lPcZrFhiNkpsGW6Th09zzicCbFrx5z0tB/NVv9SoCh/x5eQQwMgXHM
         45txY0+n+ps4dnwboo7LlG1gHBluyQfFVDrvf2cIIYyud2/L39znTbu0o7V8svGpj+AR
         0FIcT5FKCsBVthKq47+C+XkKvRb83VKvKnvv4C+RUijjG9AlqAIeH5B9QOhsMgVkpTTe
         FSaxzvTjScESgNqRfFIu452cWyaEjY5nqUlI0Cn83tHpcclk4BeQdgvWGYzKc2a4ZS6+
         sBDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675639; x=1798280439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eb120eIURvbG2CHcv7q+X/+BwRzZmPoAfQOVTrkJ6h4=;
        b=hAcJbwjxvJmTAMQjBUsAK4GjAg6Oc/pKriZ+56mm2iqxAj4/aMMUIVMU8Gqkn03q9U
         /AvJZf9ACASMo1JjyFPbNGChxdxM68YhItqw207nstv91azvTkHd3Sy57WA/hhykzQNR
         EIwzKDYD1j/i8biTVb82SQKx9OwxhHfkYZKUAPH0yRxovAIXBRmuvAbJHol2vnKWJtkv
         KLmEHVa6iB0N0uBMQXr6AftBkIBBxPnZanmBjA2XpjMozHfZ14qV6C5yLgA2gGvhaDRQ
         PP4OZG0q2XbJqHKrLl90HXxmZTATIDezp7SaLFJvgRtlRRYD/JTcVLoaRtXuRQMVjIlO
         O0/g==
X-Gm-Message-State: AB4q+uEKrDT2RlmS7KfccL39fqJO+Nv+aJ6V6irZWWRHRLeuQL78yM8H
	BVshNaOtarkqPyoC3FZ4GBi2UDPi6Y28eHdf0JYRbS2itSHpM/vXHzRBa0l395yoe5zAfHxrXQk
	4Eg5ca3s/l+O88KTGq8R6VkjuFvqTGiC7/PiBLcqifFuW
X-Gm-Gg: AZFdTZdAdQ0xdnIBr4YKyGzm4jfYVq0nKAF4IktvExxHUJ5nw2KXMBLr1kHkCcNn24y
	ToYUtxInTG0Hc/tmGjGZlCQXcYJVOJa0xDNeM5y7v2Ej6tN0P0gTERTY/PVbc6UqWv9jtUWmmTC
	ocy8WwdBpWCbYEySdDFZ5YN8Nvmv8crY/VLfNBsUyc6anC6zCsZ687HRimm44wYWssYuYBNZNKg
	0fleqBd6gq+E8YMiblvEugp3XI4iSKO+WkRr3EsGNtolCR910jjow1/1opHuKRUt/w6Y6Ky9o2W
	cIEMtwkM/6JRZubjOC0B86SnP4D88FFuRNP1xXh2pBNGSYe8M7UbpmUwMQS+AUpVtsiyhbsJXBo
	faoGPpFpp9DApxjx8czv0UolhdZVXT+ZbjzMwJTwf+5KZpAzP6jWU2NrC7TsE2X0QVdrzOgX6BN
	e0y7U3t9bpPX2D+pHdhw==
X-Received: by 2002:a17:907:c490:b0:c55:66c3:72 with SMTP id
 a640c23a62f3a-c599c693624mr62586766b.11.1797675639247; Sat, 19 Dec 2026
 02:20:39 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215073121.565149-1-jerrysteve1101@gmail.com>
In-Reply-To: <20261215073121.565149-1-jerrysteve1101@gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Sat, 19 Dec 2026 18:20:27 +0800
X-Gm-Features: Aa3M54rvj_quLm_ordmJiUlYai54exWtFlLhAOZZ7NkbJBtlnnPBrhBzysGdook
Message-ID: <CADOC9A8CYzusAAOkWO0PihNjsDRChDq_8G7D8QuBs6jk2_QU7g@mail.gmail.com>
Subject: Re: [PATCH 0/2] leds: is31fl32xx: Fix chipdef entries for is31fl3236
 and is31fl3293
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

Jun Yan <jerrysteve1101@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8815=E6=
=97=A5=E5=91=A8=E4=BA=8C 15:31=E5=86=99=E9=81=93=EF=BC=9A
>
> Fix two issues in the is31fl32xx chip definitions:
>
> - is31fl3236_cdef is missing brightness_steps, leaving max_brightness at
>   -1 and skipping the PWM register write.
> - is31fl3293_cdef leaves output_frequency_setting_reg uninitialized, so
>   issi,22khz-pwm writes to undefined register 0x00.
>
> Jun Yan (2):
>   leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
>   leds: is31fl32xx: Fix undefined register write on is31fl3293 with
>     22khz-pwm
>
>  drivers/leds/leds-is31fl32xx.c | 3 +++
>  1 file changed, 3 insertions(+)
>

Please ignore this patch. Sorry for the noise.
I will rework this series and resend it later.

Regards,
