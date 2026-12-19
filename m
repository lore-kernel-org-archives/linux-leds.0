Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716082;
	b=vtgiMHtyqpnEqS1+Q2E0geTqQRgvE0i50qr1gkTboVCVkMxml6by26YPVULA+KaDDliF
	 NMpAcoIiMeTjC8+UeCQvrxzKGKJgp+d9ZfUvHXgrhO5Ui0iZvTurNOgQ0Ov5g/6sUsI6j
	 lc1HI1DxuHLMOwNumJ9yi0k/ks9r5HkuMhPi6kPAHOJ2vbMxyfSmBEL+neTaQajMO2yBh
	 29NGRF06PQG/s7L31i/33mObaXgyfiJPgMd+eoeVaQH64SHC7roXXdA0r2a64YNfoYm4O
	 IFf9TkW1bpsQNh3bAdwJueoSbk9uyDPDipyqqPgyLtVqkKwhsgKIFfIgKaTomrSg1bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716082;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RNY0WKsG1uhpmB5K0C4jPkQWkFFd+M3kCugKxbAFwOs=;
	b=hcMt+5bNgE+DuPStzOdbU7r6dnzDGRfiK9vpRPhCoz4luXbrLA/wpQ65zbd/QoFkjEPA
	 vpQzmLNOKQf47gu86msws2QwN0phhOASBUE9ihuUdODF+ZNnf96uu4rqH8+42IhiVSp9Y
	 ispR9ilsI7M4mBms1dQtFNbG5T/ye3HkpCH8XD+cJwKpiW52adt+laiidmB3TlzuJFlIT
	 s43ShSXH2CW4qm9aeC/ojCLeqgWfk36SUwlrl2hnXe7Tvr1ARsWmiOfsNu/I5/tpiP3p1
	 x1t+eMhkZwtEh2P6xpKTmy1/Rh5YheTdr17XymU+0eDNW7Xy62iZCP7RJqblfHvmhjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLMzXZ2R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51406606A32F;
	Sat, 19 Dec 2026 21:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLMzXZ2R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F16C1F000D9;
	Sat, 19 Dec 2026 21:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716081;
	bh=RNY0WKsG1uhpmB5K0C4jPkQWkFFd+M3kCugKxbAFwOs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eLMzXZ2RjmpI0HYioIK/iuCDZQjrb5CBLUiAwfGXAuP8xlUUkyPjZAAbQRCNgT3zT
	 TL+9jO+r1gsKRYxeQFW1NdM20NWtZlwihbLI+BFfNEcUbzAood6eVUiZAWa6V+RmH6
	 DF5Pj3753q5Tls0LTsa7txMLsJVAQcJv29BMhVhW0czSf16nmPuB0hmIjpFtnznawf
	 9/L2M6TEZRZERtCtsVORlqSsD6xpEY942VsfB27ZsAuN+bJDOSWgidA+yeXmw+iGMz
	 A73d+3v3ajmrqpHK/wolDW+nRUNrSG8X5mSOz1pnZwELLjz8aVsnxCA6gcg0rGXg5C
	 BsJs5cDFbR6Cg==
Date: Sat, 19 Dec 2026 13:34:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: joseph@telaak.dev, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, lee@kernel.org, linux-leds@vger.kernel.org
Subject: Re: [PATCH net-next v3] net: dsa: b53: add LED support for BCM53125
Message-ID: <20261219133440.4314c23b@kernel.org>
In-Reply-To: <179750285207.3147.2644482060991538304@kernel.org>
References: <20261214-b53-leds-v3-1-df831e90b502@telaak.dev>
	<179750285207.3147.2644482060991538304@kernel.org>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 10:20:52 +0000 netdev-bot+sashiko@kernel.org wrote:
> - [Medium] The commit message says the port's other LEDs "keep their
>   functions if the order allows, else take others that fit".

not sure if this is a code or commit message problem but I don't want
to rush a new config into 7.5 without Florian's ack, so let's revisit
this in the next cycle
-- 
pw-bot: defer
