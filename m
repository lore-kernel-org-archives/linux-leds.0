Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127859;
	b=Pzwg2jnEWbB0kuWrE1EZozgDLBHn5nJL0Q9VNVhPCFO1SsrhgcQkW7k516btu+LCc+ke
	 /NVTVyyKaV1cu98nsUXgPXiUcE7OT9HL0zMnrXGVQ6XrFGq2vb7I3h0c5r6jLzfk006s0
	 v+f/+iswsO0kd8O5gg8c0pZw3raLm6pyIC1QdrV5LU6xxBPqTgaONSWdKmbwkg4ViCTXK
	 /YtPcvb8egFN+Rj+VBdQmt8O6CMot/53+MCxT7PT4zIwTyDdtrPI32klQVgVQYBIvAoJy
	 BfsYEXEk2cM9D3uOig1dJnjEdU5OldBQjuuRAr8qkT8s7cRqgtNwwftZ869YedrisoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
	b=n3O4UY/bFlUdmJuELvTXR0mu3DKB/KyS/0o+rKzbZxAl8uG4JIuE6WvoL3Y46DmKGeKS
	 TZtiJeMbc9pj8yhyOaifoQ1f3hls5Nwl3P4M17nblk+HphEwFsLegdhimwmtU29JSwSZl
	 UcYL53t+p3ItSw2Rryd0iQhkFYPvK2mRfKXu/KZFmefbm3F1yA5MOYZbVX01NTJFsN3ou
	 k+90FmhpNKTF8+PJdbEeTYNDQY87vJJoQErJWHs7LjvdYcxYHkV4fToQnfI25eaKEYWS4
	 qvdqOA4ahY+HsoHsPvuLqmxNP76p60w3jE0ukVUUgV1s7W4YlS04Cjb3Wn3GiZbGVTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l81dnG30;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A21606A32F
	for <linux-leds@vger.kernel.org>; Tue,  1 Dec 2026 12:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A21606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l81dnG30
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so1089790e87.0
        for <linux-leds@vger.kernel.org>; Tue, 01 Dec 2026 04:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127858; cv=none;
        d=google.com; s=arc-20260327;
        b=ZkMGE7PJWyD2rpsJnMoFFUZZ2rEAgk/U8qP5G/PxE9MvQdRDqbAFx+mQzwgzokpteD
         uJBjEPoQrwKo2LRH2OTYc2KtRlHKD4WzNTK+cz12ES+sQyH9KQXtpENM2e6ydzfIAu6i
         T7KmbAfa23VESU6umbCWfqCAxqVNuGwA34QS3RBiTcwfIkfvIL61RMt/ohNB1BRIoPBt
         YlBykEHuaSBf0wMnEwFDTnFzkSPS41IXyZpdpJSI4ln9143y5hqdC9A4diQqbdzY3rK7
         UymnlhSMCsmLlA3W6ficZRwCE2S8UyylG/cs+jqxzlDLL6h29BupLOMT7YNMV8vVoC89
         GuTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
        fh=Py9HTI+BFeUopiDgNX6zgyAqglMaLkMNrIWPT9qKG/Y=;
        b=W2BXUi+Z4f1UwvyVTPR3DV7zReE4dL/ze5soBHHJHyj+YDIi4ZPWSJkrjnx658QJu+
         Y2pT2HGBQdYByy7EKhOUi3P1vJ6EtrQhmM33M7RUOxIYK+WATjd57LOCz+66NfnnqtUO
         iWMIOwM7D5gUIYkyd13cb01sboBBZjFXiF5nBALDXTOKilljZTXiF0j4+n1RrjfChwIl
         ky+W2eTLOZPfeFxsGmMUNVW6PJVeQ300a3f7lbilfASV6KVLgYpM1hVXfY9vRbLKDgIA
         z6I93YUIfBU2WNQCBNfUTlFl5EONgo3Gfbt1Sgb51Naem5ZQMg5VzgyMhieqqhbAh4nh
         zV9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796127858; x=1796732658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
        b=l81dnG30afRfbl4F1/NbrDaW+y1Fvkf0SVyhE/H6ec17iStQMwIGZ8d7eVXbxXMYo2
         dzuyKT263vKvlP9uG1OLMNOMw+IiQS6KtAo8Q5N7Wr4UmlUrbXabvgINVw61ovZkWoyP
         CCQKv80c5h1/NvQANkvSizcM9FPYWKkv1G/t0AFTS0W1+b7priO/AI4jdwgUgzwbZGWO
         NxINn3tcuriER4fJNrrZWn2alaCRasbsHg/S0EikS9SlHrvavNYAUg7zMraF84IvsxjN
         pH+FUAAWphy8C/ROAuc1IX5la4efAOqnF9Ktaz5QFRT4nMOMuuIFVe/YPI/7UGM+zzBB
         tniA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127858; x=1796732658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
        b=MJyMYaOqlH8xbrYr0Ey57mVlu9wUt5/rEkHxJmcJLjYGY6BNf3lOBwkM50B/6CicXm
         6TYfqrXu9guAdIJYbhfzoWu7yBrwh/e28q10gfoiL66JXeKrBh2C840BerCNkxvSLgha
         cIIzTDftR1pKdDOT0KOmXP64Ah3Z1bXyjlCotpAk/MxabTaFWOtzomUbHMkXBXA6s1ZX
         07fENmpJvRBNw1Z5BzlMoRMLhLxXDlOWstMtDfhOE9y9DzCqinsH3L5ECnJfBLRwOkkn
         Fxo/P8MNEnOITsBfGlS9WQWQnIKIngRjX3daeG7iivByW5VjPtduzU+UyHdCANs9e1yG
         eiQw==
X-Forwarded-Encrypted: i=1; AL+hErHrxQtLcbygxRaH9q5qEWDiYF5q/K45NP+HvfH9zKFyTOP2igv5sPRTJTSOteTXSxj7zwR2LhXwM1NQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9X3Oz/d83sgSsn4nslZeqRWgKfrg6JlCKdGkwaFUMH4W2rree1
	GKHID6Ki1Tqn48mUgF/s7tefXVX0PBuUsEQ+1/p8UIIeP41p4h3srY4t8TmDeq0SlGrUM2UzHSz
	4EUBqnhUZv5cHEEx1zzm1TUoihjaaJaE=
X-Gm-Gg: AZFdTZdgL2ziPxdAolRnEXVrLRa7a/5NO45eYsXZ88APduSU3Agtzm98X52l2zhQFUy
	Os4cuDF5EOrCLEIy11/CRofY3KDPhRxJzbIF6o4bk3pC5mZ4+vQw7ZIhxHeJIML6djesMB8yTfu
	5x7WvDy19fyZXj9Ds+wpShjyzcGE7e7sFETm6Amh1KVRZPwmFU+EqG/r0bBn5byxFYZ2VsGwaMP
	HNTg56Rk3lg9V/Vi1KcHcdITo1R9r8FN+9X7giTkT0H19TPKpK18PstuNWHbRTxSmXGJZ2kHD/P
	dO5nnGU4ki/PM4Xx0RaqJCtDPwTI1xDO/zioVSXMqBpm4uRuW3LvWPxEVwJeIh7BMzEoHuZLnl9
	2KD3rR91PT/QC5JEQ5H3n4B0jaDEAvpwW0FJ05azm9mAnMNovwzlw9AjjT0skjsoVMOtWuElutQ
	INYtI0Wt4hEIgCMncE1RSunXzMge7zW5hgBlvvQBznzkmJ+qqvcfTKwiAkEd1CAWF9i64h3CeJb
	sTO7EFmAR9ADHOiun4Mz9Ns54DeFDQmdqNAJwvUIukJrg/dZDRpgWaRra4P58OhAGzsAOJs+kJ7
	qWNiWWdR6EQ2QvnErw==
X-Received: by 2002:a05:6512:4011:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c33a8b0c3emr5704295e87.4.1796127857478; Tue, 01 Dec 2026
 04:24:17 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261020-hid-lamparray-v7-0-47418b667b47@tuxedocomputers.com> <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
In-Reply-To: <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 13:24:05 +0100
X-Gm-Features: Aa3M54ptYY6KzTUqSU2SLgdymXD1157QfSZQ6866yI9yikAyl4yoiNhMz_QA-GI
Message-ID: <CANiq72ne4Fs37BXwDM0qQvcHB+1k_Nzs1cAXsjPnPgADgOAOjw@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] HID: generic: add LampArray support via
 hid-lamparray helper
To: Aaron Erhardt <aer@tuxedocomputers.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Cristian Mazzotta <cmmazzo@icloud.com>, Armin Wolf <W_Armin@gmx.de>, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	Tim Guttzeit <tgu@tuxedocomputers.com>, Werner Sembach <wse@tuxedocomputers.com>, 
	Hans de Goede <hansg@kernel.org>, Pavel Machek <pavel@ucw.cz>, Andy Shevchenko <andy@kernel.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:27=E2=80=AFPM Aaron Erhardt <aer@tuxedocomputers.=
com> wrote:
>
> Am 20.10.26 um 11:51 schrieb Aaron Erhardt:
> > Add a new hid-lamparray helper module and integrate it with the
> > hid-generic driver.
>
> Since this has been sitting around for a while without any feedback by a
> maintainer I think it's valid to raise the question whether this will eve=
r be
> merged or what changes would be required to get it merged.
>
> In particular, I would like to know whether this implementation is going =
into
> the right direction and what blockers there are. If the feedback is that
> LampArray should rather be handled by userspace, I'd be fine with that. E=
ither
> way, I just want some clarity to move forward.
>
> +Cc: Miguel Ojeda, Hans de Goede, Pavel Machek and Werner Sembach who wer=
e part
> of the original LampArray discussion:
> https://lore.kernel.org/all/1fb08a74-62c7-4d0c-ba5d-648e23082dcb@tuxedoco=
mputers.com/

Cc'ing Andy and Geert as well who take care of auxdisplay nowadays.

Cheers,
Miguel
