Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833844;
	b=SofMKEarlr+i2HU1FDn2TQ+2Imxe+i7MG+o2Zt+raqZxgMm9sXsDGrWzjsLQGzHPRHug
	 ntHLvEawtEporT63MWXuOhzaWR4OLZwQg9+7NHHdS8prArU7yIbphRp9EJ4s8DL9zr6vR
	 +IJepFJt8XR3E/QC7vqaSQyUw0aYgFVySNKbuCAsoXaUhO8TMBHw1I13QQbQDXXV8bs7s
	 BMWJf1iufXJ5cC3GQw1pB7oWIpO9zeAyNveaehxJ9o763fiPLgVOzo/lFT0hOsmT9hj5O
	 c587qc6Tv3n/JkxYjY/ttrh4xrRKjfmAzBlC7nsMroOjOP/AJE1oIqH0BXMb5w4dXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833844;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=5KzTiY3tEYTdBfNsmfar+DXWIMZ+8huZhySvRmBZYT0=;
	b=lT82UFipTFBiMu6JdZyhgRB2qp7K7iEOQLSEWF0lcfn6RZwOv6+LKBzov9wB2mRNQTDz
	 NnNqK8uKC4c4UTWp7kbzBE+cYX5AYoUkSlDrR2j3xvKu70wLdeC62PglAJxPzNqMyWAqg
	 qwFSJDv3xTHnybYeuNKstklb9yguAA+U4teBoy46PNNxGQtPRj/wGamUwUccxoOsi68YI
	 7ZewbfQqgpUtrlJ8KYoDTm3LYsPCEJMx1pTmb3kYmRkgzMIelzRxxEK83wmUutz1MhoUw
	 u6+cH6lrr58cYNHEZpn4832pYlXsTqV7jgA8w/oBBAqE15AT9kqnqyc49dzRYG0b0Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Az++N73w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AEB606A687;
	Wed,  9 Dec 2026 16:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Az++N73w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1EE81F00A07;
	Wed,  9 Dec 2026 16:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833844;
	bh=5KzTiY3tEYTdBfNsmfar+DXWIMZ+8huZhySvRmBZYT0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Az++N73wagtebFqw1nUFPezjfP1duYBb0yEW9BCsNZn06AM+s8xfXdoRr3LUHhPzZ
	 J+TMuD4NerJ47KjLxUHwYhyAJGUn6kd1SDRBfglbDVN7aTU5XwDowgv7nKOC3uA18R
	 gSw4G/qEjyR4+9UezQ3ke8MX2Rc3DzSZTkbuFaXamutxu9/rgq6QUeJt8ZwLXzf/iD
	 +42glKkCCZWmxYKmiO26k5rdP2Q4N/zvRJnS5qO3CojU5Nbg+ntI19vqtT/zA/0yMt
	 bUF1XBx5hggx1/r0zJRGcDWseJEah0ZSokLhLtFRtAz0asWCJVig3Pn5ApiNpofgqf
	 Grw08GablLWqg==
From: Lee Jones <lee@kernel.org>
To: linux-leds@vger.kernel.org, Alexander Kurz <akurz@blala.de>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bjorn Helgaas <bhelgaas@google.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261127201626.26970-1-akurz@blala.de>
References: <20261127201626.26970-1-akurz@blala.de>
Subject: Re: [PATCH v4 0/2] Modernize and fix mc13xxx-led driver
Message-Id: <179683384103.92542.17045605828107286888.b4-ty@b4>
Date: Wed, 09 Dec 2026 16:30:41 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Fri, 27 Nov 2026 20:16:24 +0000, Alexander Kurz wrote:
> Main goal of this series is a fix enabling deferred probing of the
> mc13xxx-led driver. The previous implementation has been dependent
> on the MFD instance being present first and which has been changed
> by commit 78efa53e715e ("leds: Init leds class earlier"), breaking
> functionality. While working on it, replace the OF-specific API
> with the newerunified device property API.
> 
> [...]

Applied, thanks!

[1/2] leds: mc13783: Use unified device property API
      https://git.kernel.org/lee/leds/c/9b6518346850
[2/2] leds: leds-mc13783: Enable driver for deferred probe
      https://git.kernel.org/lee/leds/c/6a6eec447f0c

--
Lee Jones [李琼斯]

