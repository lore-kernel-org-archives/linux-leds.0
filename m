Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051090;
	b=M3YlO3pcaiI1ss/zIxvryWPNsjOle8kZ+6oDVJEaz5+G+g88LtrjmVcdAZMREUvZFs5P
	 XZMRnuQZ522TpgtRxn0417ijiHwq74k0t7Kgx0NpVII0wbZroNAsvR/CgqQ1GhX+nXzMB
	 P3Vu4H47UZfzygKmAfG2AKGv+pH2Oob1lUeenu4YeNxzQfl0IHrDCeHZ69ffzMdxe1Zy4
	 NBw25r/QrqXxWXypO0gLKY2MjZDuMtNJLQsQLBTAvZYzyOy8/DODQGqvUSTlFAP+oQmbU
	 qpCPnp2+CSxzBX9Ba5/Irws/d8j6fINptVqIrOH22Ojubz3No8fB82nTnreGwOSkAMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051090;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QdvBrV/Nh1G2JvH04NSTBXzDPyDntE92Ee+NAQPoPCM=;
	b=qQa4uJD5F6qsNZTUrH8/I/82RnZ8U0q8AtAJfO4leyE9ZkqpiaSgLdE26wWtqC/57cSd
	 lzsR08/IfTh0KBTxTrCPzL0wv3/mufFL9ghiGDpiGEfp/1Zth2zHszhhYKPh/ScbYP9mw
	 /mdqbOh1l+i/DWhGLWAOw3SdnyOl/2o+zMfIrOR6tiw6yiGAJrUnzyQLVWERJDru8e3yv
	 KWkB1HZirZjgHsQzpybho69TMDOLrdF6My67i/vfDASJeB3LMm8hcSSh21X3Hn21xpLIs
	 276oMwnEIDmtFmxNUpB3wfaOuxmLzbWJxVGRJMg22KNaTdyYsoMVEq8kRR9EtJD7ITw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXXcI0vr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4816E606A31C;
	Mon, 30 Nov 2026 15:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXXcI0vr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C89361F00897;
	Mon, 30 Nov 2026 15:04:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051089;
	bh=QdvBrV/Nh1G2JvH04NSTBXzDPyDntE92Ee+NAQPoPCM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eXXcI0vr3eX67p1yr7kYq0nxJSjnqC4a3clpfM4Sm8VsleQNe7hwZgvCGxRkaT2Y3
	 Xh42zFyXDijhd90gbpAEiaPqV85eA5zKcQZT90bV/EBvUB+LDX0g5tjNA/Ct3olKNe
	 W0c4mNV8jKL2djNyPf9Dz4L8JyqJcEdb1cgseOopoKhy6cMD2GqcKpBWTey9UmwMXV
	 hoIVIY0aGaVvM+lLvggXClO2ovXku5kpK3a7dV/x/7SHxxZaGdtiuFahS9ToFuKZ+P
	 jZzs6l2GDH+zqSQNLibsU27Cbrd1vElk43aJ7bqgGEhxUR9VIOxQXMDA6IQWifdiHe
	 qtZBPUy/7SWCQ==
Date: Mon, 30 Nov 2026 15:04:44 +0000
From: Lee Jones <lee@kernel.org>
To: Qiling Zhu <kmatzkaczor244@gmail.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>, Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org, vishnuocv@gmail.com, vsankar@lenovo.com,
	Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: Re: [PATCH v5 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
Message-ID: <20261130150444.GD90630@joneslee-mac.roam.internal>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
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
In-Reply-To: <20261130131252.80436-1-kmatzkaczor244@gmail.com>

On Mon, 30 Nov 2026, Qiling Zhu wrote:

> Hi all,
> 
> On supported ThinkPads, Fn+Space can select automatic keyboard
> backlight control.  This series exposes that mode through the private
> LED trigger "tpacpi-kbd-auto".  The first patch fixes an out-of-range
> brightness value that was reported to make UPower stop tracking hotkey
> changes on a ThinkPad X9-14 Gen 1.
> 
> This is v5 of the series.  Thank you, Rong and Mark, for reviewing v4.
> The changes are small: the code at the end of the series is the same as
> in v4 apart from one comment dropped in 5/6, and what moved is in the
> patch boundaries and the commit messages.  For reference, v4 is here:
> 
>   https://lore.kernel.org/r/20261125084644.137506-1-kmatzkaczor244@gmail.com/
> 
> Changes since v4:
> 
> - 2/6 now contains the two changes that 4/6 used to make to the notify
>   helpers, which let them work in EC levels, as Rong suggested while
>   reviewing 4/6.  The commit message describes how this differs from
>   the original inline code: a change between off and the auto mode is
>   reported through brightness_hw_changed when the cached value holds
>   the EC level, and a failed read of the level sends no notification.
> 
> - 4/6 is smaller accordingly and no longer touches the helpers; its
>   commit message is adjusted to match.
> 
> - 5/6 drops the comment that repeated the one above
>   TPACPI_KBD_LIGHT_AUTO_CAPABLE_BIT, as Rong suggested.
> 
> - 1/6, 3/6 and 6/6 are unchanged in code.
> 
> On the Reviewed-by tags: I have added the tags that Rong and Mark gave
> on v4 and on earlier versions to the patches they reviewed, and kept
> them where a patch changed a little afterwards.  My understanding is
> that small changes do not invalidate a tag.  If a tag does not fit the
> patch it is on now, please tell me and I will remove it.
> 
> As the end result is unchanged, I have not repeated the hardware tests
> from v4: they cover s2idle and S4 on a ThinkPad X1 Carbon Gen 14, from
> manual levels and from auto mode.  S3-capable models and other models
> are still untested, and testing there would be very welcome.  Each
> commit of this version builds without warnings.
> 
> The checkpatch.pl --strict warnings I see are for three commit IDs that
> are missing from my shallow clone.
> 
> This series was developed with LLM assistance; I reviewed every design
> decision against the framework sources and validated the behavior on
> real hardware myself.

How did you create this cover-letter?

Where is the diff-stat?

-- 
Lee Jones
