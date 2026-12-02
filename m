Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230825;
	b=CGF8XW85ixw2kekl7welXXlW93N17y0gZB/m1n/VLB+7HQRtuGfcnR5R83pAFkatD870
	 cbfnt+rfGZ74Ie4Gd6TP1grVtgrnk6nr3bFTbyF/ahDmOJITKDZ95H8CTNHhgBCBbEg+U
	 NV7jHGmUCZ1baoWMlPthjX6RLGSkkAkxyRcgdh9auRkr76oYSFGytY3Uyiuqzg8KVSXQ0
	 UQ1AanpaOOB3U5M3nTKmWpac2sb1dcQI5u/2GEPsgASkQo8UeEN8U4cq43EVFsVA1bwKZ
	 vnnWtguF7MmcZY7ao6jyM/fqfM/WquszKhG+utSzSCjUdb15h/VbLOOgpCO/vFq9vZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230825;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=boVk/MtqoGgmYQPMrAhwawLu3CJJnqBYNlEsfAjXYMU=;
	b=IP35les5fx3GwFtAcz4QiAnMHnAeBvHZhR2kTbxz71Jl0sOxMhxFY8bLfId7VUl57AVj
	 hjK1iFROk++5BYBg0USkLJRUCdX5Ha+2W3lUqyfBsoyJ1qwipolb0JcEKBkSEypYMkK62
	 yuvsrQdJslsq8gB6+vxfrPXVSmcK2itiaZ0X2Jxi5/ciDXCM+gi1qASHuAd2wtsgRokq9
	 vuxRqONdOdgoPQPg+FIk80VPlLffhUjSWJaGgKOb6b0VvYGkMdp+G2efp3f5s3RDwfLqn
	 95ycjqzAOV1cKB+IL5F4lBRrkNML+lQYCIWndThDvCc0ah9u6JW+a6PEworzIaw2yGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgezsjpW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B23606A327;
	Wed,  2 Dec 2026 17:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgezsjpW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4151F00932;
	Wed,  2 Dec 2026 17:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230825;
	bh=boVk/MtqoGgmYQPMrAhwawLu3CJJnqBYNlEsfAjXYMU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kgezsjpWzI0TqT7VGMio/hHoC0Y+IuD0731I3D4Fb7yytrHhExXELeWrikOmauWqk
	 MucJ4Z88onlUl66eDihk8BKcfTaA0mDCnhiz00bmfQIw7QuW95CcWYE5Uzk4UGG80/
	 G/bsPxu//ON0uVxDW2buIUKYjr0exEJx7BVBTyTi1rqmQIcLZtZZ1a+GxXih+R4XGw
	 vw0wSVGJRwzzCEFoUTbieF6oZC5s1OpDxH/VQHC2oXJicIYsw5vZ6djYpuxiMBLdnh
	 /7MQQkqwFOr5YtBjWbFuHjosfkiskpGMiwZ3n6bkhO+M7myGvGhuZBAhRDsM41qFiN
	 tV9Z1qjcYHcWw==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Wed, 02 Dec 2026 18:00:05 +0100
Subject: [PATCH 3/3] arm64: dts: qcom: pmi632: add flash LED controller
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
Message-Id: <20261202-topic-pmi632_flash-v1-3-b4a092729377@oss.qualcomm.com>
References: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
In-Reply-To: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796230808; l=722;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=zEh1P7ru5KxpMYK9oytBNk3KGXlIft4wSFjAgQFOJFo=;
 b=sHD5qEG9GOXlBOkbg9P0sFTe7QFUia7xfQ/3zcd4jTcdA6clNEQT2QD8oge1n7kFHvLGnmsnW
 8cXzBa2Bdv3BeglkRO4syab4jNKnfGHFWKnloN4qBcCLu52OQ2ttwzG
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Describe the flash LED block at 0xd300 on SID 3.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pmi632.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmi632.dtsi b/arch/arm64/boot/dts/qcom/pmi632.dtsi
index b0ed35094a98..cfabde03b052 100644
--- a/arch/arm64/boot/dts/qcom/pmi632.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmi632.dtsi
@@ -204,5 +204,12 @@ pmi632_vib: vibrator@5700 {
 			reg = <0x5700>;
 			status = "disabled";
 		};
+
+		pmi632_flash: led-controller@d300 {
+			compatible = "qcom,pmi632-flash-led", "qcom,spmi-flash-led";
+			reg = <0xd300>;
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1

