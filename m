Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230812;
	b=KYcMx6ffsElQJIr1cJenTSy2eR4ZWYTNHVYG9UwScEgVdwhWxfmOOluWQqgu4vZMYhrq
	 y36+tVeYF//sjWQwl9xTDy9IyBwk5piUjHtgWN1+X2j3H9fr1gI4o5Ni7VP6iuFPZMDkI
	 8x5WntJ0AhTQGbCEgP67ycLp/q7m3ND3N0s0pkMQyGS8HAud43byw4yFKUFQCHs7OiAGr
	 QPKRlDuGVrn7fgKkInb8SWdjr2VT94VR3GBaFLPbPRLpmfM63wiWSw2OvlylyatyHHwgG
	 6wNcdxM1FJZ1TrcLzuAwDjhMmhqEIcfijRjHFIn6aX28192uktzfLSmfTfSV0PRlzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230812;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Bm/5P3RRCAgrOTe2V5e8Jh5xL9CZ6MKlcg+kKBK0NdY=;
	b=xDYfkG4DWmKAag32Rc0QCSlOp0yqizJqvCj3yi6N/0rF0E+IRY1139yYbWWh+9GAwCEl
	 rhpmDnR3v+ATaM10SQi+neAVjOqR/A0Qa360sR3B/pO3FbMYrIKHsdmmI65GXw5lQ8tjC
	 Hh5mIjrJT5E8dJhet+f4E7YFy6ViG2eNFpw5kHmGAyKuAPWwQuzwCBM89vTkf8UU1e4pe
	 vpEtkNMQHyGYlmrO9UFQI9DOJtUxVJxuuv54aMpY/g7oKy6EIA6lNEdv/RVW1YqlWWPgk
	 9/LT5vCNCnYUA9aJ0jMhIzmwy9hemXw9ofAf7G1TJSQoIzybhAbqk+Chbd99SPuUerQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1Mn24s2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77460606A33A;
	Wed,  2 Dec 2026 17:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1Mn24s2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B43281F00925;
	Wed,  2 Dec 2026 17:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230812;
	bh=Bm/5P3RRCAgrOTe2V5e8Jh5xL9CZ6MKlcg+kKBK0NdY=;
	h=From:Subject:Date:To:Cc;
	b=H1Mn24s2MKCnrTLn6F0xnExkBiIxBQ45urPJ5B0r0HFBS3ywRNreEg7D2rf7I0I81
	 ryqtW/jPpnpudz+IRGKf2HZ8aaQOWSA9hSA6oZ5N2RvubKZd+Xgb+znN/0eMAOb1yb
	 Y7oVmENlQzoJMHH+u6nbADns3JkP+GOoycWlVuk1895SkeFN5p8ztaaMnX/bPldrsM
	 x/j8gumRf7tq+hvFKxEK1Ld7tioEAg0F5ynd34jxLh1nwdAfS0MQdlrChS3GhmpoRa
	 T3B6VwHcQvzYhiVx1sTcTGFX5GL80cPad8rGQK3YgGMK2jaj+2CHMwVAhjEbbXuNlf
	 680ZUCkFlrUWg==
From: Konrad Dybcio <konradybcio@kernel.org>
Subject: [PATCH 0/3] PMI632 flash/torch support
Date: Wed, 02 Dec 2026 18:00:02 +0100
Message-Id: <20261202-topic-pmi632_flash-v1-0-b4a092729377@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBCF4VeRWRswGciiryJSNJnRKV5CxpaC+
 O6NdXPgW5z/AKUspPCoDsj0EZVtLbB1BWHq15GMxGJwjfO2jNm3JMGkRTy6J8+9TgYb9siIluM
 A5ZgysXz/0ba7re/hRWG/SnCeP3jKUAB2AAAA
X-Change-ID: 20261202-topic-pmi632_flash-30f63f331fdb
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fenglin Wu <quic_fenglinw@quicinc.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796230808; l=772;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=+VLxFVaAA/TO+MrZhr6wGRY2TjIRU1EFtFesUV3710E=;
 b=M+c2bmjr6ljqZERTsF0x4Uo7yIXk1Ab8lGkdMCLOMWghjs1uJ20iajeumHQ6Z5y7JAe0I9FWp
 y/vfGMKunYmAZ6Sb5YlQ4d93iUlqmW1yub3iZ3dSnG4cwRMAaNLSg5V
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

Just some boring plumbing, tested on a SM6115P Lenovo Tab P11.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Konrad Dybcio (3):
      dt-bindings: leds: qcom,spmi-flash-led: add PMI632
      leds: flash: qcom: add PMI632 flash subtype
      arm64: dts: qcom: pmi632: add flash LED controller

 Documentation/devicetree/bindings/leds/qcom,spmi-flash-led.yaml | 1 +
 arch/arm64/boot/dts/qcom/pmi632.dtsi                            | 7 +++++++
 drivers/leds/flash/leds-qcom-flash.c                            | 8 ++++++++
 3 files changed, 16 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-topic-pmi632_flash-30f63f331fdb

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

