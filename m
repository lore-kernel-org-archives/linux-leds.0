Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498629;
	b=Z5+vFi3r42r2lbLW3GMhrb8yeaHka2iS8v4E/ngxTKN+DCokydJZXGRKQBg6AS4HJGM+
	 XAQppfj2KLtMLPQ4N8Ym+xIH0/qC8LKNnUZQ00WCxeNh1tpEs6DCy0MnVh4WToE/dNTCe
	 do8PqcmzAheYajFsSeHdCw135ZIac1qY/ni4d5WGwhEYwBepd+oINTxwenfludDSCWudo
	 PxW/mPkAa160wyISFC21CWn1N/DDgt8LrsrschOPWuxjvbqzKxBtIuLESrkmgg7UutmbZ
	 Rkjzbyn2CDa/u5NyTHoraKilgcGccLOlhVm8OStF8pmVm97S20a1Y6UFs/MulwwaGHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w4MyzsGUeOZT684dbcaP+iLz6nJW26WLvTpA4s9lIAo=;
	b=ILKsEk30kNBFt0XhzGU0or+EumJYDz6okUQPQAhv146F97TDv4FOGI9zC6eetQAiSFwY
	 Z0nb0ibh/ehGkRkZ/CsF8olgTVAM5xsuJUqx1wZadd+vbCj2Ki+3tNRt+Ne+9mdjcEmxd
	 eH02crC9OwGZ7q/NjxBrW7OUJuum4ROUOXh/0DnGIkdMTQb5SX23As8dggESdGSCiAERY
	 YVmpWjY94fvcGy6/yKs0EtnxWBKYjvZ4I0tE0dqb2YsLaU+JenJKAM7SfSjUgTfhJ/2bo
	 msBTWxZjIGgfNvdHXbBxOv0FFy3BzVv+B/r0jeyxir9UaU9Lji2yoUjOGx7ZnbO7gyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr7uEDPk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744AD606A685
	for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 22:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr7uEDPk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA651F000DA;
	Mon, 28 Dec 2026 22:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798498629;
	bh=w4MyzsGUeOZT684dbcaP+iLz6nJW26WLvTpA4s9lIAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nr7uEDPkhYpM7MWx8F9eGlaf9tQ3N2Pb7aXWd0NBIVGJzzuvoX/MxIRb5x3zpbDDf
	 w01zWVzTesW005gjOEHlqsfCjy88eq4FIpDc7/jT8zy2+xE/YWn1o7LvQWvVMg9nXS
	 6Xnmv88l7uIjYP9rr8mIXopmOmm0KEpOsJaGTBXghOfML7zsdAEB4nfnPE/LviZj8C
	 ZNvbOcnOLTxQO7QBUNzetNL4lcOdMZuuqMe07O/jJN5ykX9LBVTuAqT5SNpzsKRGWB
	 tkjAzRN6oInxZ2oxoyPFmaccaC6KuR0Y575ZE34EAwWtVe3NWE7mTYHM8KW9X765Gg
	 Lf5db07dmSuHQ==
Message-ID: <sashiko-outbox-290969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next v8 0/4] net: pse-pd: add poll path and LED
 trigger support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Szelinsky" <github@szelinsky.de>
Cc: linux-leds@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261227225624.445682-1-github@szelinsky.de>
References: <20261227225624.445682-1-github@szelinsky.de>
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
Date: Mon, 28 Dec 2026 22:57:08 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("net: pse-pd: add devm_pse_poll_helper()"): 4 potential
  issues (2 Medium, 2 Low)
- Patch 4 ("net: pse-pd: add an LED trigger for PIs"): 6 potential
  issues (2 Medium, 4 Low)

Detailed reviews have been sent as separate replies to patches 1 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227225624.4456=
82-1-github@szelinsky.de
