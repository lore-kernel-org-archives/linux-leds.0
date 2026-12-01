Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135581;
	b=3C8Ov6cW4df+7w7TCjCLI4qFL9ky1eO34MuNUj4I8vcegqD0iytx3/RIEd69OT0ThRjc
	 xREV5Xg4mkT9AimT4wBhdKtzFTFWTv9X489Xow3eH0rTWH6BaUgkVfJHVazsx2fmM/6Zc
	 8qBGM9XgO/zbFHa8nzKbSvYXT6pExaY1h29cUl8FiW+memOrvrFx+XxdLr2A/Puvz3AhC
	 E6ts6bgWg9IBLd9zpAZq+++VoFwgW52MN2QPoMZVseGlNJVnbdbN9OvieUBu5+q6ZFeYn
	 uAW/lP74GNFEUiiKdJjPYTaswYyG5rigPIUNc9w5Ym9rRjpsWtXIjY7WvG68BYGry4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135581;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=9s3PL+48I1Sm+Ahhi5iW3qNE6AkBUyTPuqYNQEM7U+E=;
	b=oAJNXpPMQy0q0lTAIM2WFCk86xF0Ijr1ZFkgi+jeqKy8TpE9yy2LefiLfHcziN2HVbyN
	 2lsXP04o5TOlF7mNLJ9LQ0rispUopAAtd50QtWbp/5Wi9KB1yf3diTDreGTFpBBJGS5HF
	 VzkqsUleQoajRmz07YrTHy3SAPsjuru4fuEKYYXdLExfUN1d8EE6y1Z0PR6g8q3jcsfRF
	 zTkhZpfiP5VisHc29Z3XYxZD6kBsQ6qKCrfrkYwZLCx4RCCGSP72c0ScCpdLKy4iSpt89
	 Rd2Fl9ENsBkcXwfMknlvuvsRndOU1tdxnznUflveMuowLlWGLL3k0wGOqBFqxJVsmZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jM3q3lz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90389606A332;
	Tue,  1 Dec 2026 14:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jM3q3lz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5511F00897;
	Tue,  1 Dec 2026 14:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135581;
	bh=9s3PL+48I1Sm+Ahhi5iW3qNE6AkBUyTPuqYNQEM7U+E=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jM3q3lz+S1yGaCD4MtJluMR/2xLf1TWs8vdj+b7Mk6Anho4pDfe0rdD3ql4Z8jKle
	 F1LQR/72MpOZSls1bAIVr5S8N1oAC2L2lXmA0mDa04eiMwaOF+9YJ1C8kRC+qRsKMH
	 fgbI3bKJCnbisvIB/wOwNrl5KqGDMRTt6lTfDW93pZRCNdKiespr72cQLByKeVByAv
	 4UqL+sRskRY43GTGID/nIOR2tzQQoocjs+Bvu2X4sVi9w/tGLgR8HUNrNFhhpnvHHI
	 REb88qUwarhMJU/sNE6wjwMERXslC/MDY6wnKGrV/BJUKz+qWf7V3jv40y7n+8inC8
	 Ms6td+ieigOsQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, Gu Bin <gubin@cmss.chinamobile.com>
Cc: pavel@kernel.org, david@lechnology.com, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261123090055.2508-1-gubin@cmss.chinamobile.com>
References: <20261123090055.2508-1-gubin@cmss.chinamobile.com>
Subject: Re: (subset) [PATCH v3] tools/leds/uledmon: reject device names
 that are too long
Message-Id: <179613557790.56095.16931509234047274606.b4-ty@b4>
Date: Tue, 01 Dec 2026 14:32:57 +0000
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

On Mon, 23 Nov 2026 17:00:54 +0800, Gu Bin wrote:
> strncpy() does not NUL-terminate when the source is at least as long
> as the bound. uleds_dev.name is passed to the kernel with
> write(fd, &uleds_dev, sizeof(uleds_dev)), so a >= LED_MAX_NAME_SIZE
> byte argv[1] leaves name without a terminator and the write sends
> trailing bytes that are not part of a valid device name.
> 
> Silently truncating such a name would create a device the user did
> not ask for, so error out instead, like the other argument checks
> already do.
> 
> [...]

Applied, thanks!

[1/1] tools/leds/uledmon: reject device names that are too long
      https://git.kernel.org/lee/leds/c/5971a938a11a

--
Lee Jones [李琼斯]

