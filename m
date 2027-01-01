Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798791842;
	b=sscSm3KLu2w7QVTI9W338lqqFYVewWAHKjuf/p60RN+DDk7oyXkM1fcr1uSDUILzwBfA
	 qfcwC2qxeVK944tPIOGaWubmTT5aUcQH0PP2QqOhSjuWoqm989pJjW1gQ7FG20cdUWMqi
	 mmpDUE6rUa3q+tBi4wzgLUPHaN5PgwtuecRhBO6gzuRoZ+xosakXBXDvQWfyMYKsxE2px
	 QvGWfQy7Q9TJTAQLNSwnvL/1CY8jM33I0C/vIwkxPnsAjE61w8ac6f6V8Ma7yc0EqqoFR
	 V7AdEGmF4KWbbMvqPp9mTFlGKKLI6tZMDtfYJmyeVGtAcCulQCkC2+wy+UtSPKT19kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798791842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0NNfNIHNcZ6LRjmkl9vm7E1mZLB51LlCjcfjGKh9fGg=;
	b=u377PFw1m0KTL/lEXF2cGtwhcHx2B/aNtPvT2KUk9PI4blRf+lGdomlIa8x8yA+iNIo8
	 Qlx4CiXG0dr2YGyMv9O1KRxO7IrhuZezRPcl8AarTcHoy/mIAX0/K8S8FAyj8bt0LyQAY
	 xnaV1yEy3Wgw0NRzc4FUCm4baPamdGqvIh8eZmg2nD6y8CSnJuuEedwuzbnpEeKCcms5n
	 ZZjQu+hT8+mNHLH6dshNBjDY15XM9+hOMH9LvsDVmT1ZQ+7zdAeMpvOKVUk0j3fAOQvf2
	 VGxsOMAnngzFKybTCcTL48AIhG2ZCuMoR2x00gWCs6suWb3tRvVRyLSiI1zdIXGkL6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/n3MX+U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA50606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 08:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/n3MX+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1BC1F000CA;
	Fri,  1 Jan 2027 08:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798791842;
	bh=0NNfNIHNcZ6LRjmkl9vm7E1mZLB51LlCjcfjGKh9fGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j/n3MX+UGc5jBOHVTCgL9LllxgS9LyPRnJlCQPU2dusiHdK3AGbIupHggpS7GON+e
	 i5rERQQ8AI41AGvgVMlpeiPXIM/bchxf/1GmgBnal9uN+8m2p/RY66I2LuKmlYtmNX
	 TUBNI7MWLrEga3gu8dyY6xBrRYPXyGmV6XADqHmr1zWQmP/lm0SEGCT5X+XTlLpdBZ
	 q7p5JwxjMcdKCGAoGqr2s4AXhGUxUpa4OmMJpnrbjQY+kdVY/RWBphhfbwuv52qXRe
	 nVWgKDQHbjoXnr1FRO/ZZnurbSBxjsj6JCNe9KG9JALEYEwdcbcSt91mDErPpaaWuJ
	 zOtIFyOywcOKw==
Message-ID: <sashiko-outbox-294574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] power: supply: chagall-battery: fix LED and polling
 errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20270101074556.176-1-liu1298662399@gmail.com>
References: <20270101074556.176-1-liu1298662399@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 08:24:01 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("power: supply: chagall-battery: use blocking LED cal..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074556.176-=
1-liu1298662399@gmail.com
