Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222616;
	b=vJP/iE5L1ljicyY0ERkby1hGaJTCB1HESk08eppT5v0JDqYF+4XBH8HSQcQo4jFjXd9l
	 JgWjsYI1DFKzWKMHAGlNy3CpRlc0zrUbO6zv60HSeAUGZrkM5+bbhUdZmcLvA/jMX101T
	 HmXpS9l+xKgLgenYB5b7fwUP/BN5CNgShDeFF9yfPsTUiZ3V+fHubjGhZFrTgYNDPy+DF
	 CsPjRaQ0slls2i+c/eZGGkTbz/0K0xY8//aH2Scd/BaWV6vVEW2wR8DDymSxWrvnYPpE7
	 UNX2Op6Br+uHTmdQsF09zDoS86U2GAGDzzyYl85E0Bp5oxPSuNo9WfWEJ9BW9aCF1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=OP1J79xwpuxbvyER7zc6AF89Os2SZCiobWjGwA7TOvW/A08zuWTRqG532fwc0+rQt4am
	 9hEtDOULEcga8c7bKWLAtGzVQoAEw4RsZ0OhmGeQSSnuJQqYmMY1U2yBiEMH/yD++P5fP
	 zAVMv/+9jxM/q2uYkAWWlWQI7YJfZySOlOLkyDapSRRshAohrTz9cQ6HxlcAq4xH/C899
	 jmK/0DB61T2n2cvA23NsUXDZfoIHRcRtpc5w6glcfLrvZFvGiPGButqecXicZyc+KqTW0
	 Ow7akOyWebi1ltIRKwmi5sR2ZF+Wv/Bi7zyqC6CCokyotAetqUuY/k7miU1n+faPALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tcib6lBa;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77EB606A333
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 14:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77EB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tcib6lBa
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c14f7768acso10704702e87.3
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 06:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222614; x=1796827414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=Tcib6lBaKyNO55W3x2hRiYk44LJz63wBtfKfrzFkZ6BkaoGJLRKRli32oIXNyHvmR3
         duVFYNxJqesRR7dDTfK3g2SK1dq7NHrvC+os7fzKaWK+ciXBVALOeYPC+ZxD/KLoZYpZ
         YNqGl9uffZgNqJD7r02D3Oh0q2/dO8Ak1tM/k5LWHczsfDe+h7OTCV44NWa8fzEMYKfi
         oXoRDsE3oB6BqRFPiDOziyiFy8hTZ0gPVBhMMWdGqjRne2Z7zQD1qPMt5U45CFUII7N8
         fTAkUVeAO5FkESRvTrGYR8pXVLMpr99n5JjDzgq2Ugi4YDNL+//DvR6STFxoAI8jQGor
         cnZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222614; x=1796827414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=MYYRzIlpmXcUnxUtQspqsjuAOGR75sEq1u4wcPh/i/nY1/LYYikvbQeLpI3FJKFY9Q
         sHDx5yVAT/e9FCD74shshQ7gSkOD8yHlI2a0O1YX9fWfxnXIbN75+wE5LfMcOOhRI/Qp
         PFtiQ8na9Qz5lm933C0oxk5widwFiiPVbL18EgZ+BnfdeHuHoM/nHJN4cpXiIZgHKFA7
         WW3qG6ttcbiiez7/olLqIa3aw3GCQFUAZ9JsFH2jcijpNK0gJFEFNViY3MEdA5WgXo0L
         apXnUcqMrzjEufMAiRdApBitwwC8GVazHOVH/RpgedW9x6FljegJmZZChnN+/FsdgDMh
         PC5g==
X-Forwarded-Encrypted: i=1; AL+hErEYuGVXrvsF4qP5MGDjuiX1PEr7nQ/Arzt4Soou8vqz+cpL9BxNWqm3O1+pFSPuL/qZxuPJBeZseJxf@vger.kernel.org
X-Gm-Message-State: APuU4Z/Oi+cD42ttxk8MeOnzKN4qOe5qdGDP43oPLGJK2/wkwgPiyq1u
	MFmkXWKm8ocMU0HooYVGpki74Mv+6+RaR6lTe9XOe0EJkSp44oBVSYx8
X-Gm-Gg: AZFdTZeWndwD/fnTlSEQWUoK5pOBmojK4nwAE9S+398YjQb4zPxDio0QRheTN8L9jLA
	tkepPHA97zjPHeJi2f1IP2AghiIzOK4ZZbjzORGSYGQRH1iRxe09Hf4R5tREh7/Z9poAvPKEwYY
	R9aeLJFhQaRWm3KncXkFDuieSLX4xtN5Jdi0hixqKNOdSdN2Y5Wun8A52GVRqO5Iy31wWMkilJr
	ftMtHDixE+z3HjivWnBvLZoGaUh6iHqeckarcnLxktyWO8bp8Da9VqXmvLC+TK3nuBxDRDqFdPZ
	FA2KwiXhATqxo24pFoho7YkSAdm0BiTSsqeqQYdMnWIipuVk2sEMIDaG1PvgPjVwrkGQM9cBWck
	NAxSXoM2yvB9Cznsd/4iNFgd0vcx7mLq5DvcLwS23E2OQJ1l1LbnXK8kog/5eCRHhXPWDnLMTNv
	206qX04XsQKG8m0OYRR91/HwXGKS9MQS+8mg4xWIeLkamqlmalLdALSsgMAGb5nHmLqXZTC84jd
	knararG/FmoUEWVoz9SIWEK6K3iQK6UwIOxQs7S5TQJVP6Xw7n0iK/r3QoOjNcnHV9KRZUjxaq8
	HgZoLz8+c0ciprHyGI8YP+2/pVXmnWRgBzGWn2rCLvUtXiA=
X-Received: by 2002:a05:6512:3d10:b0:5bf:aa60:26ac with SMTP id 2adb3069b0e04-5c1bc86137amr11829662e87.67.1796222613972;
        Wed, 02 Dec 2026 06:43:33 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd017708sm9585066e87.35.2026.12.02.06.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:33 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v8 1/3] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Wed,  2 Dec 2026 17:43:24 +0300
Message-ID: <20261202144329.3167956-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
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

The kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
incorrectly state that the caller must hold the MDIO bus lock.

Remove the misleading sentence from both comments since the functions
lock MDIO internally by themselves.

Fixes: d90265e75584d ("net: phy: add DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY driver")
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/dap8211r.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
index 0bf770f8ebbb..1fe20efd394d 100644
--- a/drivers/net/phy/dap8211r.c
+++ b/drivers/net/phy/dap8211r.c
@@ -69,7 +69,6 @@ static const int dap8211r_internal_delay[] = {0, 150, 300, 450, 600, 750, 900,
  * @reg: Extended register address
  *
  * Reads a PHY extended register using the indirect access method.
- * The caller must hold the MDIO bus lock.
  *
  * Return: Register value on success, or negative error code
  */
@@ -97,7 +96,6 @@ static int dap8211r_read_ext(struct phy_device *phydev, u16 reg)
  *
  * Modifies a PHY extended register using the indirect access method.
  * New value = (old value & ~mask) | set.
- * The caller must hold the MDIO bus lock.
  *
  * Return: 0 on success, or negative error code
  */
-- 
2.43.0

