Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223878;
	b=vMoLG2r5p02jprnpA6Hd0FScxpYYGlyZhdV360whvAZU+odMWvVFSTLRPcqZB663+Bxc
	 5m1dE+WFGbtiuPGSNlHbGilKyNWjFt5qF4eHWnCq6/8KyTkdfYSINnr81sGyywSIE5jll
	 WsGa2qgIZiLTFd5+YgxC1c91qH+qlDkOp4Ziu6BS4e6HwFEWkZSMQ1YpPEtgHvtMFe1AZ
	 a1Ct5+kUzyOObOo4pgfnxkS+AD0Au1/mWdXfLKaxiC2/gJ96y9T7LXzG2O+clHvi6NSHS
	 7S7PsY5LFotPPw1/4hm7pAD7DGTxU9IJaKgytcm9MN3u7ajr3KgF00H5y/tUDxangmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
	b=BvawGUnT6FSnkStEg/nHpkQr1Wbz59XE8yW1HgnkmOZJtl0pW3FjoyOi3OD0aYhW8Aze
	 4lUlZUnBl7ei2My4vfImxKmaE83m9tzB+F5OH2ODXhcTlZoIh4z8fj7cL//KLAbeVrR0D
	 E7C2UaF6bPdDswRX8a40wJcVOyt5hY1zYo5jo2IP5s8TN9U+RybsaGYOyDWC8/As3NpYv
	 C3SV+Tm90pJr0+4593rhfVZLGQIu+oiQtQlZhwoh9pRrmotnZMMEPHd4BsGjjlZlB6APb
	 BVeUIcsFL+QQVDKmGdX1x+IWoy8AdSRQprXPbBVs23FtY/1Ekmf0LcverqtLN0Whyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=nZJgkLu9;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A062606A322
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 15:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A062606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=nZJgkLu9
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f11330e550so31450965ad.0
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 07:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223878; x=1796828678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
        b=nZJgkLu9oQ2sS9bBn11np28OlemaRq8PLi9e+zn/SugTxaqvgESa35giCFVIuKxO3q
         uNNHaDrT4EE9YsAOkT71V0nS5DCU3RzAWZJTEkUxbhaY0nAGj1iOIC6Tcutys0NtyDx6
         e+hCtCY/wwFjfeOEhSuIaA6BohLJtV0DPBPDXO+pKMF8ccQyxmhuIzk4Gnyiinbdyaay
         DGmgJEKpZUNri3Z22JwR9ZXI0QoUmaagCSe/dvkx3bEIhDifbajFofi+wX9GeAuRCG4i
         fMMEwSaLlVPXGT3EoZ4Wg8UtOv0d2Reu3Ex4/oaWYZAZjc+dQcOE2TE3hnOEbRF+ziFE
         3mxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223878; x=1796828678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
        b=Q7QFB4oYGBvFrSEbH00Tjldenc2KfDS+FSj7xMuak7WFKd1a/eITX7Wtzb5SMRjer7
         +rydQLy8wfBEdWUtkrPhwRidgUMkUqidEl1CIagEqqyaa85AloaJvZJIiRk6TPhEJUCa
         mjj9rWitwWZ6wKYi6Qp5oc53YlXOrW8mEiloTUpU+jk5UBPkLten/rnqUhNBgfnJI+uF
         oPID5vI5NJduvC+uFIQyzHYgjH5Y7C4xNsf2/G5647dr2O3bhv0mys6qp4tUCjojEAf/
         ESGHxUk1SXmPA0vvz/PoGQMM0R7gMzRkQUbtzvpgeU/UqiTQtq2DdHzZQ0QJG3vCTeCZ
         tljw==
X-Forwarded-Encrypted: i=1; AL+hErFXi5gsH3RUtmTP30FK1dkMufzNthQbr8A0L8e9DENmtGcxfIzKLfATCPwu/8TCwuxPVEd09zgGTff2@vger.kernel.org
X-Gm-Message-State: APuU4Z/vsnkn0SHa58P3ZgjIwZhPM8Wqmc9SZjkzuaqipYhb6X40Q/Sw
	DcjN+gX+I/ZLd4BMH+Gm3a1f7SeRIlV8/TqTH7tEMgx7s9XtEPI6ja5P+MJUmM9LNfnZ
X-Gm-Gg: AZFdTZf4Jo2Jxlo9fjlLK9AgXJU5IPg/QIM341X+xQcKk0lJELPgidFQvQl2t5ZeCH4
	2uQ/zU1/zETfwD5g0tbBxfBxgwS7i4V0u/v3UqvaX84KQTy91dBjLefAa7biMP4cKOf5QEiR/4W
	CUzQNwV9NSSMVcX7jxGqPh40PoM7k53Dre2d/qVh8R5MVPVlKCSfMeFV1MHDvhvUoH9iLa78yHV
	O+/AC2kIwHr6Cg5/eMOKIHppHSp+y6ZyfU53kzG8jjFJBrfRLm0SgN+qUL3UB6yGdHDPJSOZEfn
	h/uxw29NVwkFT4CrnRy49Q476Adw7RaSLJQTuYG4mBKRtgyc++EYl5zYC51nud/3s5IAn5mvvFg
	l4xjS2dP+I8Uk23ebHM8j3zCG96WoHap2KryBbwkhc1E5ovW375bwQ12U/U+Jb/w/tNpe9p4MCq
	vSaBl0/F4eope+a3hetz+LYNvDXigqk2+yUILdH45b+lxiE7uJDfxG8Xi4zHGWUncXVlbaca8gR
	Cxvsf5YPw00ooBFf0N6fIn+DxFw1FLxQkdOwDeqab4dZLfzLiiGMm34l2EzAnMrvkfjuW1J21iN
	9AlJwsNR4cxQUYZJm1IO1aG0dMZ0tOBjO98XnEg=
X-Received: by 2002:a17:902:d54f:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f03f1a458emr426056795ad.26.1796223874606;
        Wed, 02 Dec 2026 07:04:34 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm209171745ad.1.2026.12.02.07.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:34 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: leds: sun50i-a100: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:26 +0700
Message-Id: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The A733 LED controller shares the A523 register interface and can use
the existing A100 driver. Add its compatible with the A100 fallback.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml b/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
index 0b73fe5b6..626bf9b2f 100644
--- a/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
+++ b/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
@@ -22,6 +22,7 @@ properties:
               - allwinner,sun20i-d1-ledc
               - allwinner,sun50i-r329-ledc
               - allwinner,sun55i-a523-ledc
+              - allwinner,sun60i-a733-ledc
           - const: allwinner,sun50i-a100-ledc
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

