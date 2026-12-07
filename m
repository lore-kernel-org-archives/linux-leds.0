Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662974;
	b=OAef8Sp70XKYdg5xDxSlmlqGRIg+hIB7uc2e65JAfYFMgo95khX/RFzj1Xncpgz93KaT
	 +eU8UyMNqRT0Xt+orctQehMD8YDNeQb2fBIdrcnqpDRRMAByrWyNg/OLnk1WY9doFKlYr
	 +Zh63bPFqEJm+FYgeF8cxekwXE7Ll7Us47dnZeSDi+A9hNb4JfkalBXH7iwFj8b1SCWzI
	 D/mblPWBiYadMJC+MgTVin3fF5tT9qBP10gJN9SOd1z6/hJfe2/DQn4c/6xj6fogjLMt6
	 C3ZWeTeF8ZlCI4Mvm/NbP7YgNpShgDYvl8cYK2LBmTEfDXbi6Pa3ryvd7Zc7t1Qd/Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662974;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=5MN1fRZagg3+J89ntCcLugH/aCN/YyJHWOCt/W0L9xw=;
	b=pxMPg2PFbMd5jByy5StdCCHjg2g4hixX9aj3Z9RFDAMJSOK02pXyehZN6pb1thtOWnLq
	 naIW5GF8Kyc3fmj3EA+/vteXRZ5edmR2eR9ZoPxfTdBWVclsHmc/iQf9ly+oke804K6/R
	 9myndVJMDSrBL4+x808pOVxZu5w/mqz7WT//6voaUik09570sIlgWTl5+Fam/8x3S1/Fx
	 DbJVdA4Ex4SmNyMGOK9j1DH9U77yA1Nuo6dSt22DLUiUIDskcOJpOkopOwiVcG7NB8L1a
	 md6WnuNQQMNoEkKjAePmdS+wd9r8zAOQYlZ2em01Z+BvFqnfrybhUUCPmuqfSiys3iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=V0tuYZi8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.13
Received: from sender6-op-o13.zoho.com (sender6-op-o13.zoho.com [165.173.180.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13E9606A31D
	for <linux-leds@vger.kernel.org>; Mon,  7 Dec 2026 17:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=V0tuYZi8
ARC-Seal: i=1; a=rsa-sha256; t=1796662960; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=RJcFewj0VFqnTzPFyT26WrEfhVTov9hZxrGumLFePsnvPmv/IjTTRLPwMav6OlNplGXlQknAjsl/Y+l/UyxRZnsnDrNfYudzATs0l7uUSP8ZftrgI65pA762s8hMvNiOPhGipzzp3g0Pf0myhE42SFH8ZOibdq5vzstZH4W/im0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796662960; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5MN1fRZagg3+J89ntCcLugH/aCN/YyJHWOCt/W0L9xw=; 
	b=NsxC2oJZA+O7b4VA2Y6wvVWsMd2yVGahLKXpb/j/SA6fOefZ4BwNoiikfPG7TdFIXFUc1/6k82nm3yBdTJHbcyUO3mM0ZV7cj1F44lV1BBrm6ce46A5ZfZILer/11tYCQaPHR2TZIg5unLW4HMwXkKL9lGIrpFycGa48fXS/uHo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=V0tuYZi8oPDdwRPvBXsvgaaf7JqQFNIDcK5YROIeSIn06SfNww2jaROa2FJhpMY93sfirAStq+spHbaozJGRWfiZSoFHuuhzfMCPRFn7AapkybYyxsRkIaQR9W2gNpRkZMT6jasvlE54+xGlBBAeVGqczSH7nuyjADJwAYNMirO+NEmVM2eFJQwlSBxQzyxTSSamL/UdHEXfA6+R8bmKlx8Wrx8XTezwwLaax2YP9bas0tbnUsT3sbbN0Q+/Dm4iXMkL5md9YCi23ufa0fEguJ4djicHwLsrYjbC5fXc/gkqn7wdFDTC0R3xHsOFXsP2RWisUlfQwT+zCR3l0tEOrw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=5MN1fRZagg3+J89ntCcLugH/aCN/YyJHWOCt/W0L9xw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179666295766973.68019564401322;
	Mon, 7 Dec 2026 09:02:37 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Subject: [PATCH 0/3] leds: multicolor: Refine sysfs attributes
Date: Tue, 08 Dec 2026 01:01:15 +0800
Message-Id: <20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQqDMBCE4avIPnchwRa0Vyl9qHESV9pYslEE8
 e6N9fGDmX8jRRIo3auNEhZRmWKBvVTkhlcMYOmLqTYW9c0a/rg3eu6ShCFHqHJA5sYDV29NW1Z
 Urt8EL+s/+3ie1rkb4fLRon3/AX/US5B4AAAA
X-Change-ID: 301e3510-mcled-brightness-get-8fee4f10901e
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Dan Murphy <dmurphy@ti.com>, 
 Jacek Anaszewski <jacek.anaszewski@gmail.com>
Cc: Adrian Ambrozewicz <aambrozewicz@nvidia.com>, 
 linux-leds@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

As said in [1], this my planned series to refine led-class-multicolor's
sysfs attributes. In particular, this aligns the behavior between
"brightness" and "multi_intensity".

Adrian, if you are interested in this series, could you please integrate
it into yours? I send it as is and haven't resolved conflicts, but they
should be trivial. I think it should be simpler to drop your PATCH 2 in
favor of my PATCH 3, but I am also OK with the other way.

Link: https://msgid.link/9657f122c07b9a933632d2447112b9c5707a79ff.camel@rong.moe [1]
Signed-off-by: Rong Zhang <i@rong.moe>
---
Rong Zhang (3):
      leds: multicolor: Adopt sysfs_emit_at() everywhere
      leds: multicolor: Adopt guard() for mutex
      leds: multicolor: Align behavior between "brightness" and "multi_intensity"

 drivers/leds/led-class-multicolor.c | 57 +++++++++++++++++++------------------
 1 file changed, 29 insertions(+), 28 deletions(-)
---
base-commit: 13781efe819fdb9a5f5b786f7711214566dde6f0
change-id: 301e3510-mcled-brightness-get-8fee4f10901e

Thanks,
Rong

