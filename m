Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227915;
	b=JWKsd73wsf0wu847KTIBIqGfq0Ycx+DDcO3kZKKvJHEqC7lQfVhenNKbeL2iF1dsg4cc
	 n2qa/bOQe2ZnVWIR0AmBN6qbA5SPvvcrJx5MJSR/3OVsQPm5E0IAqqoMiS2tQJ0GK7j/S
	 LnVY543kC2oxolX3lCW3Op94AofY1o2ahhF4Tkh4374A1G8Qvy4cBhZhrljqACoU42Wjf
	 2AWOxA1sXBxiJa16eupL6nH5L5DxXNWTZ466nexmLIrYu+2Cihs2Q+1AMV97HDJNRV5FT
	 g9n53pUAzP4sLaMH2SrXN9Fg4mgL5BB6QHf5ZhgYB3aueOfbh074eWFwhP3m3buLidA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227915;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Pryh0MiqW5t0c3yU5C0GNC5D6DsLZpZvKoHdK5v+ChE=;
	b=lFWPIP/hw/BKyPY9h0HFZ/s2c0/CR6bjHm/3P6eU+ovBeuSzzcw/FgPiP5m1slH9Sl/F
	 7vK4MKmSaXbdjjbY96Nyh9lxUqCl0HpH+1pFz712dStpVnOYINsTpOR7YhF/oqJVmxe9i
	 04O6hLwVfhuX3xuxw9LqxZm15BusVEqoyyblvAFhtlJiRqzioOcyrDycqR8HpPacLZubu
	 OmIoT3yShxF5VZKO3SUVoMe7KmqQEB1esbR/kUBEG/5zve5OE4B1xJMEWzVuDUyudlibY
	 AWS9gtTq7bv9R3vJ0CtNhhGhmWvYVtyd0fuiLlh7EDfD26uiVkjRmxCStExF3+nNnEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxYQbXGw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A008F606A31A;
	Wed,  2 Dec 2026 16:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxYQbXGw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159DD1F00893;
	Wed,  2 Dec 2026 16:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227915;
	bh=Pryh0MiqW5t0c3yU5C0GNC5D6DsLZpZvKoHdK5v+ChE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RxYQbXGwW2Tx4QP1i0ZBT7mvimzOjJ8FUmf5pfESR3ezliLZ8h5FjIz3CXHYfsex2
	 hyHWlSoVJgywxEYRewPSRP0wk9hJN9Gh6yPPHKGCei4RDfnM1r9vjRSi4zU7cyfjLM
	 4pii1zZA9Pz3AUsLVsk/7li5fHxFPNPdLZuOHTBZVDKW2Ko8eRUEufCFataly5qbmj
	 GwkaPPeQ1XpTfdC+haPtEwtJzpNVuaBIHxUDXBLV++PS3M+pjCtRB1bex0Oxrz6qyK
	 DveZRVxNH//Z3haXoSeupBNBoCm2FHxqQuQ4ftnGv/glQAxBxXGkuleqEyKMcUk3EH
	 ep5KyPiiMWUKg==
Date: Wed, 2 Dec 2026 16:11:50 +0000
From: Lee Jones <lee@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v6 1/3] regulator: dt-bindings: maxim,max8907: Document
 LED support
Message-ID: <20261202161150.GH43081@kernel.org>
References: <20261115090520.102216-1-clamor95@gmail.com>
 <20261115090520.102216-2-clamor95@gmail.com>
 <0670d537-0f9a-43dd-9d48-90272f04f1e2@sirena.org.uk>
 <20261126122936.GH38590@joneslee-macbookpro.roam.internal>
 <c0bc9e91-fe8d-4c0c-a6c0-f7c8d4d086a9@sirena.org.uk>
 <CAPVz0n3tpcEteSfU+51_FeJaYYMwz522h968nWHSw2gz6+336g@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPVz0n3tpcEteSfU+51_FeJaYYMwz522h968nWHSw2gz6+336g@mail.gmail.com>

On Thu, 26 Nov 2026, Svyatoslav Ryhel wrote:

> чт, 26 лист. 2026 р. о 15:24 Mark Brown <broonie@kernel.org> пише:
> >
> > On Thu, Nov 26, 2026 at 12:29:36PM +0000, Lee Jones wrote:
> > > On Sun, 15 Nov 2026, Mark Brown wrote:
> > >
> > > > On Sun, Nov 15, 2026 at 11:05:18AM +0200, Svyatoslav Ryhel wrote:
> > > > > The Maxim MAX8907 PMIC supports a single LED; document it.
> > > >
> > > > Acked-by: Mark Brown <broonie@kernel.org>
> > >
> > > You should just apply this, I think.
> >
> > Well, it doesn't apply so...  :/
> 
> Obviously, Lee did not pick up
> https://lore.kernel.org/lkml/20261123150224.199601-1-clamor95@gmail.com/

No, it's still in my review queue.

Why are you sending patches based on other sets which haven't been merged yet?

Let's put this one on hold then.

-- 
Lee Jones
