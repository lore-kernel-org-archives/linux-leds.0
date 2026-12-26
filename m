Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287487;
	b=RTqMylvj5xg1Mv052dnQebZR98oucJlaPmxEiBZHeTv75woLjUtWhe3+H53ucSuVp6gh
	 qGFezunlhLUT8N6JkzAr2+Sd50xcHNWPa43CSxBAqa5RYw02hHy+FywF51EaflDAnY5F6
	 gjwEFv00xx+DvqLVJIxaU+zo9oF1PE9TifT+R/mz36HfFP9K9T8IhUJhKp8ahTw78q15O
	 2dy3E9xFP/t0PgIig4FJfOq8qRo9TAvXSOy6dZm91NeLqY84tKl4LQk/3zbfRx7JShkCx
	 02RuBdgMBbdHxIQVZtWxk1rMcdvHTVJoiMw4bArzOd7z3hPCBd/feCEZE5WEQJK2p7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287487;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s5Haqc1QXB96k1dSW2emkvDLfRUfZbtMf8JBZigmq58=;
	b=c0EghRAIXQmanQohgIuILzYhS7U/65xcf0wri1LEB5suV2zYpRhZ6jsAQFRfwtcceXTD
	 LHsKm8NZS12s23q/vlY9VSoVoNJ1jCBDu3ZZ7opWj9wa/kzxY4SINu9jhz0VsEQ3vCe5K
	 ik3mYWE6RiPpYvuu3tDxts8YZ8F/D/b7KCpUd9rF0Kk51mSvYQNbAddEb1rsyl0LPNG3V
	 lWC1TwOqiseJj5L7ECjdQkvbuqla9wPm7g/NUKfmXrji5TmUcjzAGKC2t2Trv7rWKRpUz
	 4YRWcLi84IoL/hT9L+jGQF/BU49U/BswCpG/WaL8cMnMRlKzzDqxM26FUdQs/lgY09g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUa0eUb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03797606A31A;
	Sat, 26 Dec 2026 12:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUa0eUb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7351F000D9;
	Sat, 26 Dec 2026 12:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798287486;
	bh=s5Haqc1QXB96k1dSW2emkvDLfRUfZbtMf8JBZigmq58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fUa0eUb3eH1X2UNyWAivhlBpG6zV5QDD1yiJa0XGyBEd6p10ZtrZ/a9MCfO/L9M0x
	 s51EvKt0ISk6KXh59jD4TFbnG82yDUiq+e4A0XqvdKU7wT/2Ao6TY9e0u4fdJ8O9an
	 t8gbW4sQpjOx2Ti543qUjc/xESq1Yv9dI/T93Av9t6E0Md7dhJa/Pl8vF+hbcsOA5/
	 PE9vJvLdMZht4DEQtkw6B1mNr7SOQSm7x50OzzeSSufXBoxlEKtCayM16vPDMy4OPv
	 jwKeGbEfT4iWlokezQL3rGgogF5qnJBDcQ0J4ANWZYwPwNivLYC1yULJDZqQ9Ta2lN
	 qZSVBiNe9WKcg==
Message-ID: <sashiko-outbox-288925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/4] mfd: regulator: Add Samsung S2MPB02 companion
 PMIC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-leds@vger.kernel.org, mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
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
Date: Sat, 26 Dec 2026 12:18:05 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("mfd: sec: Skip IRQ handling during sleep without an..."): 3
  potential issues (3 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-regulator-=
s2mpb02-v5-0-85b0775f4213@gmail.com
