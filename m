Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345312;
	b=NphFvnKIGKRoxJ9b3TZyzQTxAYaarE27DEtb7bZXls73Cl4O+GqwwLa5vTTldr79RSgv
	 WN+HA0FczOP3ZK1NvAKE4xzNX5uU48XyyuuJzhBiAXGUnbAax0EmQgYDjQYwTMXneOxoX
	 MDgl+sMWHpwjOkis74xWDOd5zpCsQj7RtOh7MxDU1oWp1jhOfrL52IYjRaM59Iap4ffPp
	 VSE2NQhSwa+RE6E3qHjvZIy3ISK0GTFgqIslO65GVCF6fohdbElibdHeV8Bem9EGudGfL
	 GJKf0OJQ1COFerc1CDJxnkhg7iOb4c9BQVOQxh3ejCDQuog67vSxwHYqtchonFizdlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dJ0da94/n/C4+OghDQPFk3XyV4BEp/3HdZI97c36+rg=;
	b=dHqhgzGwSC+veWsNKGQtIc9VSsmKkTXK8lhjyRRCNMvyYZc+aUpVnFjcYEjIKiCxbNT5
	 a7IZ//JnHfd/4i+ZVIrwHKqUhg2QTpsWVazGeoZD4clhlQR5I6pp4RX+Chem2IwF+o2Ru
	 C4azVW/ZUhDXB8A9aRwOFdmU2X7QN9BMy8+k+Bwg34zcbm18AoYkYmm0Tz7g3f0DuSkIw
	 QDgr/q9Lst+SIX+OH8ue+yLHhPeUhq2tERqYCU9QxVEQi3O42UWpPMxQ5/r8oVt968L68
	 Ugea3G54SUAo7kd42ZWRE9DCVrZ95+eJCbFQe3mHPOWN6MqnWNQnxIw9PHH7OeH+sqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hES3IgrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2B9606A322
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 00:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hES3IgrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 527421F0092C;
	Fri,  4 Dec 2026 00:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796345312;
	bh=dJ0da94/n/C4+OghDQPFk3XyV4BEp/3HdZI97c36+rg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hES3IgrGpgXKJreHQ3oCwbghFcSur4y5lLPe88YoX/hU9sDqzEficXjM1SFIlIvZW
	 FKrSQsEXybgPBZzGZL1NOnaZQxOp8ONNjOViSpqN05xPG0mQ97+R5vN9DcSP0kvNDu
	 jA8eGd9inNtNw4aSBt7wwI/jvSMQMn7m6xTBagIPJnnIit1LXwn4al+v/9HLbzzX6v
	 mThfu2flkMJD4k5s9Uk2OmsecMXH1wKTjYNaho2f/Z4lZRfXvX9zxek/Gk2lxExOx4
	 fVEcAUtsZvFQMnSOu+54VeJHf4b+SLWCw9jA+TML7/7+BUYpHTs3UDqUyDiV6hcfck
	 SfLUKJLfYNkLw==
Message-ID: <sashiko-outbox-248848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] leds: rgb: lp5860: Add I2C support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter LaDow" <pladow@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261203-add-i2c-support-for-lp5860-v4-0-dd84962336b1@gmail.com>
References: <20261203-add-i2c-support-for-lp5860-v4-0-dd84962336b1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 00:48:30 +0000
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("leds: rgb: lp5860: Consolidate common probe setup in..."): 1
  potential issue (1 Low)
- Patch 3 ("leds: rgb: lp5860: Add I2C interface support"): 2 potential
  issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-add-i2c-su=
pport-for-lp5860-v4-0-dd84962336b1@gmail.com
