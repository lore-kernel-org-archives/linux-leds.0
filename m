Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947717;
	b=rfX4TzIx2gVC/L3FnqnnH/ZdVNmkbo7Y5wCQjfOhcYCpBnoGz557tMZtJXCfnZk0hjsZ
	 HOhA3PnnMDzVWqJ3H0b8wfGvmH1KLHqKZJ1qvmcojz8bipmsPmBMI6IgJsbDwJ8DW8ZMD
	 ejLAY/O4TNxISvLbXTi6x3BNYB0Va3iDFTUcfVydfZ4A1hajb0LGQDkId7Y0miERiExhU
	 wRmrvkghE9IiT6AZVGdzrPvo3Ip4DuDQISfDkIotu+cB6WTCi2L+fSVBoCDIfu9x6Ioof
	 HdlYvqg7VjMXr5SEjTkUPEHsB+AuKl9tSBeM6FIIZwx65SScBlmj+6ayAgrwpKtIm1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947717;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QjSoVI5WykpYscerg/jo+Ay7LOvjstW8+YwoKzPEQVA=;
	b=ZUAUBBPW1eHYWOYLnfMivN7Mo4Nb8Y19PS3XMEVv+5816X7hvH7CHMnJkzHSEOWFXA1r
	 f4bGxa9fhRtwQ8chdyNzPWws/CdGzjmaIOaethG57h7TMF4lgwNlQ0iEH37TB/sKiUg0q
	 PWKdsZpgmBv+0S7QqDCr6iK5szX8Ecl58FNELawgiqmvcjRO7RXsd5NDZc7I51y7gbG0d
	 t93sHJUwXziJZLzNHrlGqU/2y92jeXyBhFX1+/NOOzNx0H7gioiwD2ywn9bq83jE2Srxc
	 1rQVlwUTBSD5ayjDYIILdyh10wvNprDz8sOQcNoc89Dxp8++7pxC6jDUXEc/GXY56bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKvxmukh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFB7606A339;
	Tue, 22 Dec 2026 13:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKvxmukh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797947717;
	b=wOEb1ecmUJT3EY3Re9dlIQ1kr/WF/DROW/Ca2tfNY6yKKBybBjvy8Moaj0NEe59xQJ2W
	 ygHwT1MuHR2GYQxAwSxzT/eMj6gNwNgDBvFcEl1AODbb2TG3nU68uNqmBg5Ymm0reG36E
	 5RNWvGY8GEftsCnTMOImRIFB1Kx8Yt79mvf5bndZ8VarSKrE9kQ+18TTXgiOloM1U82wi
	 vZoR0dSZY91I1oDOuXluxt5rVqNObG9gT05yLO0t/4OiOHd+3kbja9t+pjarDq5ypgOAP
	 LKFsKHI4lZ/qHDyEla2Vg1F3w2F3i9OPragaEjMQJoAdfVb9QpKUcM31DeOb07wJ5hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947717;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QjSoVI5WykpYscerg/jo+Ay7LOvjstW8+YwoKzPEQVA=;
	b=HgYm22iYwJEKNdEknZsL84UspJ4qGZ5ko76XzWMdoyKg+OlI8UsP4KulgPtOAHjZQDOl
	 jMuEbq5S8hIj02EvZvxiHhQM0gJ+VfP3UOIAEdJRyJTXJeNI41X+pKKvE//m43OoUAbQL
	 TbyRsI5X9mjprGt+JiPJxVUUkKgJqqJ6QAixuDoLP+fpHD0zxhMztk+HICRA8VHYUb4Uz
	 Z/esLnlk/lg1JSdCarzACdCqwvY7tOhTLC0c7UusgJsGxs9sNH9ZSIPMBbD6HBpcMKx8q
	 ygTnV1V9k6RnjXhCM+a3h5dR4j2FgT/BlM1BLZJrswDaGv47h0mntZgVNP2ky3+yNsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D772F1F000DD;
	Tue, 22 Dec 2026 13:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947717;
	bh=QjSoVI5WykpYscerg/jo+Ay7LOvjstW8+YwoKzPEQVA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kKvxmukhz+jW8oBj43vUs7+CJyzsA3zTwilGuPPFbym+m9UFvkiatqrhTH60PG4up
	 imBespP8A7PpDF6GweAKUOf0BUrQMUGdr8dHT8LS7I1sNgmM0rI2gt4I1aXGgpCfVE
	 pc36UJIwnzJbLkh0aP/kGNrvWWNxPOB4eypFJulpFUvAbCGNQGdHywqJtXwpJnnhDf
	 FAUsV1KGPpkHPMGC94ziCco3uivqE8laqzktwPoAVesXUL2BNAQ8/8gMR0zBmwTky8
	 1oQ45T1OhTzkJk9GzM0bo1qRpfGUAtxG19kDTlGvqM9DbPE9LXlkUYRAU0R9q+idGO
	 bTvq9AAmbOKQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 647985682A;
	Tue, 22 Dec 2026 13:55:16 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 14:54:57 +0100
Subject: [PATCH v3 4/4] arm64: dts: qcom: pmi8950: Add flash LED node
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
Message-Id: <20261222-pmi8950-flash-led-v3-4-c7502f8772c5@proton.me>
References: <20261222-pmi8950-flash-led-v3-0-c7502f8772c5@proton.me>
In-Reply-To: <20261222-pmi8950-flash-led-v3-0-c7502f8772c5@proton.me>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797947713; l=981;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=Jk+DxcAN7+kQl7nRCEhuM2cdTXkvHzCU4QGg1h0ErkU=;
 b=NLJqs1TwrCD3CU0gOw/Z94jjiY6njgl2WCoxJrwxuWM9LiXmZaMBPNyfMKvVHPtjhEUUq1HA3
 LKEPMMsvvLlCn2VujKB2g93P8GVle35d4Nxy/ppp0jsyYy1rC/3uDxO
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the PMI8950 2-channel SPMI flash LED controller node at 0xd300 on
USID 3 (pmic@3), disabled by default for board devicetrees to enable
and describe their physical LED channels.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 arch/arm64/boot/dts/qcom/pmi8950.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmi8950.dtsi b/arch/arm64/boot/dts/qcom/pmi8950.dtsi
index 5bd91a5cd..d5d974ce2 100644
--- a/arch/arm64/boot/dts/qcom/pmi8950.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmi8950.dtsi
@@ -116,6 +116,13 @@ pmi8950_pwm: pwm {
 			status = "disabled";
 		};
 
+		pmi8950_flash: led-controller@d300 {
+			compatible = "qcom,pmi8950-flash-led", "qcom,spmi-flash-led";
+			reg = <0xd300>;
+
+			status = "disabled";
+		};
+
 		pmi8950_wled: leds@d800 {
 			compatible = "qcom,pmi8950-wled";
 			reg = <0xd800>, <0xd900>;

-- 
2.56.1


