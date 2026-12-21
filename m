Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797853184;
	b=O0XKuMRZwjLPlg8ynVdJ7ZOq43tbKwDphrkfN1Qjh1N5Rjf/AtNtGEcReyLhYK0W3Y9h
	 5F/DySTNI012ATEIhcYJIkqlIYFGLx1zNw7F0SgOs1ltKWSn777de6oKBFdoTwITV+cEX
	 AIIylD95BVQwcPf3nGDWaRCP+Z62HXo1TeiOzWPri3I0albR0g9+pVYr5pP+dTzp7/DAw
	 lAndnpWglgLLacPD/Ih+rWk7/la4AowxH6eySqXGF1XDdXJALqdl5LCBJi3FzbCWIxr6T
	 pnaUa3T89zOeNjEQASsUCW9BObQu0k/C7ylCGdpPTDP7brqKCt2HkxpquBVFMzX4aqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853184;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sqsn3HKx9cjdY2lkmU+x7KApmWak1r7htLfEEEaOqZs=;
	b=hgT16qAjgKhBc5pm1kJIGcJezosWQuUbuPUGSgoFRtd3YakxCeIdEx45od1XSfUFX0x6
	 opZkNyLC4m5E+Zf+RNSvIiCbfbuPrdtAHasbQ8Q3CLosjHWvCQ6OBKEMhRZT0aKnCvC5q
	 oclJVCDenMmDqVc8f4kH3PlSnmBSJvMK6n2q6o9/sapMzWViOUlnTs0smHTugriPj6b3l
	 9napgX+Qr2ymrhy4dDs+m4C8Nu9Zd0wGNN7XjSbw1nmF4pYPemNNzo9n8/oh1RjemP7Qm
	 mnhK8KcHrfclS2dqeXM0LVGfmd6pfY6wz2Ejt6s6bo4V0eQ8NRzfug1dPecJuFx+GOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C46NGO9z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85281606A339;
	Mon, 21 Dec 2026 11:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C46NGO9z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797853184;
	b=QFZmxdkGL/PZgg8PSmWeGx4W1EODfM68D5OPpqGhhDLTcyZB1kz48768zcXrmiwJN3qZ
	 MMVtXsLQBjUw0cTSPepowPtXCnKVSgl4Xfh2+sK8RNmXrdb0GXfkV85XegSZr9U08tzos
	 4rmTlMexPvQLZePvejr+H/s7+RF9k63FLAHflpQOjYbXvaVJ4yZWLPyMTfGJkh0PIDbJ6
	 kOYC7F8dGEe4RRFVYf26fZ6+5v43/7kh97WdQM0W0a56AKX4hxeOUUQDlkx5qZh+1xjLC
	 bHxXr7eeQXoNQgQMsWO0L91Ip3kQ2rwKL2h3B90+ZIVvkLcGvkmf60o5eY3S6zU15ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797853184;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sqsn3HKx9cjdY2lkmU+x7KApmWak1r7htLfEEEaOqZs=;
	b=kS4bYzsgRP7QFpAeCdfx6du2fvHF+i1q8rJwlUZN/zkrXQs4FW/H7wVbcoSAgREY/O+A
	 mkfcwhl8UNuX9YWe/aKUlxuc4n1OQUfqAK6vuyR3V1gT3CK/YwNb2Up8PQJ4V/N9Y3paz
	 t1KXs/C0Fmr4dnnUzXqkgIOZhowp43G2fOVr6vL6SXIwYY4k0gZYqHmSUBN6n9NQCs5ja
	 mE/ZqRlTt4TtJXHxNug3hUG4OiSbUb+Wqw8wCdsoGkAW9zt44iL87xYxHIcmS0RjZ7Skh
	 qnZWhRPTr8I3mSgJfnUACMA6zl4z/qnfiygmFgJoK7GgZWWfXnEx4pArct5CaQhX62Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 637A81F00ACA;
	Mon, 21 Dec 2026 11:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797853184;
	bh=sqsn3HKx9cjdY2lkmU+x7KApmWak1r7htLfEEEaOqZs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C46NGO9zbHswp5juqHYxWYtlIIUvsJxJz9l8MKXIQqobB3fyLM0cW6VOcMxR/K7nM
	 YdRURsHrYcYeMddyGhL5pNB1YX/2bgkWc0tqk8Xumd2UZHsxTh+203hmaN9CLx9iQl
	 SkUSm+5zhzzWAptrk3iyslBhmpXNWzzaeaoOjTJ9KoBeDLgWaCO+aT2HGsTK+Nb7Zx
	 YP+kDFwdmfPSa6lD/R8eSy/qr0l2Vkh7eTs33tn0z97+2hF5dZT6DOd5i54FeJ6MeM
	 11yX2gGKrOXQzmIBEp0CVrcpydoP9oteXsBzHlb+s+FXn81y+8UxhxnQeTxkfM4vzk
	 DavBU1NMujOwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E4B2B56208;
	Mon, 21 Dec 2026 11:39:42 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 12:39:42 +0100
Subject: [PATCH v2 4/4] arm64: dts: qcom: pmi8950: Add flash LED node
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
Message-Id: <20261221-pmi8950-flash-led-v2-4-03eea740e2b6@proton.me>
References: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
In-Reply-To: <20261221-pmi8950-flash-led-v2-0-03eea740e2b6@proton.me>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797853179; l=908;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=0Yr1fE2+1lkKMKC2ZVTXkMSlGFKB+e5EdVZoAcJAKzE=;
 b=H4mxk7HBh4gIc0bf6esycWiuhSbjhNAZ4kP17JfuKsLt52c0nSPUGxQkUxjGLQPJl0zYRVu2L
 vnacA64TQSIBl2uEH9VHF/csdxBD1BK/HEeYIzIIjP3UMM5yrcW4V+W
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


