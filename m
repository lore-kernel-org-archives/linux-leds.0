Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439362;
	b=YhvW1zHKYJ/go7fbRvtWhEY/kkm9R1Yp/8xfWogpmp4Im8tg35qWBQgq/UfGp/W77C7S
	 e4KYK1F17ndwHRsZXPsoJjj8NdGI7Vp8+uTUCrsJW2zt45+Y6dD1eCyezcOtS7UgR6CI1
	 gz1bBNn9Bflg7SNeQ7fezSmOYfaE7oqu67viXcNsGluMIhv0skpCL9W04c21owiRaA66a
	 IiuzvsZP9mbAJ7Fp6MiTESL56OGcTWxYylrSa0AUKrbKOT+vxc6rMPyO15CX+eiFEIeQP
	 9/cffm6CT3/t+ZJCIles6AeY7c0J9F0ySifvdw/qF9gE2jUx1TV1G2ES6kmmHAtS09Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
	b=VDv81NjE2yIKJDWmys4oN7GxzbSRPW+Wb0/nDvamUnNQ4mD/z8kVoR07KPbze6twt7wa
	 dPQFVHwGTSWFVs/TSx358izQOZaVVdM0tf6jMUAqsTyobch7DAbhm4hWJeBnI3Kkd0rXX
	 C2W9eykN8TmT2zECRa9esOrcuC48rlhIIcXe/THZRuyYGKs1X6qsDRSMOWUI4Q7QqLPeF
	 mAcrQDZC0CgKIjRotbEj2pEbtM4syo1mcFocuQeu3GshCo3NeRD6Gp/jBFHhfZascnlh0
	 qNGTU/YkWWuAH0g3P38BUB2aY0Z9e6ckd+a1utP0M5E23cBMWlNQL8kAU97GVJolUzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dr+VRGcE;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF4C606A322
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 16:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF4C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dr+VRGcE
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so2911553c88.0
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439361; x=1798044161; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
        b=Dr+VRGcEuwbZJV1/yigD+zoouNmm+nhzT3S1m81tmOwv2RZxas1v9lw2mMtxNhmkdY
         tXS/K3vYAWCU1GCrfNJ/ac2fxEidOGwr8VAX+yX2DwjvBcLqnW0A5JmP/KzoIkI1ISdO
         pbHbmSx00I/LSjXdDXbsTQJGgikjKOYjVQJOVdE2OLW7nFK4Je3nnfycubPH8xVB1Wzx
         7ohqTKtkONO1kvzdwNe+36N7PB7g/fuen/jcu4/BqSk9BeiGfYuil3zI6clU84RqejQV
         uuf//6VWFnpu4ROzGHyQCB+cvkRhacF3BTt0JI3XuJewX79Vpe/U/7oTvpGA4oNCnPYE
         BLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439361; x=1798044161;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/92oLeALSOv3KBqIWacquK9KWBgGhzCaBXzjUDfIDZc=;
        b=Hw67gOUGpMhnpnoSztPEIMGo+NE3uQUAgS0bfyk1dxjLF0V5wEiy6bQc2ULkgZ9P+a
         as1CwVZEaFaIuWJfzjR7khygBRy3HRB6mloUCEbNVe2hmywO6RBa3G0+TYIB+UBy33UI
         SU5xF8i0qGHBX4m8KSt1nfSN5BIQI9ek5PVNb0L+XLFXL8F8Luj/MhNgISI8KruhfXfG
         SUiPs6mZciU99nPi8uL9QUhZt4mOMn9qV08nPEqf/hhPIQ2Z2C46N4D8DijfpSDB/EQt
         67gFOAqEKukQwdAMryC1WP+GrNWNG89PF5Et9ket2WM2LAtbMzH/2OKd/7F0qLwqANyo
         erUA==
X-Forwarded-Encrypted: i=1; AL+hErEqaUCxFGCLIIcz/iRJ6KnIBLN/E/8U64MGByJ0h4L7varOnDUN56m02NYiJSme//TMmtEacmB4bI1B@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ3euGvw0Yd/JHCVMJ4/eaaCbqaANpia16U5QT158mUVXUBTKB
	uAz8b/r9hPs/rj2wYviOK97EjaQEhbxuyb0mYX4LIWQO5a0HfgOofhwh
X-Gm-Gg: AZFdTZc9vZ8SDUFbSeAl+zA1Xz4uG8Cz1k80zQqDVW9OucMuKcQ/RmGj5DDu858FoB2
	72jrqE90zjNX5jc6YdSWc3h1YHceL9/yqqC3a5ccJqNWxmK46k/j1ymGTfu4z0ovz2D9v1m5UkT
	Mmo7spLTuWLugG3C1EUK/0qfFfCj9hoQOyLSIIwAsm8A0nhlqfNvhP5Nw9Lg6c0fHMsrYbIkRBQ
	E6R0aauqnFTf0icT/fn1bxVa8brKyLPSsu6MZNmPxucM621ZdTqBx0fEGO8r+ScZzLLoCkJ/01Z
	YnOPusePBf3bkEEE8N03UW2YE1Q4Tc8HipDrH+Yp8V1AGbMSVrrBl2lrWSdlNs0/KPA3tlbtK3o
	6vBGQ+/L38wYopq2FU5HJEawf8AFge9BclT1nRjSJIYUzqH1e9mdZCiO+fqmQrWT1mm9zPAmpQq
	caJh+6bZIMvgGYPeZa/y/i1IiyTO4EZdPSWGVAUFFSc2nYGehxiff7cPnZWs+RDV5arhZzQH0tO
	d52dSW6VuqW4WNXSXpp7pccZTc/7GHQfNQy2EoCSNHgb1um3DccoHnmQmVBzS8cvzIQ4xBam7GJ
	rE6cck+wLJ26mhi/jgU7FuXwGiFDBcx4z+raMqmbJSWlJ7vJOkP02pDuaoGkYqgNnti86NQhJvp
	gR/12AyNSUpFVUPY6
X-Received: by 2002:a05:7023:e58:10b0:1b5:aa3f:5ed6 with SMTP id a92af1059eb24-1b8ed252bf0mr2585062c88.18.1797439360342;
        Wed, 16 Dec 2026 08:42:40 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4190:c5e8:3057:f27a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm11559356c88.6.2026.12.16.08.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:42:39 -0800 (PST)
Date: Wed, 16 Dec 2026 08:42:37 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Zixun LI <admin@hifiphile.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
Message-ID: <ayK-cabdeW4cXc6n@google.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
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
In-Reply-To: <20261216161551.1120431-1-admin@hifiphile.com>

Hi Zixun,

On Wed, Dec 16, 2026 at 05:15:50PM +0100, Zixun LI wrote:
> On Wed, Dec 16, 2026 at 08:45:16AM +0100, Greg Kroah-Hartman wrote:
> > Is this a new bug, or has this always been this way?
> 
> It has been this way since v4.2, with commit 5235552273e6
> ("tty/vt/keyboard: define LED triggers for VT LED states"). Before it,
> kbd_start() injected the VT state into the keyboard being started only.
> That commit routed it through the kbd-* LED triggers, which set the LEDs
> of every keyboard. It has been reported to distributions, for example
> Ubuntu LP #1845214 (2019), but I found no upstream report.

That is not correct. In console mode there is no per-keyboard led state,
they are all synchronized to the VT state (on switch or when explicitly
set). This was working (modulo bugs) way before the transition to using
LED subsystem and LED triggers.

> 
> > How does this work properly under x.org?  Odds are someone would have
> > seen this by now here, right?  What is different to cause this?
> 
> It doesn't work under X.org either; the test below covers both this and
> the latest kernel. The X server, like the Wayland compositors, writes a
> keyboard's LEDs only when its own lock state changes, so nothing puts
> them back. The Ubuntu reporter above saw it under both Xorg and a
> Wayland greeter.
> 
> It goes mostly unnoticed because it needs two things at once: a lock
> state in the session that differs from the VT's (NumLock is off on the
> VT by default, and most sessions leave it off), and a keyboard being
> connected or ungrabbed while it is on. Then the LED is just wrong until
> the next toggle, which looks like flaky hardware. On our production PCs
> it happens all the time: NumLock is on in the session, a remote desktop
> tool creates a uinput keyboard per connection, and the barcode scanner
> application grabs and releases the scanner.

Since Wayland or X want to manage the state of LEDs themselves they need
to manage the whole state and fully restore it when taking the control
back.

The behavior is not a bug, it is a design decision for the VT console.

Thanks.

-- 
Dmitry
