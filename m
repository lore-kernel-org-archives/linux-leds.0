Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348521;
	b=RXxiIG1OXoNNIbZqT9Kkb9x87QisjWixv5F0FZX6wYvTZCO3374fSTfyTqXItWdKtOl+
	 OGIM5oudIID9UFmCwZT8OFQdoPpxB4vOKoet6g4uJgHFT+MVBJyXj29qiAU+1KNYaabJR
	 dWoKB3fO7TIX2tMrIOnwN5OJAEk/WlQ6kBNZRD6x9IHHGxPdqV4lTzavhprFx4nj3sKRY
	 Nl5KUkgGp/O3PsXXQGfFQ6sAt9hf1PnafVj+W49dWo1qoTIunWMxS1kkQo1QOuuZl2EBV
	 DQtlolB7UC5KO6PwouLBb5jWS4fb5b1hA2Xrtx0xx0Ef/ClRhBYtBWaazJdBGjI4iXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348521;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=gtXcfjnNnPSwhtWFZRjH+HmY74RdUCYBzt2celdX8Fc=;
	b=r2GOg+lIQD34UbB7wWOGNLIFPAbUoFbpppHlmVynSH3a7JsZVd9IUf9CO48OxkSMSiah
	 M/vamSn6EcKJ02hxvBea9TyNBKBGbkeifrm55Wz3j1HeiM0AbURkY1XDPijeRZmluTeOQ
	 zC1sFUrrRR5EPVNzWMI1P4RCOT+LUIYMRXWCfr8qfAGD4y3HYRh7wwr0hzlukdjviGLiD
	 N6LUCnnXmxx8ud68GeMmze7eakvtHvNJHYlPQinmekq+Ykv+M+HYWxWCVD37NJzoYto0u
	 +3WIhWQS8dhQUle1NlCj2vQEckLbDP2/cVVJOsi4dHx8efvUjEEnPZB4a5nkoeGfNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GpftNg2/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DB8606A31D
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 15:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpftNg2/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 473541F01564;
	Tue, 15 Dec 2026 15:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348521;
	bh=gtXcfjnNnPSwhtWFZRjH+HmY74RdUCYBzt2celdX8Fc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GpftNg2/OhmLnBRRUE29LTYD/7dMLegZ9E4pP/O7+cRBKIAsEJZsUZ5Mw4YHljtKq
	 JaPxsPiDIk4UpZ2V/NUUbVCTbKk1u2TVtdM0o05vUklW0xZhrVOczdpVhgLy1CNZUT
	 McUbje4Mmygz4YjEKeggNv5qYydG8taAk2ngn8Ih9Na6RA0xuzw+LNEVDAmATjRWsu
	 EYrM/xJr9ihRXWJgnAjQt5to1OlclVkqeX3ADykSBTuxBJSbZjqI4OpeW1sJ4nW4rv
	 bDhFhQkE7gO2oCifTAf3B44DmDuccati5rhVBXITNc/1MDnjQN6b6APdvfwvkd+u+z
	 bEXOqOlB7DEkA==
From: Lee Jones <lee@kernel.org>
To: linux-leds@vger.kernel.org, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Vadim Pasternak <vadimp@nvidia.com>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>
In-Reply-To: <20261215132458.3460928-1-andriy.shevchenko@linux.intel.com>
References: <20261215132458.3460928-1-andriy.shevchenko@linux.intel.com>
Subject: Re: (subset) [PATCH v2 1/1] leds: mlxcpld: Unify the close of the
 comment block
Message-Id: <179734851855.87276.9682701893849190085.b4-ty@b4>
Date: Tue, 15 Dec 2026 15:28:38 +0000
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

On Tue, 15 Dec 2026 14:24:36 +0100, Andy Shevchenko wrote:
> Unify the close of the comment block by indenting it as it's done
> in more than 5500 other cases in the kernel.

Applied, thanks!

[1/1] leds: mlxcpld: Unify the close of the comment block
      https://git.kernel.org/lee/leds/c/dfd3244d6d2c

--
Lee Jones [李琼斯]

