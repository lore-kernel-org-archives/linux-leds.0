Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798316538;
	b=badZlCgl99XkLHkEwmtGBAO9mfrsKl0m0t9oL/8sx2DxMc0FPQc3wNDuApimh6+ugl5z
	 s+IK4D7c8TKNkTvZe6DDCmcLXJ+jRInQwJRWhmF/Tu8oauDDFT1OVlgFs82NOkQx506ia
	 888nlKIK7LSjawnTeTojv6XxRi3hobN8dvMGgHAkZdefaNgYOJND35PCf71UbWnBs0LOI
	 23LAExYXSpPhMCwI96qm30TIQ4Q47DaM3xCjANfQA7ZjbmnmsTTO0uhyk7/jyNAW2MhqW
	 jdZ6YeT3J+naR7z1KD6NsFxDJdbQ5TkHRVcoT9tBYq/01duGVZGLwBMfXWjE24sjOAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316538;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=HJnzQpYgMri5nLPRTmU3sChjDU7MvPPLo063qj0GpNc=;
	b=u26tHnGZfcsk/8VlIT98adGIzcl6bOPSMS7R2qDnvH5Hs9UmZm/96jFDDpeaSeOZjo1V
	 /7pnaGZLtwTWL4MY9cKkqtdAJKAGz2UGU9MfQJPfL8Y/eHjGWwo8fqhsSAAg1CZlLs40O
	 QiQ0711ZObSmbNRrMCNsMozyWGM9HH+nWJi2axefjCHSAf+yVSwDycWLAMUPzYYON6pwU
	 60wp023KfF+SfKShJ92SWfEoZvNG9pl49WyIZQ1xvPBL7Po9mwPD2kRfVlDHjhjNnrHh7
	 ycU1ZulFb5tvlr1NN/YYYKmmVx2Qees3dSnDEWzuIEv8ACAvHixm8ozAjfF77J18rQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=jvovpwMq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E08606A31A
	for <linux-leds@vger.kernel.org>; Sat, 26 Dec 2026 20:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=jvovpwMq
ARC-Seal: i=1; a=rsa-sha256; t=1798316515; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=V/93sWpcmtCDIUJMaUdn+292fe0Ld17FV8N5sUWrSIqF+7wzBe0UzXfzb/XAdVzSXXXn3aZ/8xnJPrvyZ5K85hZYM6oeoadS6XDM5cl0QOXjEnx6eKtRFnBWbtbFdFHWP+lMTVY5Xed70zpCjFj08TqNx+3Yjv09A7BfbR16Kgs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798316515; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=HJnzQpYgMri5nLPRTmU3sChjDU7MvPPLo063qj0GpNc=; 
	b=X8idreDGbf8gAYAtWfbiI/4Ge6oS08XPaqFyfL62pZn8g3hhFToejQQgTHVn1ZGF4Y4ZeuCNalIEqrmY/QAQdjyyqb6OaIJzx8lYIKVkTUjiZ06LF6JleM/BpJliLP7QyIOIAdLVW8hwxbaui4vu7Vr/YoMWWqan+s9mUTL/NyA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=jvovpwMq+XaN7svb1Flj3asYEWf0W49/t0eqS21M6ap8iCd2A5oql8RdA3SH09kjHeqk//4tUonbaglEXeDdlYhCFUtfXq3jzD4/7yHP3HEUhhiTlcD4dpfSi2/6VwZVRGGT9oaS1pWzlVHHzGisZ98IukV3fBmw/W8qZD0VjlSt+bJL2of8KDpAQ2+3B1LoeQ5K1M62754ysTAg6rbQKBscqQMueZ2KZuzNJXGXJGxe6EO0DpS5Xman2XmVUzu4FBuxY8YIl63ZJ36B5FBl26x1hlq1oylFjjLeOJkc3b8Qg3SCiStFaLGCUcz1foyQdVqAvRunhb209KHCAR8Xdw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=HJnzQpYgMri5nLPRTmU3sChjDU7MvPPLo063qj0GpNc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798316512332809.5586721687523;
	Sat, 26 Dec 2026 12:21:52 -0800 (PST)
Message-ID: <c6a9f193ce8ff9615adeb1e7fc664660ab276396.camel@rong.moe>
Subject: Re: leds: class: Request for 7.4.y backport of LED registration
 ordering fix
From: Rong Zhang <i@rong.moe>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>, Lee Jones
 <lee@kernel.org>,  Pavel Machek <pavel@kernel.org>, Armin Wolf
 <W_Armin@gmx.de>
Cc: linux-leds@vger.kernel.org, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Dmitry Rokosov <ddrokosov@salutedevices.com>, Alexey Romanov
 <avromanov@salutedevices.com>
In-Reply-To: <CAO7O_xgA4SyNFniMfHVbJtgFrVowFhYQfjgRPdm1w7DBcoOZYg@mail.gmail.com>
References: 
	<CAO7O_xgA4SyNFniMfHVbJtgFrVowFhYQfjgRPdm1w7DBcoOZYg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Sun, 27 Dec 2026 04:16:47 +0800
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Maurizio,

On Sat, 2026-12-26 at 21:10 +0100, Maurizio Casciano wrote:
> Hi Armin, Lee and Pavel,
>=20
> The initialization order in 9557aa813897 ("leds: class: Split
> led_classdev_register_ext()") in for-leds-next also addresses a boot
> Oops I saw on a Lenovo Yoga Book YB1-X91L running a local Linux 7.4
> kernel.
>=20
> The Yoga Book worker can find the Crystal Cove pen indicator by name
> while its provider is registering. Turning it off requires deferred
> work, but the LED workqueue is still NULL at that point.
>=20
>   Workqueue: events yogabook_work [lenovo_yogabook]
>   RIP: __queue_work+0x1c/0x6b0
>    queue_work_on+0x96/0xb0
>    led_set_brightness_nopm+0x4c/0x70
>    led_set_brightness+0x7c/0xe0
>    yogabook_work+0x148/0x1b0 [lenovo_yogabook]
>=20
> In QEMU, I looked up a test LED by name during the initial brightness
> read. All 100 registrations exposed the LED before its work was ready.
> The test skipped queueing work in that case.
>=20
> I adapted the initialization order to 7.4 without adding the new APIs.
> All 500 registrations in the extended test had initialized work and
> exercised asynchronous brightness updates and unregister. The Yoga Book
> also booted cleanly with this backport. I have not tested the full
> for-leds-next tree on the tablet.
>=20
> Could you please consider a targeted backport of the initialization
> ordering fix to Linux 7.4.y once 9557aa813897 reaches mainline?
> The backport can avoid introducing the new LED interfaces. I'd be
> happy to send the tested adaptation and QEMU reproducer.

Usually you should send the report (or backport patch(es), if you have
one(s)) to stable@vger.kernel.org

See https://docs.kernel.org/process/stable-kernel-rules.html

Thanks,
Rong

>=20
> Original patch:
> https://patch.msgid.link/20261128135954.186682-9-W_Armin@gmx.de
>=20
> With Best Regards,
> Maurizio Casciano
