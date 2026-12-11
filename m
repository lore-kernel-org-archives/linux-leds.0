Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972413;
	b=RfdTdHB8L69gfSQclncetBfNEz9v8JxgohYoB4egTxLVxjaJbELVZhBWl3bxblLXvGq6
	 Q0L5aVv9BSXNzh36ZRjRqF1ivVaX4xJhs95oJ9lzRPUAHUTPQokTJKeq/QhCX76svJ/At
	 wOFXAC48ixvB1zqS/44aewDEreiHMAa0a9NirEcFkF7Z3Oi0FrkSxFGVkRyNvVXDYt5lt
	 NWFQULsJtYUe/IAs+Qd1hdEyHPP1zENisw7fpPd76mXQ9YECarDE7o8+gBrULk9UELfRl
	 IhTxxAVQuc+L0fMqni9tAPbuA/YPTsvNOKv8bNhdo/4i9gp5JZjBrr+h6zRYK1pHcYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972413;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lc3V1k3yLDjTAmxvmemNaYu0ZCL2zTxdQ13uzXkd5zI=;
	b=HxDIzLvU2YEjjPpryCpKI7maq+yL9vmL2Hayy3H7+txzTW9hf4nZoBQrmuPyGnI1s6Po
	 rD5X2hQcPf+zA9ctqzJ2gCW87GPMFdmsGsBRuFjQu6UVnADslYftG8ZJOq/pvXLr4ZRc3
	 YxqwkHhAOS4Maq0b4IkUOJpBfeTAg6FJCXfnl9bRBpV3Og2tTum6X6WHadeTi+P8iok+H
	 wnrka9vR7561z8nXD5gUZbGwB/w/dCVCzez1IjVUmlEZbPItxCI/wQWCEqp2RZKlYcZ8h
	 VfZ1CJ8EnripnDc3UfGQdfLKULosGJ5fwB1LqwNE40hti5b3KaXRq24h5QBPRGEDiJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D75D606A329
	for <linux-leds@vger.kernel.org>; Fri, 11 Dec 2026 07:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D75D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b595601695so5244457b3.3
        for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 23:00:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972403; x=1797577203;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lc3V1k3yLDjTAmxvmemNaYu0ZCL2zTxdQ13uzXkd5zI=;
        b=l4o4hpcxNLM8nfOQeiM2e53c4ByEDJNgBNpVJMV1wB6OY5ZxAv6HUOshfueHugwuZI
         FsMAJgPqTglOdUmg488Vcua3lcb+u5ep9pGP+hTT5Ag4F/Uu3BgR6coe/ZY6jgyqMUzv
         UThYs8ccMkj8yLW5LriFtY9js0L3Fa0S79bj9hsVXnXY2YmjiYryaO/tfrM4GbMQzuIy
         Vktb+5Zy39Dk1aGBO5K8/4fdx34cDq6yEFNQIXG3H/7ljONhMXDfhpKJSHuPpc4ojD3N
         2L28nqpzHrm7iYjkdjY1T+UG+5SeoRrQdKuqpGIoD5hOceREr+Fupir+FHWBUdvbJ1A+
         uS/Q==
X-Forwarded-Encrypted: i=1; AL+hErEubigcAWfyTfN1a5wRghIZaxaSDAY+6SplwesKHDs5viOI/eImydGevL/ykAYFxP4j0cC3nzec0eiE@vger.kernel.org
X-Gm-Message-State: APuU4Z9DYBC3jb4Py9N4kTYkEoPZaIap5e2DEeIBRBp+uY6HJckIuej/
	pR7myeecxmo7+mGFkp41Ql9zs0SaM9Ws7ppfbSLBR4/24Wr/Ij8dQXCU5y1k5Xfw
X-Gm-Gg: AZFdTZewD31OYq/0Ww1VxaPsmPRxsEfivAuMCNzVXUAEnc+04kyGoT8XzTKrFrevVFh
	wHpUTVrytVL0q2WpjsJZ+nLRkKk9WyxmhZqJ2GzTicvbYCWwCcraRdxwdIKQ0pwfP6eceuFsjQF
	EymJfcyN5cheuP0D1umhr3oMXIRZkOEmipLEB5PV3PXvm0wLIWgP3FagYJ9EzVP583Vq1wL70l7
	wj8kwFtDHEIyXew8cCo+GNlTpYPVR7e+QLZMi1hjKD/RYT0N23yTu9xnWrK5C2N658BbE+4wpLB
	nAevGqGooxrJpvDCwVvX8SH10bUoc4nvfuTPcTxu5NZRQAHd5D05lYn6DagXh9d+iqCqLKyM3SY
	3HebZwydk5X+sQR//ZRrQmDSpej1alT0lqessaeSaigqRIW6NpZCtedhFk8b4cUPh0NQYXt6TX+
	vUXbKlhFvixxRJb1g6qLyuWHzOwT0P5095ek/BLFO2ewozFfkcRAf5gii4sDE92msl0vwG3fHGC
	n5Mnk2F5qtzb5WBBGLkMsK+od6dZZfI4XKaiVlOcgU2JS5flRV7ZCUf0uWzip5XLXDmN/fYGaQn
	sEMfUGtlpjxQIGVJNtJGTj9HWN0s4dENfhcZAST/qLWo9hQTbElCQU4Lqnnv/3h44DhSKVFNHmQ
	ecOSk0mI6F1bJ31QFLgeZpTapLdTNzh8zHqeY+JMkhjMXlf2/SiKA0ZJ76Uub59KVbuyoRLg3ZY
	fnYYGKHcboFhGQ2lZd25L25lTvRNE38YvbZvOBruY8Lh+G9w==
X-Received: by 2002:a05:690c:e1a:b0:8b2:9c73:95aa with SMTP id 00721157ae682-8b75eb389f5mr7786177b3.68.1796972403407;
        Thu, 10 Dec 2026 23:00:03 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb8af31sm6856207b3.19.2026.12.10.23.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:00:02 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Fri, 11 Dec 2026 01:59:57 -0500
Subject: [PATCH net-next] net: dsa: b53: add LED support for BCM53125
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
Message-Id: <20261211-b53-leds-v1-1-7570fd4b1a87@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMwQrCMBAFf6Xs2QU3TSL6K+LBtE9dkSjZKIXSf
 2/U4zDDzGQoCqNDN1PBR02fuYFsOhpu53wF69iY3NZFEYmcQs8PjMY++uCTQ9jJnlr+Krjo9Fs
 dKaNyxlTp9Df2TncM9XuiZVkB6+bz4XYAAAA=
X-Change-ID: 20261116-b53-leds-46454b2e5719
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Lee Jones <lee@kernel.org>, linux-leds@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The BCM53125 drives its port LEDs from one controller in the control
page: two 16-bit function words (0x10, 0x12), a per-port map choosing one
of them (0x14), an enable map (0x16) and two mode maps (0x18, 0x1a) that
put a port's LEDs off, on, blinking or under control of the functions. A
port shifts out the functions set in its word, highest bit first, so LED
n of a port shows the n-th highest function, up to four LEDs per port.
b53 leaves all of this at its strap defaults.

Register the LEDs under a user port's "leds" node as LED class devices
the netdev trigger can offload: link, activity, link and activity, full
duplex, and link or link and activity at given speeds. A request is
supported only if the port's LED order can show it and a word can hold
the port's new word: one that already does, else one no other port uses,
else one only ports without LED nodes use, which then show the new
functions too. A word another port with LED nodes uses is never
rewritten. Only chips flagged as having this controller register LEDs,
today the BCM53125.

The mode maps act per port, so one LED cannot be switched on, off or
made to blink alone: there are no brightness or blink operations,
default-state is not applied, and an LED keeps its hardware function
when its trigger is removed.

Tested on a BCM53125 with two user ports' LEDs offloaded to the netdev
trigger (link; link and activity).

Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
Hardware-offloaded port LEDs through the netdev trigger, following
qca8k and mv88e6xxx. Only the BCM53125 is enabled, the chip I could
test.

It is independent of my b53 CPU mirror patch, v4 of which is on the
list; the two apply in either order.
---
 drivers/net/dsa/b53/Kconfig      |  10 +
 drivers/net/dsa/b53/b53_common.c | 381 +++++++++++++++++++++++++++++++++++++++
 drivers/net/dsa/b53/b53_priv.h   |  12 ++
 drivers/net/dsa/b53/b53_regs.h   |  21 +++
 4 files changed, 424 insertions(+)

diff --git a/drivers/net/dsa/b53/Kconfig b/drivers/net/dsa/b53/Kconfig
index 915008e8eff5..ac177b4987fb 100644
--- a/drivers/net/dsa/b53/Kconfig
+++ b/drivers/net/dsa/b53/Kconfig
@@ -12,6 +12,16 @@ menuconfig B53
 	  BCM5325E, BCM5365, BCM539x, BCM53115 and BCM53125 as well as BCM63XX
 	  integrated switches.
 
+config B53_LEDS
+	bool "LED support for BCM53125 switches"
+	depends on B53
+	depends on LEDS_CLASS=y || LEDS_CLASS=B53
+	depends on LEDS_TRIGGERS
+	help
+	  Register the port LEDs described in the device tree as LED class
+	  devices that the netdev trigger can offload to the switch's LED
+	  controller.
+
 config B53_SPI_DRIVER
 	tristate "B53 SPI connected switch driver"
 	depends on B53 && SPI
diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..c287c6d7f670 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -21,9 +21,11 @@
 #include <linux/export.h>
 #include <linux/gpio/consumer.h>
 #include <linux/kernel.h>
+#include <linux/leds.h>
 #include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/platform_data/b53.h>
 #include <linux/phy.h>
 #include <linux/phylink.h>
@@ -664,6 +666,372 @@ static void b53_eee_enable_set(struct dsa_switch *ds, int port, bool enable)
 	b53_write16(dev, B53_EEE_PAGE, B53_EEE_EN_CTRL, reg);
 }
 
+#if IS_ENABLED(CONFIG_B53_LEDS)
+struct b53_led {
+	struct led_classdev cdev;
+	struct b53_device *dev;
+	int port;
+	u8 index;
+};
+
+#define B53_LED_RXTX	(BIT(TRIGGER_NETDEV_RX) | BIT(TRIGGER_NETDEV_TX))
+
+/* What each LED function shows, in netdev trigger terms */
+static const struct {
+	u16 func;
+	unsigned long rules;
+} b53_led_funcs[] = {
+	{ B53_LED_LNK, BIT(TRIGGER_NETDEV_LINK) },
+	{ B53_LED_DPX, BIT(TRIGGER_NETDEV_FULL_DUPLEX) },
+	{ B53_LED_ACT, B53_LED_RXTX },
+	{ B53_LED_LNK_ACT, BIT(TRIGGER_NETDEV_LINK) | B53_LED_RXTX },
+	{ B53_LED_SPD10M, BIT(TRIGGER_NETDEV_LINK_10) },
+	{ B53_LED_SPD100M, BIT(TRIGGER_NETDEV_LINK_100) },
+	{ B53_LED_SPD1G, BIT(TRIGGER_NETDEV_LINK_1000) },
+	{ B53_LED_10M_ACT, BIT(TRIGGER_NETDEV_LINK_10) | B53_LED_RXTX },
+	{ B53_LED_100M_ACT, BIT(TRIGGER_NETDEV_LINK_100) | B53_LED_RXTX },
+	{ B53_LED_10_100M_ACT, BIT(TRIGGER_NETDEV_LINK_10) |
+			       BIT(TRIGGER_NETDEV_LINK_100) | B53_LED_RXTX },
+	{ B53_LED_1G_ACT, BIT(TRIGGER_NETDEV_LINK_1000) | B53_LED_RXTX },
+};
+
+static int b53_led_rules_to_func(unsigned long rules)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(b53_led_funcs); i++)
+		if (b53_led_funcs[i].rules == rules)
+			return b53_led_funcs[i].func;
+
+	return -EOPNOTSUPP;
+}
+
+/* A port shifts out the functions set in its word, highest bit first:
+ * LED n of the port shows the n-th highest set bit.
+ */
+static u16 b53_led_nth_func(u16 word, unsigned int n)
+{
+	while (word) {
+		u16 bit = BIT(__fls(word));
+
+		if (!n--)
+			return bit;
+		word &= ~bit;
+	}
+
+	return 0;
+}
+
+struct b53_led_plan {
+	u16 word;	/* function word the port needs */
+	int set;	/* function word register to use */
+	bool rewrite;	/* that register needs the new word */
+	u16 map;	/* function map with the port selecting it */
+};
+
+/* Rank @word as the function word for a port that needs @new, where
+ * @users are the other ports selecting it and @led_users those of them
+ * with LED nodes: 0 holds @new already, 1 is free, 2 is used only by
+ * ports without LED nodes, which then show the new functions too.
+ */
+static int b53_led_word_rank(u16 word, u16 new, u16 users, u16 led_users)
+{
+	if (word == new)
+		return 0;
+	if (!users)
+		return 1;
+	if (!led_users)
+		return 2;
+
+	return 3;
+}
+
+/* Work out how to show @rules on @led without writing anything: the
+ * port's word with the new function in its LED's place, and a function
+ * word for it, the best ranked of the two, this port's on a tie. A word
+ * another port with LED nodes uses is never rewritten.
+ */
+static int b53_led_plan(struct b53_led *led, unsigned long rules,
+			struct b53_led_plan *plan)
+{
+	u16 map, en, word[2], users[2], led_users[2], all, prev = 0;
+	struct b53_device *dev = led->dev;
+	unsigned int num_leds;
+	int func, cur, ret, i;
+	int rank[2];
+
+	lockdep_assert_held(&dev->led_mutex);
+
+	func = b53_led_rules_to_func(rules);
+	if (func < 0)
+		return func;
+
+	ret = b53_read16(dev, B53_CTRL_PAGE, B53_LED_FUNC_MAP, &map) ?:
+	      b53_read16(dev, B53_CTRL_PAGE, B53_LED_EN_MAP, &en) ?:
+	      b53_read16(dev, B53_CTRL_PAGE, B53_LED_FUNC_CTL(0), &word[0]) ?:
+	      b53_read16(dev, B53_CTRL_PAGE, B53_LED_FUNC_CTL(1), &word[1]);
+	if (ret)
+		return ret;
+	cur = !!(map & BIT(led->port));
+
+	/* The order of the LEDs fixes the order of the bits */
+	num_leds = dev->ports[led->port].num_leds;
+	plan->word = 0;
+	for (i = 0; i < num_leds; i++) {
+		u16 bit = i == led->index ? func :
+				b53_led_nth_func(word[cur], i);
+
+		if (!bit) {
+			if (i < led->index)
+				return -EOPNOTSUPP;
+			break;
+		}
+		if (prev && bit >= prev)
+			return -EOPNOTSUPP;
+		plan->word |= bit;
+		prev = bit;
+	}
+
+	all = (en | dev->led_ports) & ~BIT(led->port);
+	users[0] = all & ~map;
+	users[1] = all & map;
+	for (i = 0; i < 2; i++) {
+		led_users[i] = users[i] & dev->led_ports;
+		rank[i] = b53_led_word_rank(word[i], plan->word, users[i],
+					    led_users[i]);
+	}
+	if (rank[cur] == 3 && rank[!cur] == 3)
+		return -EOPNOTSUPP;
+
+	plan->set = rank[!cur] < rank[cur] ? !cur : cur;
+	plan->rewrite = word[plan->set] != plan->word;
+	plan->map = plan->set ? map | BIT(led->port) : map & ~BIT(led->port);
+
+	return 0;
+}
+
+static int b53_led_hw_control_is_supported(struct led_classdev *ldev,
+					   unsigned long rules)
+{
+	struct b53_led *led = container_of(ldev, struct b53_led, cdev);
+	struct b53_led_plan plan;
+	int ret;
+
+	mutex_lock(&led->dev->led_mutex);
+	ret = b53_led_plan(led, rules, &plan);
+	mutex_unlock(&led->dev->led_mutex);
+
+	return ret;
+}
+
+static int b53_led_hw_control_set(struct led_classdev *ldev,
+				  unsigned long rules)
+{
+	struct b53_led *led = container_of(ldev, struct b53_led, cdev);
+	struct b53_device *dev = led->dev;
+	struct b53_led_plan plan;
+	int i, ret;
+	u16 val;
+
+	mutex_lock(&dev->led_mutex);
+	ret = b53_led_plan(led, rules, &plan);
+	if (ret) {
+		dev_warn_ratelimited(dev->dev,
+				     "port %d LED %u: rules %#lx not offloaded\n",
+				     led->port, led->index, rules);
+		goto out;
+	}
+
+	if (plan.rewrite) {
+		ret = b53_write16(dev, B53_CTRL_PAGE,
+				  B53_LED_FUNC_CTL(plan.set), plan.word);
+		if (ret)
+			goto out;
+	}
+	ret = b53_write16(dev, B53_CTRL_PAGE, B53_LED_FUNC_MAP, plan.map);
+	if (ret)
+		goto out;
+
+	/* The mode is per port, not per LED: auto lets the function drive */
+	for (i = 0; i < 2; i++) {
+		ret = b53_read16(dev, B53_CTRL_PAGE, B53_LED_MODE_MAP(i), &val);
+		if (ret)
+			goto out;
+		ret = b53_write16(dev, B53_CTRL_PAGE, B53_LED_MODE_MAP(i),
+				  val | BIT(led->port));
+		if (ret)
+			goto out;
+	}
+	ret = b53_read16(dev, B53_CTRL_PAGE, B53_LED_EN_MAP, &val);
+	if (!ret)
+		ret = b53_write16(dev, B53_CTRL_PAGE, B53_LED_EN_MAP,
+				  val | BIT(led->port));
+out:
+	mutex_unlock(&dev->led_mutex);
+	return ret;
+}
+
+static int b53_led_hw_control_get(struct led_classdev *ldev,
+				  unsigned long *rules)
+{
+	struct b53_led *led = container_of(ldev, struct b53_led, cdev);
+	struct b53_device *dev = led->dev;
+	u16 map, mode0, mode1, word, en;
+	int i, func, ret;
+
+	mutex_lock(&dev->led_mutex);
+	ret = b53_read16(dev, B53_CTRL_PAGE, B53_LED_EN_MAP, &en) ?:
+	      b53_read16(dev, B53_CTRL_PAGE, B53_LED_MODE_MAP(0), &mode0) ?:
+	      b53_read16(dev, B53_CTRL_PAGE, B53_LED_MODE_MAP(1), &mode1) ?:
+	      b53_read16(dev, B53_CTRL_PAGE, B53_LED_FUNC_MAP, &map) ?:
+	      b53_read16(dev, B53_CTRL_PAGE,
+			 B53_LED_FUNC_CTL(!!(map & BIT(led->port))), &word);
+	mutex_unlock(&dev->led_mutex);
+	if (ret)
+		return ret;
+
+	if (!(en & mode0 & mode1 & BIT(led->port)))
+		return -EINVAL;
+
+	func = b53_led_nth_func(word, led->index);
+	for (i = 0; i < ARRAY_SIZE(b53_led_funcs); i++) {
+		if (b53_led_funcs[i].func == func) {
+			*rules = b53_led_funcs[i].rules;
+			return 0;
+		}
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static struct device *b53_led_hw_control_get_device(struct led_classdev *ldev)
+{
+	struct b53_led *led = container_of(ldev, struct b53_led, cdev);
+	struct dsa_port *dp = dsa_to_port(led->dev->ds, led->port);
+
+	return dp && dp->user ? &dp->user->dev : NULL;
+}
+
+static void b53_port_teardown_leds(struct b53_device *dev, int port)
+{
+	struct b53_port *p = &dev->ports[port];
+	int i;
+
+	for (i = 0; i < B53_LEDS_PER_PORT; i++) {
+		if (!p->leds[i])
+			continue;
+		led_classdev_unregister(&p->leds[i]->cdev);
+		kfree(p->leds[i]);
+		p->leds[i] = NULL;
+	}
+	p->num_leds = 0;
+
+	mutex_lock(&dev->led_mutex);
+	dev->led_ports &= ~BIT(port);
+	mutex_unlock(&dev->led_mutex);
+}
+
+static int b53_port_setup_leds(struct b53_device *dev, int port)
+{
+	struct dsa_port *dp = dsa_to_port(dev->ds, port);
+	struct b53_port *p = &dev->ports[port];
+	struct led_init_data init_data = { };
+	struct device_node *leds;
+	unsigned long seen = 0;
+	u8 num_leds = 0;
+	int ret = 0;
+	u32 reg;
+
+	/* The LED maps have bits for ports 0 to 5 only */
+	if (!dev->has_leds || !dp->dn || port >= B53_LED_PORTS)
+		return 0;
+
+	leds = of_get_child_by_name(dp->dn, "leds");
+	if (!leds)
+		return 0;
+
+	for_each_available_child_of_node_scoped(leds, np) {
+		if (of_property_read_u32(np, "reg", &reg) ||
+		    reg >= B53_LEDS_PER_PORT || test_and_set_bit(reg, &seen)) {
+			dev_warn(dev->dev, "port %d: ignoring invalid LED %pOF\n",
+				 port, np);
+			continue;
+		}
+		num_leds = max_t(u8, num_leds, reg + 1);
+	}
+	p->num_leds = num_leds;
+
+	init_data.default_label = ":port";
+	init_data.devname_mandatory = true;
+
+	/* Claim the port's word before any of its LEDs can be offloaded */
+	mutex_lock(&dev->led_mutex);
+	dev->led_ports |= BIT(port);
+	mutex_unlock(&dev->led_mutex);
+
+	for_each_available_child_of_node_scoped(leds, np) {
+		struct b53_led *led;
+
+		/* Skip the nodes the first pass ignored */
+		if (of_property_read_u32(np, "reg", &reg) ||
+		    reg >= B53_LEDS_PER_PORT || p->leds[reg])
+			continue;
+
+		led = kzalloc_obj(*led);
+		if (!led) {
+			ret = -ENOMEM;
+			break;
+		}
+
+		led->dev = dev;
+		led->port = port;
+		led->index = reg;
+		led->cdev.max_brightness = 1;
+		led->cdev.hw_control_trigger = "netdev";
+		led->cdev.hw_control_is_supported =
+					b53_led_hw_control_is_supported;
+		led->cdev.hw_control_set = b53_led_hw_control_set;
+		led->cdev.hw_control_get = b53_led_hw_control_get;
+		led->cdev.hw_control_get_device = b53_led_hw_control_get_device;
+		init_data.fwnode = of_fwnode_handle(np);
+		init_data.devicename = kasprintf(GFP_KERNEL,
+						 "b53-%u.%u:%02d:%u",
+						 dev->ds->dst->index,
+						 dev->ds->index, port, reg);
+		if (!init_data.devicename) {
+			kfree(led);
+			ret = -ENOMEM;
+			break;
+		}
+
+		ret = led_classdev_register_ext(dev->dev, &led->cdev,
+						&init_data);
+		kfree(init_data.devicename);
+		if (ret) {
+			dev_err(dev->dev, "port %d: failed to register %pOF\n",
+				port, np);
+			kfree(led);
+			break;
+		}
+		p->leds[reg] = led;
+	}
+
+	if (ret)
+		b53_port_teardown_leds(dev, port);
+	of_node_put(leds);
+	return ret;
+}
+#else
+static int b53_port_setup_leds(struct b53_device *dev, int port)
+{
+	return 0;
+}
+
+static void b53_port_teardown_leds(struct b53_device *dev, int port)
+{
+}
+#endif
+
 int b53_setup_port(struct dsa_switch *ds, int port)
 {
 	struct b53_device *dev = ds->priv;
@@ -693,10 +1061,18 @@ int b53_setup_port(struct dsa_switch *ds, int port)
 		b53_write8(dev, B53_CTRL_PAGE, B53_PD_MODE_CTRL_25, reg);
 	}
 
+	if (dsa_is_user_port(ds, port))
+		return b53_port_setup_leds(dev, port);
+
 	return 0;
 }
 EXPORT_SYMBOL(b53_setup_port);
 
+static void b53_teardown_port(struct dsa_switch *ds, int port)
+{
+	b53_port_teardown_leds(ds->priv, port);
+}
+
 int b53_enable_port(struct dsa_switch *ds, int port, struct phy_device *phy)
 {
 	struct b53_device *dev = ds->priv;
@@ -2901,6 +3277,7 @@ static const struct dsa_switch_ops b53_switch_ops = {
 	.phy_write		= b53_phy_write16,
 	.phylink_get_caps	= b53_phylink_get_caps,
 	.port_setup		= b53_setup_port,
+	.port_teardown		= b53_teardown_port,
 	.port_enable		= b53_enable_port,
 	.port_disable		= b53_disable_port,
 	.support_eee		= b53_support_eee,
@@ -2963,6 +3340,7 @@ struct b53_chip_data {
 	u8 duplex_reg;
 	u8 jumbo_pm_reg;
 	u8 jumbo_size_reg;
+	bool leds;
 	const struct b53_arl_ops *arl_ops;
 };
 
@@ -3083,6 +3461,7 @@ static const struct b53_chip_data b53_switch_chips[] = {
 	{
 		.chip_id = BCM53125_DEVICE_ID,
 		.dev_name = "BCM53125",
+		.leds = true,
 		.vlans = 4096,
 		.enabled_ports = 0x1ff,
 		.arl_bins = 4,
@@ -3306,6 +3685,7 @@ static int b53_switch_init(struct b53_device *dev)
 			dev->num_arl_bins = chip->arl_bins;
 			dev->num_arl_buckets = chip->arl_buckets;
 			dev->arl_ops = chip->arl_ops;
+			dev->has_leds = chip->leds;
 			break;
 		}
 	}
@@ -3407,6 +3787,7 @@ struct b53_device *b53_switch_alloc(struct device *base,
 	mutex_init(&dev->reg_mutex);
 	mutex_init(&dev->stats_mutex);
 	mutex_init(&dev->arl_mutex);
+	mutex_init(&dev->led_mutex);
 
 	return dev;
 }
diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
index df00a5ae46c9..5bbce8ae5b98 100644
--- a/drivers/net/dsa/b53/b53_priv.h
+++ b/drivers/net/dsa/b53/b53_priv.h
@@ -118,12 +118,19 @@ struct b53_pcs {
 #define B53_N_PORTS_25	6
 #define B53_N_PCS	2
 
+#define B53_LEDS_PER_PORT	4
+#define B53_LED_PORTS		6
+
+struct b53_led;
+
 struct b53_port {
 	/* References to each egress/ingress mirror source mask bit. */
 	unsigned int mirror_count[2];
 	u16		vlan_ctl_mask;
 	u16		pvid;
 	struct ethtool_keee eee;
+	struct b53_led	*leds[B53_LEDS_PER_PORT];
+	u8		num_leds;
 };
 
 struct b53_vlan {
@@ -140,6 +147,8 @@ struct b53_device {
 	struct mutex reg_mutex;
 	struct mutex stats_mutex;
 	struct mutex arl_mutex;
+	/* LED function words and maps, shared by all ports */
+	struct mutex led_mutex;
 	const struct b53_io_ops *ops;
 	const struct b53_arl_ops *arl_ops;
 
@@ -158,6 +167,9 @@ struct b53_device {
 
 	/* used ports mask */
 	u16 enabled_ports;
+	/* LED controller of the BCM53125 layout, and ports with LEDs */
+	bool has_leds;
+	u16 led_ports;
 	unsigned int imp_port;
 
 	/* connect specific data */
diff --git a/drivers/net/dsa/b53/b53_regs.h b/drivers/net/dsa/b53/b53_regs.h
index ee049927a63a..825d6ada5a98 100644
--- a/drivers/net/dsa/b53/b53_regs.h
+++ b/drivers/net/dsa/b53/b53_regs.h
@@ -109,6 +109,27 @@
 /* Bit 0 also powers down the switch. */
 #define  PD_MODE_POWER_DOWN_PORT(i)	BIT(i)
 
+/* LED controller of the BCM53125 (16 bit, one bit per port in the maps) */
+#define B53_LED_FUNC_CTL(i)		(0x10 + 2 * (i))
+#define  B53_LED_PHYLED4		BIT(0)
+#define  B53_LED_LNK			BIT(1)
+#define  B53_LED_DPX			BIT(2)
+#define  B53_LED_ACT			BIT(3)
+#define  B53_LED_COL			BIT(4)
+#define  B53_LED_LNK_ACT		BIT(5)
+#define  B53_LED_DPX_COL		BIT(6)
+#define  B53_LED_SPD10M		BIT(7)
+#define  B53_LED_SPD100M		BIT(8)
+#define  B53_LED_SPD1G			BIT(9)
+#define  B53_LED_10M_ACT		BIT(10)
+#define  B53_LED_100M_ACT		BIT(11)
+#define  B53_LED_10_100M_ACT		BIT(12)
+#define  B53_LED_1G_ACT		BIT(13)
+#define  B53_LED_PHYLED3		BIT(15)
+#define B53_LED_FUNC_MAP		0x14
+#define B53_LED_EN_MAP			0x16
+#define B53_LED_MODE_MAP(i)		(0x18 + 2 * (i))
+
 /* IP Multicast control (8 bit) */
 #define B53_IP_MULTICAST_CTRL		0x21
 #define  B53_IP_MC			BIT(0)

---
base-commit: 71a58f7ebc7cdd7a9aa4de60749280058e1044a7
change-id: 20261116-b53-leds-46454b2e5719

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

