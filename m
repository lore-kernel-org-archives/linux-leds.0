Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869826;
	b=DHdbWhRZEMqwz7BhUIjMnLVF/ai2Q8/lghKGweV9dNaYsLV8z+LSZyxa/Kykv8pzqUQf
	 ypxNNn0mv2BGhLoE6Pqn/LDiz8CAKsR5/it91GRvRZud9mqU0kbaVbtgLg2DnieQR6A6S
	 sL8nlxBWJYMceaqUqaczbmRZE8pe5S0mQGufDu+wRv89ZGwiKp7Jc0iKq31nxjMm0fJnu
	 7njo1u4bz2KFfHLax/xIvPr66+ClHtwjtB5KHufDnEq9FeRbJwTJJyQI03ulv60iBw1DP
	 CbHrnZV8oGx3EVQTnhAUV0ZqjKgLrEHOMHXxHxi+9Wddlvialz6SQ4bgIyvt5CDQuew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869826;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=OYe8tZ5wFfDj5l+pvb2mBYmoD8kq9E+vHpmx16o+3k8=;
	b=CO6ICiLh8BkoujoBP8jcEUUhOs+/GZKIUKRE7yMQJjAkr7qFsFwloqp0ZZOWkGTg/NvC
	 c+EtElnb/a7bFhz/+gADwGyuTr3RWe7WlFcgiTPaOsOkb7GOf0VDg7UekD2DN+MiIBFOC
	 5RRHu0EXCbOSjeAhdYum57NZFwLaDLn2tZLcxdBeXnc1C3NaNXQf7Y6U1G4BqjaCQuG4u
	 XVQI5URuAZqUFnF/oYV03yOYXEgU8QKhf0d9ZHAvhCiWjwJ5+fua5aj8LUe6Oyt54DiQX
	 eKlVkdTatRgHea+J7bMtqD6H051jSl2RX/zcmtTopTtvZZZTWkWkf0ZmmazOjrfaXvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYMTnjoY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2994606A69B;
	Thu, 10 Dec 2026 02:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYMTnjoY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07B61F0092B;
	Thu, 10 Dec 2026 02:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869825;
	bh=OYe8tZ5wFfDj5l+pvb2mBYmoD8kq9E+vHpmx16o+3k8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BYMTnjoYsj4up/aa/2Yxy8Kwa36UFz33gMjo6tItqaNaq8coWYG9CwaDj9nMugVEA
	 SuW9TjaXiQp6k6sMcdpeL9hpk/2+JJ9u3Xns4s8kKBbWDZnvKe8awRSd6/yAAU5DNe
	 pGEGHRBxu2Q2JNFIQ4FOfugbJ6OOdFLSDj2mawh+xnmEkYO78MUP5HQQWgV1bILKwS
	 /hjLeN+m8mupPsc2yQNLVYBOQebeC9OvL+r/UIhlwwWUnggAcIKSJKD1GboCx0Sj0W
	 eY9peSOdA6OoggjxqR74xLldcp6kmcqOzqYMitJRGDAV3X25KKjD/uplNY9ZA7fv8L
	 FrY5a/p/mBxKQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BAE380AA5D;
	Thu, 10 Dec 2026 02:30:25 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v10 0/2] net: phy: dap8211r: add LED control
 support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686982415.2773679.4519638066241304779.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 02:30:24 +0000
References: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
In-Reply-To: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
To: Artem Shimko <a.shimko.dev@gmail.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maxime.chevallier@bootlin.com, pavel@ucw.cz, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org,
 netdev@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat,  5 Dec 2026 12:19:29 +0300 you wrote:
> Hello,
> 
> This series adds support for LEDs on the DAP8211R
> Gigabit Ethernet PHY.
> 
> The first patch fixes mistakes in function comments about locking mdio.
> The second patch introduces a small helper to write extended
> registers, since the LED registers are accessed indirectly via
> EXT_ADD/EXT_DATA and implements the four LED callbacks
> required by the PHY library.
> 
> [...]

Here is the summary with links:
  - [net-next,v10,1/2] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
    https://git.kernel.org/netdev/net-next/c/84cac9e99f40
  - [net-next,v10,2/2] net: phy: dap8211r: add PHY LED control support
    https://git.kernel.org/netdev/net-next/c/770a908bb160

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


