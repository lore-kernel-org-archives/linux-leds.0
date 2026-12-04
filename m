Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386924;
	b=rT7oHqyK376J2ulirLZiFqZ2BtcsZxAUUOJMMW38XLEUzJ0T4Vgzufqw0xnuCDORRATU
	 luw3vPfBftimbBONDe6Pz5jiYHO6Ml1fPQ48oG3rSSXYsmevkuYujkC4Ni1u54b241xkR
	 hOzx3DBFJfjShP80ef75XhbJ4e6yBX0SlTeEgn3hJG8eHwY7KKaxW9SMpqF37YiodMXW5
	 bBjoOP8ofwVzGDg6kGO96fy6rwBGmfTge3hLpUvcicUXSnLR0+zi3wq3hJb00MxNjhpb7
	 v+8e9kRtcbImqFsciPPpdJ5lggg3vDl31AvnjcbI5Swh5HcBfRxKG4LOqOvaBah1gmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key:
	 Autocrypt:OpenPGP;
	bh=WbqgW2dNVeGiidiWTMXg6h7mcrf0P2gWmwxJ4iFlmAM=;
	b=RlfxQU4WM1CFd+VMGp8SN+q9EukhVssZpRe9x+ql6aoYhRU6u6fUWd4/XCJ3K0Y9SYDW
	 QWBQwfFmRvYRoazfLAdVDXqSlCncPv3wIaDPg2Se6kmwwQHMXPsNp5pb/tL8e+Vtvpwab
	 fEwTmJ33J7OZEkH6N2hewD5sV1sXlv+fRcXG2qZkVmz0BbSYIA3XT5aAuc4AauhsLOC1Z
	 3QIokteB9xg8wGQt9SmgDfsVwTrcLvKqlasL7hZj0QgvmwdddkWHr7pZqc8sVrc01rFrG
	 ABxK24/7gpnK9YdCE70Q7hj+hJa/pNspVgj/nCcZ1nT0uOAMxQkHtUJVwR8mpqGZ2dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=K5lzYTR+;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41D5606A693
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 12:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C41D5606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=K5lzYTR+
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 72B6D240108
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 13:21:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796386917;
	bh=WbqgW2dNVeGiidiWTMXg6h7mcrf0P2gWmwxJ4iFlmAM=;
	h=From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:To:Cc:Autocrypt:OpenPGP:From;
	b=K5lzYTR+73YWMdjVQVKFbwoQvBKnpQwmv5QKGS50JWJjkq+lp3ox1NAnFG4i1wJbK
	 /9p3ynK9rhGOg4HkCJJCxLHX2GwuJ+x5JonrGVI/S0AA1z1FDmCP5xOfqdomGLHZq7
	 w0X2ZfWbNpIg5clCR9Ecsrd2V4gOevWe5iMi2Mp7q2NuF/cLMlO3kVPu17SzfOU9i2
	 0SJNFTxRa93LyEoJS9UyBv3Mi/TnaSg9Ss/DERhc3QbNXgxPwUGFhGS3EZwCDqflZb
	 JCZ3ptVf3tglw7SV0VBLCUcU8QVwtCEtP59drEBkZ2tQH5EnN57o7uVSSvrLk6URFE
	 zXQjGr3s55HQQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgrGB3kRQz9rxG;
	Fri,  4 Dec 2026 13:21:54 +0100 (CET)
From: Markus Probst <markus.probst@posteo.de>
Date: Fri, 04 Dec 2026 12:21:56 +0000
Subject: [PATCH v2 2/4] rust: io: Add `RegisterArrayLoc::index`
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-synology_disk_leds-v2-2-12815785ff8b@posteo.de>
References: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
In-Reply-To: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 driver-core@lists.linux.dev, Markus Probst <markus.probst@posteo.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=669;
 i=markus.probst@posteo.de; h=from:subject:message-id;
 bh=+AMWy+2YP2FMNDqXreBRoIdF+XFQir6T4hnTmM7WejM=;
 b=owEBiQJ2/ZANAwAIATR2H/jnrUPSAcsmYgBrErBdWcBqG7eyZCfdi50+bMjB1PHarWTK0CDYg
 ftWIg8tCzqJAk8EAAEIADkWIQSCdBjE9KxY53IwxHM0dh/4561D0gUCaxKwXRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQNHYf+OetQ9IiKhAAsx+/ApScmUS0nWWrZ0t0tWnh2W9tyk/
 1JtZnJdfz3kz1l6YvX6bff9i9oLTtiEvuHXQSoNnNlSMwnrCAayog6SjIDhs1Br9Z5luXCOy2iW
 qPgiBxWcw+BTR0ydzo27LwPYX5rJIMKoX3G3jvhBIOdqVIPhBVR4dJnj7V+6567iV0mtPT0njCF
 zPWJy0uwoOnUTv4gYOszN2aPaI8GZaba1bO6G5ZYlmNWWC1nzAIqPw0MRoZY3i/s13PCkgvN52q
 nwjqmJlyql21mbMfR99K5K+cGztrfUnYZcUGYvapc/2tRJpZ97e8b2WJokR/cLcgXNa7d6enJVT
 QmcQW/3kz31TZrS71w3dSICcihLwEcS/nd5gOzQQOJsfDBmXC4ble0M9hy0GzoORATKIo0TctkM
 UElQO+YNB0mnlEhZRD1Mpk2vQCBbsgHh45riyvnwwBtxEMiC0rOWqb89FUofblyXCdnhOpSUVfc
 xM0WE91OF8PBhRDv4N8KAsk49xUOjm3MBHq22paZuzsOiDCaBHqReFrpTJ/JTOHyoVLZnMD8qgT
 Ft6HCFFgavQwKgM19t2AUzAGxg+ikZ6CQ4YIxgWmaDAP6JB49s/naC9XDMQPe8IAi8XVtxqdybs
 3MwtEPWcqLvBMrEpYz3QP1vzY4+h69QpECZBolCeNuXARDaaxOfA=
X-Developer-Key: i=markus.probst@posteo.de; a=openpgp;
 fpr=827418C4F4AC58E77230C47334761FF8E7AD43D2
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
  keydata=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
  aBeNN4ijKZchBXHPgVx+YtWRHfcm4l8=
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt

Add function to access index of `RegisterArrayLoc`.

Signed-off-by: Markus Probst <markus.probst@posteo.de>
---
 rust/kernel/io/register.rs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/rust/kernel/io/register.rs b/rust/kernel/io/register.rs
index b6513fa0f412..c4f7be770dcb 100644
--- a/rust/kernel/io/register.rs
+++ b/rust/kernel/io/register.rs
@@ -192,6 +192,11 @@ pub fn try_new(idx: usize) -> Option<Self> {
             None
         }
     }
+
+    /// Returns the array position.
+    pub const fn index(self) -> usize {
+        self.0
+    }
 }
 
 impl<Base: ?Sized, T> IoLoc<Base, T> for RegisterArrayLoc<T>

-- 
2.56.1

