Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053617;
	b=0jxW2iPPfmxLarppo0/y0a2sGtIzm54E1UpfoUx7B6SkfTx1hhy3ryOBbRptnDjcawuL
	 MKjK/RH7ZQ2xNeYA7pOpLsPT/nZEqoFLXQy/BVW+JRUoPHOjsSFZHAVypFojXOPomksYf
	 dy4IkCnZHwTh0HBU4ZTlF8k+mMaMjPkFcYyw2N8N0ETgESWvXGNgTxSzcAhwlEl5k3dIs
	 ZgGLebUqG4RfMbOXqlVaJ2cQp/jxkbkeIEpKglDNPmLiInwczK1oCYapkGukqTKM8/7AF
	 lA6imhGSGMtXUzsRa6K9u3dT9KBgogNCaPVzlPZRmdNnhXQGT+GEKc+QH9ZRZ2Kez1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xxwxPDK74uvBFbYPu+MwOp1dzj7heG/8bVYJhzliQQo=;
	b=Vb6ZkizIz6j5CmBAsHRfWynzF+du6DjgLuEyGxdWlddekLHCjh0+pgW42h9CEQjUYfgS
	 Kqa+gw+wf3qwjIT+ebGGhAj5NGZzZZMZA1VJP7u/TbgoLKeFjkxZBaGfk3TejktiD/JGv
	 DgvZrxp8SIhN3cZ3i9r7HHK881q4XOwTuri2ZOS/JF34Z/5bkYzL3NDJHRbfW5UxhZlRs
	 dL73jBxkIYLdKKU33j9R3U6xf0wl3YF2P7/SY6rXlcNvsdXDqu+rbcw5KUdKLvABVg5Nh
	 KYz32jn3YPlL5ntBetTctI5PgEfGSs2H7ZBan8ccoV7jB/7sFc3FLKyM17QiKEvGKsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5y2y1MZ;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262CA606A327
	for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 15:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 262CA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5y2y1MZ
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so1700822a91.1
        for <linux-leds@vger.kernel.org>; Mon, 30 Nov 2026 07:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053616; x=1796658416; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xxwxPDK74uvBFbYPu+MwOp1dzj7heG/8bVYJhzliQQo=;
        b=S5y2y1MZC+98ccNPgYo51o4GK2NSEOrN/tOFTe3ZTo97fgfaA10m4hqTec6OzlgMeW
         hCEI9R7wqXQ6qmDuyXlTms8PHC6ExCmvwbngljaUwsD7TtUQfXYxTcKkG952eNR7671K
         zwSi8oYIiRPinNRXoXUj3+7GduWgoI5fBHI54NnmpH4XFJgJgSH75Ah0002VDAsrHROk
         NXPVKNLnDOg678VP6QVHFNBn32YrQ6aYsGb820Tn5NP9thZZNDQTPyz+kj8J9tT/D69x
         s3uC9727pLAWvezLsFgiNvgnNHTKkQQOJKych2ibCA0joaMsfdPTGwYWJTWigSbPTKXQ
         D5vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053616; x=1796658416;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xxwxPDK74uvBFbYPu+MwOp1dzj7heG/8bVYJhzliQQo=;
        b=lJZBOsT20dV1O8WYhnH2q9CspPh4/IFLvsHSEcP6LeSxtLDQz9ytEv0fbV4lc9QYtz
         KdaGUqm0gkec0fPQyfF0Wu6z8i9LEancSbvutOaf1rAJTHeJddjB/j8uBkoKKuD+qJt6
         lOrUcXJw9M8tDgvfTpkH+krfK3ZaArbP0cHeWkiCi/GXywZ9OWgYeY84xCLcs0HyDZro
         32pQ2Hslvx6prVnQH1taClFWlqKyNlUZJn2xfeZ2DJ/2Wyy0pUVi7DIMgWI44/m+F9AV
         ko+mkPOegRzdowc8aOLdWmelS0QhO4xB5JnMBDlBSMznQ4SjK5Rzyt6RiL4Y2PDweTer
         MBWQ==
X-Forwarded-Encrypted: i=1; AL+hErHdjODuzvoCYQo531AbDQb2tOpWIFWMGub+laK2f/LgxhlcBlLBgEep4/XDo4RORcRRFmDh5ckZUhU/@vger.kernel.org
X-Gm-Message-State: APuU4Z+SHvRepfOFPcEyJSa7NEkvmV+ZWtRrshzod8GcID2oRW15Kzpu
	4YJh5uVLP9BncGGrpgUTC4hAGHBU76RVKkRa2HK22SN73tR/ZSzK2pAE
X-Gm-Gg: AZFdTZdpPZt2i67p+SS2RhoyHOPmMlA5rTGQ9ZopQQN2SiQEUqgCICpe0zw2Gar394A
	vu/hg7RBsdmtV5q0551KpsH44sIBm1q/BH4ooPUjpDBP880SqGH1/VBtaD68j06Z8e5+BSH3Ryd
	inl7gTgg8R/2hpJ7wberRIF7rugv5NH7wA7oxN0BVBGnMHhoAx8scWZkVncGBBvYAc/3CQXqZ9A
	69t3juO6GSYLDEfNQrQkUzK/qEpaVQp0ehyWhfaydfuNZe6x1j/kuXDDZGlVBmqnbIKzBhtoMKA
	DILn5P+AyObP76Xhpzd5Izx6nPDQV/0pfI0ciVtO/MAWljZ6KPuR8S45oqa8JBZzouMpm8PSExv
	6+MXD7SLBByH554BBoPY7Qx7YahueGKLXcQGCDTFc7TJVxtUyZxtQLt0oKRct8Sosa8EaOy014t
	ZvOOiHU2+GFtiFVzPTAMx5J01651AikawkVdqWl6RQFspuhf9gEuCLzyOENhq2S21IHqg1MYIF+
	L/L0qpkdYF6td+rjBECUgGSKn6gVOsCxDLTOMtk0eisBrkCyMvG1kTmL5zYvrRj3Xh/hU/bZOr1
	qMF/wyUdWRwi7FMACeHhVAfeaRNs3d5lgaO6FokvyGi3skjOp02dCD8=
X-Received: by 2002:a17:90b:2c86:b0:3ac:9c37:9430 with SMTP id 98e67ed59e1d1-3b41c9b2bbfmr34661368a91.21.1796053616186;
        Mon, 30 Nov 2026 07:46:56 -0800 (PST)
Received: from ThinkPad ([240e:46e:8500:fc13:f9c0:2bbd:1dc2:e1f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm53892309a91.2.2026.11.30.07.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:46:55 -0800 (PST)
Date: Mon, 30 Nov 2026 23:46:27 +0800
From: Qiling Zhu <kmatzkaczor244@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ibm-acpi-devel@lists.sourceforge.net, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, linux-leds@vger.kernel.org, vishnuocv@gmail.com, 
	vsankar@lenovo.com, Andrea Rabbaglietti <rabbagliettiandrea@gmail.com>
Subject: Re: [PATCH v5 0/6] platform/x86: thinkpad_acpi: Add a keyboard
 backlight auto-mode trigger
Message-ID: <aw2XQemQqNQBPjFw@ThinkPad>
References: <20261130131252.80436-1-kmatzkaczor244@gmail.com>
 <20261130150444.GD90630@joneslee-mac.roam.internal>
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
In-Reply-To: <20261130150444.GD90630@joneslee-mac.roam.internal>

Hi Lee,

On Mon, Nov 30, 2026 at 03:04:44PM +0000, Lee Jones wrote: 
> How did you create this cover-letter?
> 
> Where is the diff-stat?

Sorry about that, and thank you for pointing it out.  I wrote the cover
letter by hand and sent it together with the patches from git
format-patch, instead of starting from the cover letter that
git format-patch --cover-letter generates, so the shortlog and the
diffstat were left out.

For the record:

Qiling Zhu (6):
  platform/x86: thinkpad_acpi: Report auto keyboard backlight mode as
    off
  platform/x86: thinkpad_acpi: Extract kbdlight notify helpers
  platform/x86: thinkpad_acpi: Don't poke keyboard backlight's LED core
    brightness
  platform/x86: thinkpad_acpi: Restore keyboard backlight level
    ourselves
  platform/x86: thinkpad_acpi: Detect auto-mode capability via MLCG
  platform/x86: thinkpad_acpi: Add a keyboard backlight auto-mode
    trigger

 drivers/platform/x86/lenovo/Kconfig         |   1 +
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 183 +++++++++++++++-----
 2 files changed, 142 insertions(+), 42 deletions(-)

I will start from the generated cover letter from now on.  If you would
prefer a resend or anything else, I am glad to do that.  I am still
learning the upstream conventions, so thank you again for the
correction.

Regards,
Qiling Zhu
