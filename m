Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440136;
	b=1mGzV/nB/ZIy8Ewz+3kXS6ZpCeYQPZG6PCYuyTPqCs6OtX+ZwdUTEw7YMTw2H8uNEJhm
	 VwPUrVyVuj3v0wC+AJWBzbXc0PiwyNNj9qlEzrak2FSn8O5IO2djjb2MsVKzl2cGtVW5u
	 uLSRMczFN0s2lhbDlViYJs2WS9hkzpiXtCp55BAZoimDRE+2hagl/7MFNOSlw1kHqwQVA
	 eb9G0UwCh6ucj6FUKuyknfa3ZalObrTYFuhsFq2uBdbHV6ZAmRaV6s+RlhrDFc29L3YLL
	 gf8XtmObGZQopNwCqa1LQyvV3L74cqBis+ElY8BSYu+4kgNSe1lzERoR5vIaed2KZzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BD7TE1Ey5BsECOAoR3TYTf+MYKKdFv7TTnBh6760Q0g=;
	b=e0JvrqsTTB9rfRhTPAboySIYKlgoTeDGL/zQ9W7QOdKn96CuTL/mrHwUafWK/grsraWj
	 1Irgi8MypF6MUUyv0pj3GLfgFbXqvS/7Vb33+LyFttihOLy9ovw3cSPGtv+v72r1UaowL
	 erc8ag1ld8Ju3uGmxAr9HyBOdAufBdp1F4REuXuhHBlbva4wvYYaJWSzOQCSWzckH5H7A
	 mVh/9yWry3Ah9ZtvnqVduTHny4aEu07aYaQNt3E/XEF5727eNkkl7bxTbKOMvK9b0Mzq9
	 K27neHWc91H51fX0zUIr7zPCBxkCjHhOhHqOxMeefqiFhPgCnH1e9FR5YukTo3zRFmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rfEu/QTE";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB9A606A326
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 16:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB9A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfEu/QTE
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2353706c88.0
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440135; x=1798044935; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD7TE1Ey5BsECOAoR3TYTf+MYKKdFv7TTnBh6760Q0g=;
        b=rfEu/QTEDIDLbqbUDVVewZBh0Lfet4QLCyVdev9t4mMe3uOiv+S2rtwYcrESGKwxQV
         HkmnQrwRgHNND9+Om7MxwfhM7jBJ4IjruXgl1vpq67BtIf6hRopVLG9pylSDY5pYqMrU
         yIWpB3PFy4V2913yuBslL5eUdjWassoBI6MHAs4QGtb+jI1Nchw+r0SEz7MZoSRB9l02
         XAsZw5K6xzvs6R+vgioVdpIVG4ojcQaFQGW86SsgrG8k1dCOK6/bPcsQUUPakN4x91MM
         NfyDX3W/5Rf+Z9YNZNZ6hbBrFD+3XhmsuqMla70UZdR9pbGjVmy7F75U0vVTutm3paLa
         D4hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440135; x=1798044935;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD7TE1Ey5BsECOAoR3TYTf+MYKKdFv7TTnBh6760Q0g=;
        b=XNzxvMJzPW/Qd1VbAa3lH1HPG5sOOaEb1TKbuUoTfR8be5hm1tMUBnO4ZfIk8tXTsM
         uIkTv8VbIxrTIQabDqWlmViAJam1ynzVraa2hzMcl1UpeU7OP5cdz86u6gdj+aE7Etqj
         76q+SDeR7edOaXThuhExDI+ryHzVTtqCr+jWV5PbjUr/CNNwRhdlH4M/oc1a/WyXD27Y
         B3NHYQdnrql8IQlRjF6DbWCIoX7FDblj4x6STX51wCtFUwMaWw1i1AwKLL0i7LftS0Q5
         N1Ed7sn9Av54ZEss8RLdJHK/IKTGMU8d7+4glXvBrINNAhsPStPkSdKNvtD/N3zyYmju
         IEgw==
X-Forwarded-Encrypted: i=1; AL+hErF5a1OgienaP43ASdyD2KECPyUy5Ys2emxK9XgivuDYRXeVR7KJXrqBMuMiLGTd7AKH69Mc8L9cm6eU@vger.kernel.org
X-Gm-Message-State: AB4q+uEtksr0xAo88WzFvZ/SKi+K+5NXoCMhgE18CmI0bdANyLkATyy7
	AjsEXQdc6ZjHm8bTd+/zCFGGIRyXGTT3P4Oa+XIfXNb9rKDR1X7r+i5K
X-Gm-Gg: AZFdTZc0G7kymH9SoVGRixMPE9pJfANTw7jWG/e4QnrQii0G9XvuENbs5wVPu7xF0Sw
	MfmmE+eumY/Zmqohm7LAYM8b2HbOx6Y0AMEuN+odSoZoe0MXKp/vEFC6KedUFC7OU+O1YwCrm6w
	qli6rG7pvFZhpQ8R/yw8NM6F4D3MtsVvpXq7cz6qPU/nC5n3XxpdUZk1YHhmlspdWKH3tvdSJC6
	rOJuSzt+iGmVxSU3Owk0wGaQd4A4A8+H39Tqn+aFPCGT9Y4dkp1lRtAjWaPKsUZqsR/5hzw4ga5
	2C59B1WGUTcsieuJcKRsw2oHB/O1TAnIx0PzYAvPJRKdsZvicyu0Md53yWCmi5vCE1AWoW7PyIx
	C+Pt1zGYy5TBySemDF0vgHWJVR4hjcUl3GXaPwNymzOr4oGFxhg9pdjkmMLBX0y25sIZ4XdJ2Z1
	kMvlg/3xUXRpOZQ78MoX4T0TgeaZum86WTiGXdFXc7wvUBnKUidtocNeUFTTaKBigztJXm+Szk4
	DK4MKIZoBRpXoUox3vrFyCLW8eOg4Wp3a4Fd8WBRp2VgJTPkJzlFLtHnLXTM3Bq712Xyv616SDi
	bFAkVVyUjfsRmdJYKiuCHk3GVYsXbarjsL/Q4Id9mUuJt+A7FaY6CFSbZmmIf+CuyDar8ZWsa1n
	fTrrmWFPWeStOpnOh
X-Received: by 2002:a05:7022:28b:10b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1b8ebb09c0amr2806783c88.15.1797440134900;
        Wed, 16 Dec 2026 08:55:34 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:aebb:3d9a:cefc:f825])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm12068642c88.7.2026.12.16.08.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:55:34 -0800 (PST)
Date: Wed, 16 Dec 2026 08:55:31 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Zixun LI <admin@hifiphile.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
Message-ID: <ayLBOfO01IvIcyfv@google.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
 <ayK-cabdeW4cXc6n@google.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayK-cabdeW4cXc6n@google.com>

On Wed, Dec 16, 2026 at 08:42:37AM -0800, Dmitry Torokhov wrote:
> Hi Zixun,
> 
> On Wed, Dec 16, 2026 at 05:15:50PM +0100, Zixun LI wrote:
> > On Wed, Dec 16, 2026 at 08:45:16AM +0100, Greg Kroah-Hartman wrote:
> > > Is this a new bug, or has this always been this way?
> > 
> > It has been this way since v4.2, with commit 5235552273e6
> > ("tty/vt/keyboard: define LED triggers for VT LED states"). Before it,
> > kbd_start() injected the VT state into the keyboard being started only.
> > That commit routed it through the kbd-* LED triggers, which set the LEDs
> > of every keyboard. It has been reported to distributions, for example
> > Ubuntu LP #1845214 (2019), but I found no upstream report.
> 
> That is not correct. In console mode there is no per-keyboard led state,
> they are all synchronized to the VT state (on switch or when explicitly
> set). This was working (modulo bugs) way before the transition to using
> LED subsystem and LED triggers.
> 
> > 
> > > How does this work properly under x.org?  Odds are someone would have
> > > seen this by now here, right?  What is different to cause this?
> > 
> > It doesn't work under X.org either; the test below covers both this and
> > the latest kernel. The X server, like the Wayland compositors, writes a
> > keyboard's LEDs only when its own lock state changes, so nothing puts
> > them back. The Ubuntu reporter above saw it under both Xorg and a
> > Wayland greeter.
> > 
> > It goes mostly unnoticed because it needs two things at once: a lock
> > state in the session that differs from the VT's (NumLock is off on the
> > VT by default, and most sessions leave it off), and a keyboard being
> > connected or ungrabbed while it is on. Then the LED is just wrong until
> > the next toggle, which looks like flaky hardware. On our production PCs
> > it happens all the time: NumLock is on in the session, a remote desktop
> > tool creates a uinput keyboard per connection, and the barcode scanner
> > application grabs and releases the scanner.
> 
> Since Wayland or X want to manage the state of LEDs themselves they need
> to manage the whole state and fully restore it when taking the control
> back.
> 
> The behavior is not a bug, it is a design decision for the VT console.

What we might need however is to suppress setting LED state when in
K_OFF mode so we do not disturb other parties.

Thanks.

-- 
Dmitry
