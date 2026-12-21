Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849255;
	b=yulcvYOs2K7zIzGRmXfF9EVYTmKNe0fNzFEv77vCIx74vAnVDMGDI15lof6GfuXUdemi
	 /C/VnTD7578jqsaLmydJHDAQ4ttGxHBPMUyVsccAD2OtN0QCWnKYRb7hv9B/kwBj851Mw
	 uyk6dnVQ0WlKrATmztKAYsoKIIRRcj2MvcYqCleIdGgvsqgFEEAqzccfpWXotJb1c2ugT
	 GcVh9CFk0VmHlwpdNuHYKgHc/jh4ao+GC1qCMkK3b14qj3kgj043xtPudfIl6A1GIzkhz
	 ZRnnmcJtLcyUNdfJXlvyEusWj4QhD/0q959zqR6pkmxQxKNE5zS4gNK42MkFP/qhRyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849255;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sqsn3HKx9cjdY2lkmU+x7KApmWak1r7htLfEEEaOqZs=;
	b=EnhHOEXnT6aZkQ7a9QJiV+tRlaVL1ByAvKB7xMu7W9jiv1DuG8jtDWJHzesGC3l1O0lu
	 6kZmxlXBdny+8E1dACR2v6DhshE5e+UPhJ1s22r6HwE/UyW8NGRn6gf1/oenvHZMHH5lE
	 1DRzo+6aO/v6dEeBsd9BTrpUSRyYQN+Ja8fdekrRVcmI4AN44DEf1xCLD6PpBrpYr5J3t
	 wUWNtk7VKuuzGbtfZ7N4iVLg+K9fJB8dbDFxLsbzzDs0/O+S6LxxZT+1db81CxhDSyUMc
	 qqLZIBxnQkX8Ucd+SIsxc+M6/eyMzmSEGqVQNCKIjDNh/ly56/xrmQb41zT9PDt+CGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMExevpR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFF1606A688;
	Mon, 21 Dec 2026 10:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMExevpR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849255;
	b=NoWw5iEgJ2Q4SkWws/RUmF/ZvjGiMcdopfHC6rEKydbMvu7OdrHQnErOUi6L0NMWiGsz
	 L4X2Wu4mfU9EV3JWASaW+uWrqtHhapiY0bI9hoxLNUhzi1TWwy5H65yl0XTw4VFvq/908
	 vH0vFGCFbs7KiMm69IOxz8R4GkuTdqOqQuLenwjoe5GTam8GCQ7eEnghGQf4HCGloBtDM
	 2fen7b10xHPrRo0ohnVmdu/TVsWqk4zgWtUJyBrLwIG/Vrc84rE7FVAwIrTyuAbRv8k9j
	 y6n66pepwKTJ4dSdGkwAsy1Y/44AamsT4uvZ/si5j84TY6bTfq5FOy2sU9ksMk0amNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849255;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sqsn3HKx9cjdY2lkmU+x7KApmWak1r7htLfEEEaOqZs=;
	b=dw4/oi6onXJSTQGQOrQUnVHyDrQq6UrhpM0W+1fPIdG6vqsxAN+AbIOP9brgeT9Qnmdn
	 gA+v/wPvd5mKhfqwAasZeP6WCstTLcucduk8XIstlss6CORV4JjFz1g6M2oxVO2gpNjsY
	 7zvmdOI6cffHjS3j93DIY0b5lcoHiIDtdM4rN8FvN7Yoxegk/tbD7Kz2SPOnuPPENfOnC
	 Fzm+gaErS+dzm28F5I6lg/XqwCHCSsnE+iujcLVUOBBXDi38VwNFKAQBsVxYjAC0nVltj
	 TCngnpb126aFIBf2jh+RHywURCuy38zs7a8YR5xxDPCeF4Y4AZmQa+w1LVCsB+OVghA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DCAF31F000E4;
	Mon, 21 Dec 2026 10:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849255;
	bh=sqsn3HKx9cjdY2lkmU+x7KApmWak1r7htLfEEEaOqZs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kMExevpRlqi25ch6goSA6relj4Bt1OFTAqfoL+PmX+u4RxBwF1APKt1Kp+CYgY78R
	 0QIH2DfJ30Zivo5apZ00mCqfjiOsFmTD75LK6JjkfQTmnpvV/VVVJSv2aDuosT7AQe
	 mMcRFz4UV5FbgQW2hkCShd+RiK9anBY3DmAFsRTar4NmzQqbT/6R1UP3ntj7/f+VUL
	 Qw/Z3fRGkEIvgk62Kp7PxqTZfH8QLsopWvd+krquIwIDN7qHp4uzPLcS36O+xtOJe8
	 MXEFEXoGKywS6MbzVbDStysdIJsWrV0VqrxtS8Ot2yYPWhzXNcLbJeHECubj7k+skq
	 ba3AO6fQk0jgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6942D561AA;
	Mon, 21 Dec 2026 10:34:14 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 11:34:15 +0100
Subject: [PATCH 4/4] arm64: dts: qcom: pmi8950: Add flash LED node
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
Message-Id: <20261221-pmi8950-flash-led-v1-4-47b6344ae892@proton.me>
References: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
In-Reply-To: <20261221-pmi8950-flash-led-v1-0-47b6344ae892@proton.me>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849251; l=908;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=0Yr1fE2+1lkKMKC2ZVTXkMSlGFKB+e5EdVZoAcJAKzE=;
 b=Exiz1mMF54jfc/MutvuRylugcYnILFiS4EVrUX/JfaYKwQznKQsZKqZZD5ItO6GznPak0/1Mk
 E5U4c2BDvizApelF26YbdK4wuV5GTvhPqrLZX3uonHToxb8HIejzEjb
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


