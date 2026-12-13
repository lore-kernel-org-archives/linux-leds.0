Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175373;
	b=nAhLU1PQ8ObJ01ptxcJivA/Knd9eTTIwcz/iNwZsvNohUrKI+/YcyzA3jr8mVRtEOIzQ
	 3L45SsxQBXuJ/1QJfHs9jBQyFSFDPDRJLBvrXcsYZGcQP4r2MWTQf8pNI9iizua38u7JG
	 oIIy8FLw3YojP4HL8EAgnzcsII5N9LB7gFqIIp+eX8uZXBitNVsLXFvY+EcOgyddyaWWL
	 QUuCLivgvGiuMshlZgJYWG3eXjC8vMRFjHdaeYXbjyoT9VUdH4oPhcFEnLgzAkqCO/SXi
	 gfwm2lUov+jHxK51gjGDMbtbv1EHfcDaiz68r+dk8ly2fKBxHcX2TMfPw34d5musI3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gb/+m9FNqomouRkQIz3Mdq5968zJD6OFiqVWi/vZM4o=;
	b=oID4Z1uRsljTxD8loCaLYW5ghuHWriwNZ28+q8kKK/gIH55j33dcQ7EKa75O+Wl/+CF4
	 q/GBtJ10cfP0kUpnmfPmfwe4qqdnoV06bK9s34PO+uSqIpAz3Np/3g/yRhz+XFa53LjsA
	 ydcLqhgAvk4r68yLXnik3E4mjdmetdFSKNHxHWvfsbiIvVDHMIDwqsMn7vMLr+eOdt1pt
	 fR2c45loB2+nUaTnwSbWZh8pSOUjtm2tDpp8B7s36MSSTLFA4kkwoX+w/DH0tG5QYx5+l
	 ONiHzqY+gGONSi2b51I8rjBbik9jsf5njqnunC5pgxGg5TcpSdedOpPl46kR4yU9l+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLmDVy6M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06511606A327
	for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 15:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06511606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HLmDVy6M
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2749398a12.0
        for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 07:22:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175371; cv=none;
        d=google.com; s=arc-20260327;
        b=b1HvUWbVOtultY1iFUpNnIANA6t3A49d1JiNSfIw7SYyVRsxhKV4Tbw1tu44x5aoi1
         mthWUt6dluVlhdI/GKZlJvs/3qXHv7KlGvKyDC5nnaCU2Pk4/ecvnCRg1covCN2orrV3
         5ZCICpBxeOiLFfuhTMiiYKxgLt7+YaS+unoYCrDn3GmIjYtl+PU1u8MaHWL+3N7DFCqw
         jy6JEateWvxa4xkUGYJ6d/aWAUhHiRlncHfWdVxCJtKWhN4pfvOxTNZk3Ovey2hAC/nx
         C0V7yx/hgeY5zTcd77rqqVg0cx+mBffvMTQ2uMHMvkQw30t6zFbmu91Uo5phzWXnzYEu
         oSkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gb/+m9FNqomouRkQIz3Mdq5968zJD6OFiqVWi/vZM4o=;
        fh=fcsUipP5LOXDjO0yVvEjUjHhfC8GD7AM0ePf+QJZHBI=;
        b=Cc8Wfy3xyQXwRqNmaS1OroPJCgaCSH1n9RIJ6KAOjf1LLS8EHNzcu3Gbn839hSHNte
         /z2EPrROHoDSUUflOwKcwYVL6YdaI8leuW4TOyJvac4IFtLMblD4f93vK0RSKKzfrxcZ
         C87TtBpjrt8/W2SouLV6jyg81deVrIDdclJFZVeIuiVOINk8h2q7C30gIjCX8kkoO4V+
         y/t1CmPzwMIK9mH9u1YXWKlIxMRkmkjFMT8j4HcH8RaU2IuLzCPHB+NPj5y9pea32tPh
         dCNbxwHvZxxIAQNArOw2OAo8Apvy7xyqMp/VkaDGkP9IsMttdSIh3Xc3hfR/vaDcvQeb
         QBBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175371; x=1797780171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gb/+m9FNqomouRkQIz3Mdq5968zJD6OFiqVWi/vZM4o=;
        b=HLmDVy6Ms81sGcKtQLo2giSMKBYpmzlgbhkCuQn/wyrgJLrb04aAcsfGjbjpAGab/b
         kuXmlSQjl7oHY6b0k1YcMtqiFYK2uX5rrm4rFZPb+hDJ77dpPOgc6U1g9a5sm69KmJ+7
         Vh8gDU5JmruRpRirImOno9eN5G+WOQAVMZ4bvUUf6eXTLUgl6LM/Lt+/ZntGbrohgt2U
         6WShvKwGmrqPMG+wqttWMu7ESCcbHS4GJSDIgqxUJnChVdbxkBUIydzN8ZJkpIMKHg0f
         le4HvtqC9hZSthDMzyM2gKls9UAhcSelPPHTVPeiHZa4UrI6XbptbAGg2n/G7bVn7OYZ
         HvXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175371; x=1797780171;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gb/+m9FNqomouRkQIz3Mdq5968zJD6OFiqVWi/vZM4o=;
        b=jti/9CoedYd+dyfBbPj1DvQVU/CY48OrxqfnYzmJDzQVpBOZcngzKB01hCkUv0yGBu
         TBQcPwoGexhMjEBFlyQWdaIocKZ7Lfq8oZ4HKaIxvK4h3qblO1gxlUzekEkFG3cfXHPA
         SwfLNhaNRNgR0hPgk0RLUngG4BubYID8eakn8O6HbBiF4SC15xeVGTAJc64yrmhsjp1v
         EnObdce3/ZWMyxeE0p01YOTl/JOCkPFgVyny0Yb3mMTGuoBwZigG0qulQxkhq4B5st47
         GdvEOKJaW4RsfNGXYK3rdPF2M+Vk6gLmYo6c7TbXojTsvChVDfe6vvqVE8AM2F3kYplT
         py7w==
X-Forwarded-Encrypted: i=1; AL+hErHqJrYPDNdcF8WsNzbzVRmxmEFQRkW5l2uMbDZPdZg8Y4JzFwJUCJZL18Zg6ZsccmSKPFrNuPjJkSe1@vger.kernel.org
X-Gm-Message-State: AB4q+uHVo/D6jt9Ijjkz2E0gD24pmRrueSSh39b24JUH1LOjpCjFv+Mj
	dZtUjjL3NBKQ/gSnJJuljsIAy1s1+oME3cznDQIA3u9kCNkAnt2naFmEqexerhPMHlvDXSUaEXF
	vsoZpcPCYvoKe9e4Qbfvenh0cpYIVgy0=
X-Gm-Gg: AZFdTZeENwhDiSyKbFmJ62lMoPI2BvXs6hrSiaPNJmc2MYagpy5issOQg0JM/9qZMSF
	f/qBtHISsaQzkTHFUTnLxU0qxx/2P/k7H78sM9WyMxoPwe/lD5ageZJrrZX+vqHitW0b7ygdv/B
	mBlCmLFuto0YK/zafUQotFwUX65SG2FELM8GvgXbT5pq98hC6wpNMaKnaUBtPIQlLo1ddcSmjBZ
	qi1PrAokfmZMhyGcfIDj8VWl5BjBfW1p8QWXwTBcCW3+BE9pugFNkv/kocpJzRF4VbxbLkr8o2T
	0BD3A6FDL1wXfjmkNsGJGMm4a42wpPt2wrD4RGle3+z7KdJq0h/02J3IuWtn3sBFCU3Zo6/PgkN
	66ZS6iJY5DLzefHrIYduQxYZ0VQfdbCmwTm4LD4AVvciDRwwboo2Pp6BjFhGBlbWJrkA+BLo4Mz
	LLkaw9g+nIhlwRadUdo29nZDsF8R6jCvaZ2Atk2CpOcLDWaO0EjJtr2ntpDYci3JO9a2PGj3MOA
	q4=
X-Received: by 2002:a17:907:d8d:b0:c52:4f39:534d with SMTP id
 a640c23a62f3a-c55f3971af5mr198001566b.21.1797175371117; Sun, 13 Dec 2026
 07:22:51 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-fix-lp5860-dotonoff-register-offset-calculation-v2-1-341a53c20e6a@gmail.com>
 <20261210101646.GC12361@kernel.org>
In-Reply-To: <20261210101646.GC12361@kernel.org>
From: Peter LaDow <pladow@gmail.com>
Date: Sun, 13 Dec 2026 07:22:39 -0800
X-Gm-Features: Aa3M54o-WGL0RRiC4rcsNBNIXKP8RRN_lgR9JfzLKMu7UfCubrelPGrmTZwMdVc
Message-ID: <CAN8Q1EcPAPcQWTuau7a=J2kuR0dwGAGiywHnaN3iTgJ4=Dentg@mail.gmail.com>
Subject: Re: [PATCH v2] leds: rgb: lp5860: Fix DOTONOFF register offsets
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Steffen Trumtrar <s.trumtrar@pengutronix.de>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I'm happy to clean things up.  Just quick question on making things cleaner=
.

Perhaps move DIV_ROUND_UP into it's own macro?  Something like:

#define LP5860_REGS_PER_LINE DIV_ROUND_UP( LP5860_MAX_LED_CONSTANT,
LP5860_MAX_DOT_ONOFF_GROUP_NUM)

Then the code becomes:

+     unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
+     unsigned int channel =3D dot % LP5860_MAX_LED_CONSTANT;
+     unsigned int offset =3D line * LP5860_REGS_PER_LINE +
+                           channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
+     unsigned int mask =3D BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NUM);

Or perhaps push all this calculation into a local function to
calculate the offset and mask?  But I don't think that makes it any
easier to read.

I tried to stay in the lanes already defined with the existing macros.
Alternatively, I could rework the macros and get something like:

#define LP5860_BITS_PER_LINE 24

        unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
        unsigned int bit  =3D line * LP5860_BITS_PER_LINE +
                            dot % LP5860_BITS_PER_LINE;
        unsigned int offset =3D bit / BITS_PER_BYTE;
        unsigned int mask =3D BIT(bit % BITS_PER_BYTE);

Is this the cleaner?

To love for the sake of being loved is human, but to love for the sake
of loving is angelic. -- Alphonse de Lamartine.


On Thu, Dec 10, 2026 at 2:16=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> On Wed, 02 Dec 2026, Peter LaDow via B4 Relay wrote:
>
> > From: Peter LaDow <pladow@gmail.com>
> >
> > In the TI LP5860, the 18 current sinks for each scan line are spread
> > across three 8-bit registers (Dot_onoff0..2 for L0, Dot_onoff3..5 for
> > L1, and so on, with bits [7:2] reserved in the third register of each
> > line). The current driver assumes the dot enable bits are tightly
> > packed across consecutive registers without padding, resulting in
> > incorrect register offsets and bitmasks for lines after L0.
> >
> > Calculate the target scan line first to determine the base register
> > offset for that line, then compute the sub-register offset and bitmask
> > for the current sink.
> >
> > Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D222303
> > Fixes: f0a66563aa2d ("leds: Add support for TI LP5860 LED driver chip")
> > Signed-off-by: Peter LaDow <pladow@gmail.com>
> > ---
> > Changes in v2:
> > - Remove the long ASCII register table and inline comments
> > - Wrap the register offset calculation to stay under 100 columns
> > - Include <linux/math.h> for DIV_ROUND_UP
> > - Add Closes: tag for Bugzilla #222303
> > - Link to v1: https://lore.kernel.org/r/20261120-fix-lp5860-dotonoff-re=
gister-offset-calculation-v1-1-ec1e78842380@gmail.com
> > ---
> >  drivers/leds/rgb/leds-lp5860-core.c | 10 ++++++++--
> >  1 file changed, 8 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/leds/rgb/leds-lp5860-core.c b/drivers/leds/rgb/led=
s-lp5860-core.c
> > index e21d5f2302be..6310fb21894c 100644
> > --- a/drivers/leds/rgb/leds-lp5860-core.c
> > +++ b/drivers/leds/rgb/leds-lp5860-core.c
> > @@ -8,6 +8,7 @@
> >  #include <linux/led-class-multicolor.h>
> >  #include <linux/module.h>
> >  #include <linux/mutex.h>
> > +#include <linux/math.h>
>
> Nit: Alphabetical.
>
> >  #include <linux/of_platform.h>
> >  #include <linux/property.h>
> >  #include <linux/regmap.h>
> > @@ -21,8 +22,13 @@ static struct lp5860_led *mcled_cdev_to_led(struct l=
ed_classdev_mc *mc_cdev)
> >
> >  static int lp5860_set_dot_onoff(struct lp5860_led *led, unsigned int d=
ot, bool enable)
> >  {
> > -     unsigned int offset =3D dot / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> > -     unsigned int mask =3D BIT(dot % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
> > +     unsigned int line =3D dot / LP5860_MAX_LED_CONSTANT;
> > +     unsigned int channel =3D dot % LP5860_MAX_LED_CONSTANT;
> > +     unsigned int reg_per_line =3D DIV_ROUND_UP(LP5860_MAX_LED_CONSTAN=
T,
> > +                                              LP5860_MAX_DOT_ONOFF_GRO=
UP_NUM);
> > +     unsigned int offset =3D line * reg_per_line +
> > +                           channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
> > +     unsigned int mask =3D BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NU=
M);
> >
> >       if (dot > LP5860_MAX_LED)
> >               return -EINVAL;
>
> Rest looks fine, if a little messy / hard to read.
>
> --
> Lee Jones



--=20
To love for the sake of being loved is human, but to love for the sake
of loving is angelic. -- Alphonse de Lamartine.
