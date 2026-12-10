Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919854;
	b=StwwDIa2yAI5jGY0N6qwfIeR0+bBanxuDu5ZBYAUVqaocmRxaeQJ8d0K8yxmLg9Oz5jH
	 WbSO0gzi/MlXfV9arZQz++p7zsoyI7lxqAffcNqLnV4vXf3QLLvAXRtZU4hjg+HsDzLTz
	 nGlWC61xuLuXP0yCM/+Cg1WbbSlN7lOIiFWu9KIXPN4uVw6ymWD9elqnJ871cbHOAVJ51
	 VJ6IWqERtPYRDVX47OutQbrYalI7ecZx4baKLCu+hDUr1WP83iL0x+OCVjFHFevf2HcF2
	 aYwXyRwxW0cp4rNsEWWmPt5Psyx2EhGSIs2yegyPL8/pE6LyRhcRcsviRuY3ZpRYkOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919854;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=d0p2S1ISumnQeDo/dEVwoRORS8+jFPNr9A3I1nYeVz0=;
	b=4XVvkZ4GGOrHaQsKE1EEh3O615Q0wpbQONhGmCP0/UnBT0dMj1af0r7vq/RaoMkXOFWj
	 9t77/x0JtFBUGKYH23Oj9szTqi0klu3vlmLRt7DoeyhsNRG587Qh2dLHi63+6BWPn+AH+
	 PB4Mj8svLnz4+jicQwBe+/83d1yPiG4g4rAJddU9cFYOHGaTh7qMZBynq+H3hspMGPuLj
	 zvk8q4LL2iuQCHPG6efv2Wv2mu9flub5UZw/rKYkmCeFn/7QVbfnzb/Ab39uWmBu+1KQT
	 P05f+aXCFwXizvgmSCIqON6yojyI0UQOLfpS2GjAwABonWOVku8OCgZJPBINcCZzWJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=gy9h5PXK;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832FC606A681
	for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 16:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 832FC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=gy9h5PXK
DKIM2-Signature:  i=1; m=1; t=1796919851;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWxlZHNAdmdlci5rZXJuZWwub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:WVZ8rryOee10cSErbsz5T6syoaiI
   FfR776bxzFv1R6/7s0cQ4kqAcawHOhM0zXyo2XnvvasBfcrhAnmV73/3/V5m5/wECLJemT84puH
   X/9MG5kQnJPR7HrMsPEuIYqiVHqqaKkzcs/s79gc1LEEvz1FLNkiqxRjgPHJD/Qjj6jNljKFdjf
   gOFQcZ5blCSOskf3x0k3HdY4LmpM0/A9w2XWvDONdXyoJIdvaqNs3S/zm19BIwlgWKnX/oGPQtB
   Oja4AkhnVmElWG+E0LRRBcltTvrak0aN8rLUHga0oo9ih7tJtx1kPBxwRWKedu7KFvnMSE4xaUs
   wQ4jBtSkqQCEDw==;
Message-Instance:  m=1;
 h=sha256:
   dQA+DvS3VEvhCh1+7zw4bNqs4MkHsMSfufDK/2HCbrs=:
   2hl87dZG65Ml/ZELCwucFUXQfvbqtcgKF+k0VPNzBDo=,
  sha512:
   iZNydWkLSpNlc7J2egmuDqRdCKYT/OMdsdjgFy3r+3u842N56fyE/K5dNyE4uwdgkc/4nYevDlaby1dGO2gLUg==:
   dpFPIQVgcri4Sb68FqGwyHCoJHn2wl2snvjkqZRUTe1x/cVeQSK6wgshtsSEU2GMM3ZqkHcnG5eLBgsGfaifkw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796919845; x=1797524645; i=markus.elfring@web.de;
	bh=d0p2S1ISumnQeDo/dEVwoRORS8+jFPNr9A3I1nYeVz0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=gy9h5PXKm0v2McSHGX6kvxsS7W8rOhBuh4MwNcB6rZI4c2JektzPP1gCtB/cJ5TC
	 7pVLN5gb2hmKOhr/MeCrLw4caQBSjKIrnoblzw3/w+d162RrmBcBgzFAQMqdVAgbh
	 FaCsjGgQCOKa/cgimoRf0XQttoCc6Ww4Z5drkrjHx0JCA+VPgfi8D0NX7VfG5A69U
	 ZSEughn8HExDgh9q28ukEo5Q9Mgwh0YuxC6gFepI/DLzsChuQC58seYbI4btyr5oc
	 0LPsSqJRc9qWgQMHRqn1675UmsJ2/a+vC8A7tLF26MR2AKwEAW83NNFZBKZt8SONh
	 1WI3aZMTitoYzZ2pZw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1M7Nii-1xWBhI3rQK-007ig5; Thu, 10
 Dec 2026 17:24:05 +0100
Message-ID: <29b38e97-87bb-42f9-963a-eb4c75ff5c0f@web.de>
Date: Thu, 10 Dec 2026 17:23:57 +0100
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Griffin Kroah-Hartman
 <griffin@kroah.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>
References: <20261210090335.2656-3-lianfeng.ouyang@starfivetech.com>
Subject: Re: [PATCH v2 2/2] leds: Add StarFive JHB100 heartbeat LED driver
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261210090335.2656-3-lianfeng.ouyang@starfivetech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:020xwd0lUVAXhe/SoMLia2JEfDh75NQP3m8FJcuucGaDPirGrje
 EKDJTThFJTg9bn3SsH1YMwZHs87NOIqjfoLW1jwu4xFc2oXSIQUuu0n3WDm2O07GALM8m/L
 JSJ8sbectbSMfREGaGQ6dSxbdk33dofrvLMbfzCtqmrF0aurJpsMrx46FDRWXVRBZWdN7F1
 VO+BKBeGj4+9Ur4W7BpDA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ee1/ytCsHFM=;5ZFSQDJ4Jb2re9YJpCVdYbFPjQw
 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
 4PA2yHV7jdFev0nXGWKiMfyHbxjgu6gFs

=E2=80=A6
> +++ b/drivers/leds/leds-starfive-jhb100.c
> @@ -0,0 +1,297 @@
=E2=80=A6
> +static void jhb100_led_control(struct jhb100_led *led,
> +			       const struct jhb100_led_cnt *cnt, bool enable)
> +{
=E2=80=A6
> +	spin_lock_irqsave(&led->lock, flags);
> +
> +	if (cnt)
> +		led->cnt =3D *cnt;
=E2=80=A6
> +	writel(ctrl, led->base + HEARTBEAT_SYSCFG0);
> +
> +	spin_unlock_irqrestore(&led->lock, flags);
> +}
=E2=80=A6

Under which circumstances would you become interested to apply a statement
like =E2=80=9Cguard(spinlock_irqsave)(&led->lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#=
L642-L645

Regards,
Markus
