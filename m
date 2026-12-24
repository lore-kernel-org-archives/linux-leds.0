Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108114;
	b=kG7lFIyvAi4XE55iViepY8IgHgfsR6NsuCVuVx3qbzBwmNiUowvgsmHEPPVareo4Iidy
	 D+6nr+4/mboNz1QFBau7UaZdxK+7ZE5itNjYImB1wuYqvhVJ/VklQKAVn4ApYRPfokX5O
	 60zXhyusyoXlaiwkxzf9DUu5AZ28ab+FCR7VwMWhpR4OO/fIENFdS3ZJ9lpVdB4q8RYxt
	 1olTidhLX/GT4OSOsykVdgPjVSjF8Am2F2PrKoG7xYxF3Hx8mQJunNpAok4gsCf9e4h0O
	 vLBzhqSHO640m+I/Nf/NfS8H9ni60Kmr93TtQgoUKP3osws9N4tCW0lb82E1mwsC/HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108114;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IFPPiMiuZPhLq2f8lV4P9Sj7sLVFrFSjt+o2WkvhtHw=;
	b=MY9vK5sC7MGYeHBDvJk7vVw53tFn/X8kj00YQOrVmcZZmTcVYeUdVjlQJP/LIFJeS067
	 MoFgWm6H4GGU5PR5zgQGZYY4zz3l9Z6gVVKS60ErRgpaIfWmaD0DHOEdkJpeWqZWsf/eM
	 uyfjsb4wRzu47DTzmmQCE1QhFBc/NYHI+VIoKIEUzgxjxiK++wBun0pEGJ6zDc/3Gi9Zi
	 pqvOEZJMgT2aG2kQZmiMvNk55yBd+FsMpBrzTR8UgQkOdSL56mYcjplX0M2Fz/Yaw7h+w
	 xuo3KfYpKmbFLXO+6jZSaMeTkIhi9X3e4u9KvO7PAZEn3ydt3CTruGnVNZdl2Fmh/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdYDwQS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5E2606A31F;
	Thu, 24 Dec 2026 10:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdYDwQS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3751F000DB;
	Thu, 24 Dec 2026 10:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108114;
	bh=IFPPiMiuZPhLq2f8lV4P9Sj7sLVFrFSjt+o2WkvhtHw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KdYDwQS3492vf+H23yxZRPr69K3cfYrnhAw6sdAZ8Owcg9sDnOHjEyvIwYq+ztnUv
	 mLlkOCfuDXaO1n1HNxmWs+Ku/KjhuDktK/D0xMGC3guT3QZQclxzfzOd+Rd6HQWBjl
	 MNKIGATrg1SNU3/r8Cdeh17W1dIWS0nNh8/EA6HlkGksD/k/WmRb9ESTbB/GX7PqN8
	 iAuROMTD4bWTFtX3co7E2hCSe9GwZmR8J7EbeG7NCdO6Itbfy537bkJ7Gt2DPnSon/
	 0PEhH6VnwJ9vXDDZ9V0ClOfU2R9/DF4cR1jp1awZ9p8SyCdSZuK9BUSMDWnZ53ule3
	 GqqLrQUQQYRVA==
Date: Thu, 24 Dec 2026 11:28:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Jacek Anaszewski <jacek.anaszewski@gmail.com>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-leds@vger.kernel.org, Lee Jones <lee@kernel.org>
Subject: Re: [PATCH] dt-bindings: leds: Allow the mac80211 assoc, radio and
 tpt triggers
Message-ID: <20261224-wakeful-outgoing-octopus-ae29ca@quoll>
References: <20261222190352.3196531-1-julius@bairaktaris.de>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222190352.3196531-1-julius@bairaktaris.de>


On Tue, 22 Dec 2026 20:03:52 +0100, Julius Bairaktaris wrote:
> mac80211 registers an assoc, a radio and a tpt trigger for each PHY next
> to rx and tx, but the binding accepts only the last two. dtbs_check
> rejects phy0tpt and phy1tpt on the ALFA Network AP120C-AC, phy0tpt on
> the Check Point L-50 and phy0assoc on the BeagleBone Blue.
> 
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> dtbs_check on these three boards reports the triggers four times without
> this patch and not at all with it.
> 
> I used Claude (Anthropic) to help write these patches.
> 
>  Documentation/devicetree/bindings/leds/common.yaml | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




