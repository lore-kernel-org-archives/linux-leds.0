Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778472;
	b=2nBRxkrKyIQxd2Im2hjHqFMvm/tIV047jeuZB6u7m3q+0Ic8MUnqVxLUSA/TivAPknr+
	 Di8UyBjR/TXVZ/8hETPv0+CTT9zCqzE1PlrXTWfca5D7Y842gi/MidO7aF9xRcK8lYXU2
	 bi1NN5EDa3mKHu5t7bnpU3oyAhIfUUYFh0B19xZl+mWVbZDNkWfjUju2m9J9r1lFZsyV7
	 2X17JsB6dGFFi5YQECTjfYmnXnzIUVHe9UH9mFojCddy8cT9996TOKOjHBRwodvKaaqez
	 6eVmRda5WCQgZ38S+3I60OeqxTI+hcAjfNpcOHK33q99BLiGGlFbJ5OR+RVlda1uoEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778472;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PXqdSpkybCpqwwLOtQsPnIuxDI+Jg+5IdDDODhtmZm4=;
	b=nfcknHD2BM8i+4ndoHse8xCBrnyFXu2+cGQTyT29RdmE7rSqUfhOrZW2T8rWH+/xt8V2
	 8UYBA0NYJRqKcUtLh604qs4Qc7f84a7hPLyICZgnXJqXqsVdLsFLUPv0usnUz2qLoF9m1
	 VO0upfh0kfj9kOy/6i005JBKLbZ8u2BEjIaBrLwJthEP6xqYxadpg1nAxB1tkNlZF56kk
	 GgOhPtncGCqJkOD1ekxeyhaJ6aUJ2MkRTB6ltU9Nm6oV7dscPP8NJYTZFyz9tuDzC+dsV
	 GMZn56na31sT7KBm45QhntnCIJQsacs8rVeYSriIiGEbDL/Spi25+MOay+/wALlcb+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQ77RP1L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBBE60A262B;
	Sun, 20 Dec 2026 14:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQ77RP1L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778472;
	b=d4WzU3Q/lgtSGoHqe5R0a1U6xRamyUp/C1ASCp0HFXgE+7ovnzy9ttRc8YiOLe9Sb5M0
	 owBUT6SEVSkoGrrOeyaPziKJZJZwfBj+U674+IKAXIggRApV9El21Z8LLFOPvtNMEPI2N
	 eDQpsnUZO4WuROL+8O/nzJbJZucT1PefWp9cH9JHmohez8w8g2RRR4xGrROXLzXFgKTv+
	 gmnJNVnCr/tZcITL2uaO4Os28lIsJo+by/nqxO7Nk0Y5NlPFtzDzo+LnmO1IzjDw7Axdv
	 XMYnsuqHRvqSnFc26SDnCEI1GVag62Nf6ilX5IvFEMxCUO3vzgPWSVu4DYAsTkO2AfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778472;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PXqdSpkybCpqwwLOtQsPnIuxDI+Jg+5IdDDODhtmZm4=;
	b=gZqoCHOnp9pcBnJ7HzqqZpRvLXlsoxidtpSQjkPumDRvNlCu5Y8C5VytYkBRxQ8hol6H
	 Lqq/Xxrs44XWkFiyF6gtkwuTZOJJYh8P3zAZnPTy3eHmjoaWc0T68YKTFqAPk39VGEQuF
	 hlv4P4WiDBcZ1v3vE4n3Xap3DTR0zJjWIXrDI85NyBBCJmi8wfI0L22q5Hpi3tSu7rr/D
	 Dx6Ol+nD16VSKKWa4AcLW3nmI57P2JAtIYEoFKQDChh2Bjvq++bl/PWHe7QCuJail1wIZ
	 whpmz5HXz8QFdsm3+PjCTz8+dk2saS0yHg4bTpoTpTrYiNYMpOmcA+X1kfjH1YT04yQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 91D781F000D9;
	Sun, 20 Dec 2026 14:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778472;
	bh=PXqdSpkybCpqwwLOtQsPnIuxDI+Jg+5IdDDODhtmZm4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=hQ77RP1LQHxs152I0ArXVa0bYxLF3nK4DaruyaAQj3HFb1ngLxMlRPx7opZEPBQfW
	 OEPAxFQJGbU+OQPrC9MyPPH/pcRrh5cC1rWuwDqUKM/2qmbgUB/rciLgDGUxBXpCyg
	 o6rENP724c4RkCaAXJzoNwYxPrcHGWNeCuGT8XCKy2F+i8VQogpN58BZkhC58H4xCQ
	 S4bLlEswSSGvqVst2BT1XZWt3X031WwVxBiwZODU2QJKOV0PGq8Oq2oKLgJgUPxjMg
	 /rTJUwHorrjiN4cje4SFsohNgjQYFuzOtz1HD+J0XQ7hAp9dJ+sCC6alhz4ijKbF3K
	 fS3vwxgwYuD2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2349855CF4;
	Sun, 20 Dec 2026 14:54:31 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] regulator: Add Samsung S2MPB02 PMIC regulator
 support
Date: Sun, 20 Dec 2026 14:54:29 +0000
Message-Id: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32PS47CMBBErxL1ejxqN04MrOYeIxb+tINHhICdR
 KAodx8nsGb5pOpX1TNkTpEzHKsZEk8xx/5agL4qcGdzbVlEXxgIqZFEKBK348UMfRKZuptFEhI
 VO3SyQRug3N0Sh/jYnL+nF+fR/rEbVtE7kfg+lrLhFQNrMgvXd10cjhU6sk6z1mFvVGmtfePNT
 htU+0KBtffKMilY7eeYy5jn9sAkN9mHrZMUKGpZH3aIfGiC+Wk7Ey/fpRpOy7L8A8Z/wyUQAQA
 A
X-Change-ID: 20261220-regulator-s2mpb02-104ec0c160bf
To: lgirdwood@gmail.com, krzk+dt@kernel.org, lee@kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, broonie@kernel.org, 
 andre.draszik@linaro.org
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778469; l=1296;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=g/t9GAZU3D0vKDewnrbGyVpDtmOV8dImK9eqaI2OF18=;
 b=QwdQLnPopT+N3mXVzA2BE0SlwfoUv+Hicu+fZWCWfcGjV4bAQFSbqdl7F8gVWDSB7iXhYmmHr
 hFFwITKmACSBFE/P763qAdMVqBhRkDkEg9suqb4bilz/AC+rMR5nWOX
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Describe the companion PMIC and add support for two buck converters
and eighteen LDOs. The regulator driver preserves externally controlled
buck modes. BB1 and flash outputs are described for board integration
but are not controlled by this driver.

Changes in v2
- Put the shared PMIC binding in mfd/ and describe BB1, IRQ and LEDs.
- Use a named initializer for the I2C ID.
- Link to v1: https://lore.kernel.org/r/20261220-regulator-s2mpb02-v1-0-5159300e96fa@gmail.com

OpenAI Codex (GPT-6) assisted with review, code, commit messages and
local validation. These revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (2):
      dt-bindings: mfd: Describe Samsung S2MPB02
      regulator: Add support for Samsung S2MPB02

 .../devicetree/bindings/mfd/samsung,s2mpb02.yaml   | 113 ++++++++++
 drivers/regulator/Kconfig                          |  11 +
 drivers/regulator/Makefile                         |   1 +
 drivers/regulator/s2mpb02-regulator.c              | 230 +++++++++++++++++++++
 4 files changed, 355 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-regulator-s2mpb02-104ec0c160bf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


