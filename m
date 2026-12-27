Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412215;
	b=mAjI+D5cukFmyx1g38g3Q72fk55UcFG3obFa76VxdITaPL6jdvXNLLocg8wbR8xCDDRj
	 GkAAZeXHXMELPhh/ApOTD1q08xnEnhTtN8PSvH08csJOZGKwfbaw2a7dtLL/HaqhKJnOr
	 azujTy5TM3zsJu+3h9bni4D15Vb6tTS+CyxT5XFC9T2TNvjjjXBnTqny1qJiCPdYQZkGM
	 Poj7lGR1EK0mfVe3N3sDKNTV/DVtvlEJGfJ8II52F9lTDwL4uA7o5DIH2GsbWAFbmX7ZL
	 Lo8w4JZjuBIUMLLXUkoABPNZ+VkVG6GwO6vxbmci799jgXZyVbNp5/b7dUKcy/oMB6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=vkhX8J7Df/2MSIC+EAOKrMBNneXUrrV/ZaIzJ19dS60=;
	b=PPm0RVjl5nb2Pp638ZothDEc8w1R5V7I6joZaH6xLSaifzPkOyuYXydP+RQniJFX5rlp
	 hxgaEXVNmh634QJJmfepZQ09sZPQ6XghD90FdVwXtAJwuEU4poZg7BWQGp+fZ6pdJEtZ+
	 y69fIbE4MBY0CPmwiEvBTq9PWEcOjEuUSYEQG5b1DMc7wizCg/suriUNQl+8HLl+JVCu9
	 Li5Y3EVIUav0RKf5lXjkLt3lB7LOo8M2O6S9qrHmsv9cCgAglIthgYzEtgLvjo/j0atSV
	 VojsAAZRwkxsMCqhNCTc7hPGfaLxXVNLiv46ixciLQa2F1KaGd4xUPgwa7WEXA7ewfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=bQMZrreK;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAF5606A333;
	Sun, 27 Dec 2026 22:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAF5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=bQMZrreK
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 129A3E836CB;
	Sun, 27 Dec 2026 23:56:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798412212;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vkhX8J7Df/2MSIC+EAOKrMBNneXUrrV/ZaIzJ19dS60=;
	b=bQMZrreKyCcLiD7f9eV//N2czrNVGKf7yoRwqYmZGkKT/Hvjg3cEF/n2mgqm7ciAmjo/9D
	s3TmZLUtGRaHb8+z/Lo5ioHBzQ3Q6CZgAsMpJDgzyG1RUzdBUH2EBahsrUekB6FaDLWEfj
	Tf8v5jMck0Bj9gdGP0Q1gmi6KQPitRuyq0N7iHTPnIQ1/iBR+FjeWCT9/sANpNoZincNPr
	3tvdVWV/7/OyySCkCtoUn/Vu69kPjYKevJoF/KHkhhIhUsjZIr/4JBTHC0Pgwyyiwe7rwE
	XyrvzlwwC9rBLlRAHp0M0N4oKXqKadIRM1fysmmEYpJ8x8wmXgoax/CVzKDvLQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 0RegIT0HWZaY; Sun, 27 Dec 2026 23:56:52 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sun, 27 Dec 2026 23:56:50 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Ross Cawston <ross@r-sc.ca>,
	netdev@vger.kernel.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next v8 4/4] net: pse-pd: add an LED trigger for PIs
Date: Sun, 27 Dec 2026 23:56:24 +0100
Message-ID: <20261227225624.445682-5-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227225624.445682-1-github@szelinsky.de>
References: <20261227225624.445682-1-github@szelinsky.de>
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

PoE switches often have one LED per port to show its PoE state. The
PSE core has no way to drive such an LED today.

Add the "pse" LED trigger. The "pi" file of the LED names the PI it
shows, for example "1-0026:pi3". A board can name it in device tree
with trigger-sources instead. With "delivering", the LED is on while
the PI delivers power. With "enabled", it is on while the PI is admin
enabled.

This works like the netdev and usbport triggers. One trigger per PI and
state would add 96 triggers to the list of every LED for a 48-port
controller, and device tree could not use them, as their names contain
the bus number.

Most PSE drivers report no event when the power of a PI comes on, and
some report no events at all. So while an LED shows "delivering", the
core reads the power state every second. After a failed read it waits
10 seconds. For example, pd692x0 fails every command while its
firmware is updated. A failed read of "enabled" is retried the same
way.

Under software power control, the core keeps a PI off in hardware
until a PD is detected. "enabled" then shows the admin state that the
core keeps, as ethtool does. When a PHY first gets a PI, the core sets
this state. It now does this under pcdev->lock and updates the LED, so
the LED is right for a PI that was already on.

An LED can only use a controller that is fully registered. When the
controller goes away, its LEDs turn off. An LED set in device tree
shows its PI again when the controller comes back.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 .../ABI/testing/sysfs-class-led-trigger-pse   |  37 +
 MAINTAINERS                                   |   1 +
 drivers/net/pse-pd/Kconfig                    |  10 +
 drivers/net/pse-pd/pse_core.c                 | 729 +++++++++++++++++-
 include/linux/pse-pd/pse.h                    |  11 +-
 5 files changed, 784 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-trigger-pse

diff --git a/Documentation/ABI/testing/sysfs-class-led-trigger-pse b/Documentation/ABI/testing/sysfs-class-led-trigger-pse
new file mode 100644
index 000000000000..ee91757f77af
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-class-led-trigger-pse
@@ -0,0 +1,37 @@
+What:		/sys/class/leds/<led>/pi
+Date:		Jan 2027
+KernelVersion:	7.6
+Contact:	netdev@vger.kernel.org
+Description:
+		The PSE PI the LED shows, as "<controller>:pi<index>".
+		<controller> is the device name of the PSE controller, for
+		example "1-0026:pi3". Write an empty string to stop showing a
+		PI. A write of an unknown PI fails with ENODEV and changes
+		nothing.
+
+		A board can also set the PI in device tree, with a
+		trigger-sources phandle to the PI node. Writing this file
+		replaces it.
+
+		When the PSE controller goes away, the LED turns off and this
+		file is empty. A PI from device tree is shown again when the
+		controller comes back.
+
+What:		/sys/class/leds/<led>/delivering
+Date:		Jan 2027
+KernelVersion:	7.6
+Contact:	netdev@vger.kernel.org
+Description:
+		If set to 1 (default), the LED is on while the PI delivers
+		power to a PD.
+
+What:		/sys/class/leds/<led>/enabled
+Date:		Jan 2027
+KernelVersion:	7.6
+Contact:	netdev@vger.kernel.org
+Description:
+		If set to 1, the LED is on while the PI is admin enabled, as
+		ethtool reports it. Default is 0.
+
+		If both delivering and enabled are 1, the LED is on while
+		either is true.
diff --git a/MAINTAINERS b/MAINTAINERS
index 764482f6cd23..f6c92721f7ca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22656,6 +22656,7 @@ M:	Oleksij Rempel <o.rempel@pengutronix.de>
 M:	Kory Maincent <kory.maincent@bootlin.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
+F:	Documentation/ABI/testing/sysfs-class-led-trigger-pse
 F:	Documentation/devicetree/bindings/net/pse-pd/
 F:	drivers/net/pse-pd/
 F:	net/ethtool/pse-pd.c
diff --git a/drivers/net/pse-pd/Kconfig b/drivers/net/pse-pd/Kconfig
index a0f2ae668c67..f2d26a756c3d 100644
--- a/drivers/net/pse-pd/Kconfig
+++ b/drivers/net/pse-pd/Kconfig
@@ -13,6 +13,16 @@ menuconfig PSE_CONTROLLER
 
 if PSE_CONTROLLER
 
+config PSE_LED_TRIGGERS
+	bool "LED trigger for PSE PIs"
+	depends on LEDS_TRIGGERS
+	help
+	  Adds the "pse" LED trigger. An LED with this trigger shows if a
+	  PSE PI powers a PD, or if it is admin enabled. The PI is set in
+	  sysfs or with trigger-sources in device tree.
+
+	  If unsure, say no.
+
 config PSE_REALTEK_MCU
 	tristate
 	help
diff --git a/drivers/net/pse-pd/pse_core.c b/drivers/net/pse-pd/pse_core.c
index 51913b0e62c5..dd4beccaeb6d 100644
--- a/drivers/net/pse-pd/pse_core.c
+++ b/drivers/net/pse-pd/pse_core.c
@@ -8,6 +8,7 @@
 #include <linux/device.h>
 #include <linux/ethtool.h>
 #include <linux/ethtool_netlink.h>
+#include <linux/leds.h>
 #include <linux/of.h>
 #include <linux/phy.h>
 #include <linux/pse-pd/pse.h>
@@ -22,6 +23,11 @@
 /* Fast enough for PD events, low load on the I2C bus */
 #define PSE_POLL_INTERVAL_MS 500
 
+/* Fast enough for a person looking at an LED */
+#define PSE_LED_REFRESH_MS 1000
+/* Retry later after a failed read, a person can wait for that */
+#define PSE_LED_RETRY_MS 10000
+
 /**
  * struct pse_poll - poll state of a PSE controller
  * @pcdev: the polled PSE controller
@@ -369,6 +375,7 @@ pse_pi_is_admin_enable_pending(struct pse_controller_dev *pcdev, int id)
 static int _pse_pi_delivery_power_sw_pw_ctrl(struct pse_controller_dev *pcdev,
 					     int id,
 					     struct netlink_ext_ack *extack);
+static void pse_led_update(struct pse_controller_dev *pcdev, int id);
 
 /**
  * pse_pw_d_retry_power_delivery - Retry power delivery for pending ports in a
@@ -406,6 +413,9 @@ static void pse_pw_d_retry_power_delivery(struct pse_controller_dev *pcdev,
 		ret = _pse_pi_delivery_power_sw_pw_ctrl(pcdev, i, &extack);
 		if (ret == -ERANGE)
 			prio_max = pcdev->pi[i].prio;
+		/* No event comes for this, so update the LEDs here */
+		if (!ret)
+			pse_led_update(pcdev, i);
 	}
 }
 
@@ -521,6 +531,8 @@ static int pse_disable_pi_pol(struct pse_controller_dev *pcdev, int id)
 	ret = _pse_pi_disable(pcdev, id);
 	if (ret)
 		notifs |= ETHTOOL_PSE_EVENT_SW_PW_CONTROL_ERROR;
+	else
+		pse_led_update(pcdev, id);
 
 	ntf.notifs = notifs;
 	ntf.id = id;
@@ -698,6 +710,679 @@ static int _pse_pi_delivery_power_sw_pw_ctrl(struct pse_controller_dev *pcdev,
 	return 0;
 }
 
+#if IS_ENABLED(CONFIG_PSE_LED_TRIGGERS)
+/**
+ * struct pse_pi_leds - LED state of a PSE PI
+ * @list: the LEDs that show this PI, struct pse_led_data
+ * @nr_delivering: number of LEDs in @list that show "delivering"
+ * @nr_enabled: number of LEDs in @list that show "enabled"
+ * @delivering: last delivering state read from the PI
+ * @enabled: last enabled state read from the PI
+ * @enabled_retry: the last read of @enabled failed, so the refresh
+ *		   reads it again
+ *
+ * All fields are changed under pcdev->lock.
+ */
+struct pse_pi_leds {
+	struct list_head list;
+	unsigned int nr_delivering;
+	unsigned int nr_enabled;
+	bool delivering;
+	bool enabled;
+	bool enabled_retry;
+};
+
+/**
+ * struct pse_led_data - an LED that uses the "pse" trigger
+ * @led_cdev: the LED
+ * @node: entry in pse_led_list
+ * @pi_node: entry in the LED list of the PI
+ * @pcdev: controller of the PI the LED shows, NULL if none
+ * @id: index of the PI the LED shows
+ * @np: PI node from the trigger-sources of the LED, or NULL. The LED
+ *	shows this PI while its controller is registered.
+ * @delivering: the LED is on while the PI delivers power
+ * @enabled: the LED is on while the PI is admin enabled
+ *
+ * Changed under pse_led_mutex. While the LED shows a PI, @pi_node,
+ * @delivering and @enabled are also changed under pcdev->lock.
+ */
+struct pse_led_data {
+	struct led_classdev *led_cdev;
+	struct list_head node;
+	struct list_head pi_node;
+	struct pse_controller_dev *pcdev;
+	unsigned int id;
+	struct device_node *np;
+	bool delivering;
+	bool enabled;
+};
+
+/* All LEDs that use the "pse" trigger. Nests outside pse_list_mutex. */
+static DEFINE_MUTEX(pse_led_mutex);
+static LIST_HEAD(pse_led_list);
+
+/**
+ * pse_pi_get_states - Read the delivering and enabled state of a PI
+ * @pcdev: PSE controller device
+ * @id: PI index
+ * @delivering: out, true if the PI delivers power. NULL to not read it.
+ * @enabled: out, true if the PI is admin enabled. Under software power
+ *	     control this is the state the core keeps, else the hardware
+ *	     state. NULL to not read it.
+ *
+ * Reading a state can be slow, so read only the ones asked for.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+static int pse_pi_get_states(struct pse_controller_dev *pcdev, int id,
+			     bool *delivering, bool *enabled)
+{
+	struct pse_admin_state admin_state = {};
+	struct pse_pw_status pw_status = {};
+	int ret;
+
+	lockdep_assert_held(&pcdev->lock);
+
+	if (delivering) {
+		ret = pcdev->ops->pi_get_pw_status(pcdev, id, &pw_status);
+		if (ret)
+			return ret;
+
+		*delivering = pw_status.c33_pw_status ==
+			      ETHTOOL_C33_PSE_PW_D_STATUS_DELIVERING ||
+			      pw_status.podl_pw_status ==
+			      ETHTOOL_PODL_PSE_PW_D_STATUS_DELIVERING;
+	}
+
+	if (!enabled)
+		return 0;
+
+	/* Under software power control, the hardware is off until a PD
+	 * is detected, so use the admin state the core keeps.
+	 */
+	if (pse_pw_d_is_sw_pw_control(pcdev, pcdev->pi[id].pw_d)) {
+		*enabled = pcdev->pi[id].admin_state_enabled;
+		return 0;
+	}
+
+	ret = pcdev->ops->pi_get_admin_state(pcdev, id, &admin_state);
+	if (ret)
+		return ret;
+
+	*enabled = admin_state.c33_admin_state ==
+		   ETHTOOL_C33_PSE_ADMIN_STATE_ENABLED ||
+		   admin_state.podl_admin_state ==
+		   ETHTOOL_PODL_PSE_ADMIN_STATE_ENABLED;
+
+	return 0;
+}
+
+static void pse_led_show(struct pse_led_data *d, struct pse_pi_leds *leds)
+{
+	bool on = (d->delivering && leds->delivering) ||
+		  (d->enabled && leds->enabled);
+
+	led_set_brightness(d->led_cdev, on ? LED_FULL : LED_OFF);
+}
+
+/* Store a new state of the PI and update its LEDs if it changed */
+static void pse_led_set_state(struct pse_pi_leds *leds, bool *state,
+			      bool new)
+{
+	struct pse_led_data *d;
+
+	if (*state == new)
+		return;
+
+	*state = new;
+	list_for_each_entry(d, &leds->list, pi_node)
+		pse_led_show(d, leds);
+}
+
+/* Read the "enabled" state of PI @id. After a failed read, the
+ * refresh tries again later, as nothing else reads it again.
+ */
+static int pse_led_read_enabled(struct pse_controller_dev *pcdev, int id,
+				bool *enabled)
+{
+	struct pse_pi_leds *leds = pcdev->pi[id].leds;
+	int ret;
+
+	ret = pse_pi_get_states(pcdev, id, NULL, enabled);
+	leds->enabled_retry = ret;
+	if (ret && !pcdev->unregistering)
+		queue_delayed_work(system_freezable_power_efficient_wq,
+				   &pcdev->led_work,
+				   msecs_to_jiffies(PSE_LED_RETRY_MS));
+
+	return ret;
+}
+
+/* Update the "enabled" LEDs of PI @id. Under software power control
+ * this reads no hardware.
+ */
+static void pse_led_update_enabled(struct pse_controller_dev *pcdev, int id)
+{
+	struct pse_pi_leds *leds = pcdev->pi[id].leds;
+	bool state;
+
+	lockdep_assert_held(&pcdev->lock);
+
+	/* No LED state for a PI that is not described */
+	if (leds && leds->nr_enabled &&
+	    !pse_led_read_enabled(pcdev, id, &state))
+		pse_led_set_state(leds, &leds->enabled, state);
+}
+
+/**
+ * pse_led_update - Update the LEDs of a PI
+ * @pcdev: PSE controller device
+ * @id: PI index
+ *
+ * Reads each state that an LED shows, and updates the LEDs if it
+ * changed. Each state is read on its own, so one failed read does not
+ * stop the other one.
+ */
+static void pse_led_update(struct pse_controller_dev *pcdev, int id)
+{
+	struct pse_pi_leds *leds = pcdev->pi[id].leds;
+	bool state;
+
+	lockdep_assert_held(&pcdev->lock);
+
+	if (leds && leds->nr_delivering &&
+	    !pse_pi_get_states(pcdev, id, &state, NULL))
+		pse_led_set_state(leds, &leds->delivering, state);
+
+	pse_led_update_enabled(pcdev, id);
+}
+
+/* An LED starts to show a state. Read it, as it is old if no other LED
+ * showed it.
+ */
+static void pse_led_add_state(struct pse_controller_dev *pcdev, int id,
+			      unsigned int *nr, bool *state,
+			      bool is_delivering)
+{
+	struct pse_pi_leds *leds = pcdev->pi[id].leds;
+	bool new;
+	int ret;
+
+	(*nr)++;
+	if (is_delivering)
+		ret = pse_pi_get_states(pcdev, id, &new, NULL);
+	else
+		ret = pse_led_read_enabled(pcdev, id, &new);
+	if (ret && *nr > 1)
+		return;
+
+	pse_led_set_state(leds, state, ret ? false : new);
+}
+
+/* Let LED @d show PI @id of @pcdev. Called with pse_led_mutex held. */
+static void pse_led_bind(struct pse_led_data *d,
+			 struct pse_controller_dev *pcdev, unsigned int id)
+{
+	struct pse_pi_leds *leds = pcdev->pi[id].leds;
+
+	mutex_lock(&pcdev->lock);
+	d->pcdev = pcdev;
+	d->id = id;
+	list_add_tail(&d->pi_node, &leds->list);
+	if (d->delivering)
+		pse_led_add_state(pcdev, id, &leds->nr_delivering,
+				  &leds->delivering, true);
+	if (d->enabled)
+		pse_led_add_state(pcdev, id, &leds->nr_enabled,
+				  &leds->enabled, false);
+	pse_led_show(d, leds);
+	/* Does not move a refresh that is already queued */
+	if (d->delivering && !pcdev->unregistering)
+		queue_delayed_work(system_freezable_power_efficient_wq,
+				   &pcdev->led_work,
+				   msecs_to_jiffies(PSE_LED_REFRESH_MS));
+	mutex_unlock(&pcdev->lock);
+}
+
+/* Stop LED @d from showing its PI. Called with pse_led_mutex held. */
+static void pse_led_unbind(struct pse_led_data *d)
+{
+	struct pse_controller_dev *pcdev = d->pcdev;
+	struct pse_pi_leds *leds = pcdev->pi[d->id].leds;
+
+	mutex_lock(&pcdev->lock);
+	list_del(&d->pi_node);
+	if (d->delivering)
+		leds->nr_delivering--;
+	if (d->enabled)
+		leds->nr_enabled--;
+	d->pcdev = NULL;
+	mutex_unlock(&pcdev->lock);
+}
+
+/* Bind LED @d to the PI of @d->np if its controller is registered.
+ * Called with pse_led_mutex held.
+ */
+static void pse_led_bind_np(struct pse_led_data *d)
+{
+	struct pse_controller_dev *pcdev, *found = NULL;
+	unsigned int i, id = 0;
+
+	mutex_lock(&pse_list_mutex);
+	list_for_each_entry(pcdev, &pse_controller_list, list) {
+		for (i = 0; i < pcdev->nr_lines; i++) {
+			if (pcdev->pi[i].leds && pcdev->pi[i].np == d->np) {
+				found = pcdev;
+				id = i;
+				goto out;
+			}
+		}
+	}
+out:
+	mutex_unlock(&pse_list_mutex);
+
+	/* Bind without pse_list_mutex, as it reads the hardware. The
+	 * controller stays, as pse_led_detach() waits for pse_led_mutex.
+	 */
+	if (found)
+		pse_led_bind(d, found, id);
+}
+
+/* A controller was registered. Bind the LEDs whose trigger-sources
+ * point to one of its PIs.
+ */
+static void pse_led_bind_pending(struct pse_controller_dev *pcdev)
+{
+	struct pse_led_data *d;
+	unsigned int i;
+
+	mutex_lock(&pse_led_mutex);
+	list_for_each_entry(d, &pse_led_list, node) {
+		if (!d->np || d->pcdev)
+			continue;
+
+		for (i = 0; i < pcdev->nr_lines; i++) {
+			if (pcdev->pi[i].leds && pcdev->pi[i].np == d->np) {
+				pse_led_bind(d, pcdev, i);
+				break;
+			}
+		}
+	}
+	mutex_unlock(&pse_led_mutex);
+}
+
+/* A controller goes away. Its LEDs stop showing its PIs and turn off.
+ * An LED from DT shows its PI again when the controller comes back.
+ */
+static void pse_led_detach(struct pse_controller_dev *pcdev)
+{
+	struct pse_led_data *d;
+
+	mutex_lock(&pse_led_mutex);
+	list_for_each_entry(d, &pse_led_list, node) {
+		if (d->pcdev != pcdev)
+			continue;
+
+		pse_led_unbind(d);
+		led_set_brightness(d->led_cdev, LED_OFF);
+	}
+	mutex_unlock(&pse_led_mutex);
+}
+
+/* Refresh the LED states of PI @i. Called with pcdev->lock held. */
+static int pse_led_refresh_pi(struct pse_controller_dev *pcdev,
+			      unsigned int i)
+{
+	struct pse_pi_leds *leds = pcdev->pi[i].leds;
+	bool state;
+	int ret;
+
+	if (leds->nr_delivering) {
+		ret = pse_pi_get_states(pcdev, i, &state, NULL);
+		if (ret)
+			return ret;
+		pse_led_set_state(leds, &leds->delivering, state);
+	}
+
+	if (leds->nr_enabled && leds->enabled_retry) {
+		ret = pse_pi_get_states(pcdev, i, NULL, &state);
+		if (ret)
+			return ret;
+		leds->enabled_retry = false;
+		pse_led_set_state(leds, &leds->enabled, state);
+	}
+
+	return 0;
+}
+
+/* Most drivers report no event when the power of a PI comes on. So while
+ * an LED shows "delivering", read it again every second. Also read
+ * "enabled" again after a failed read. Take the lock per PI, as reads
+ * can be slow.
+ */
+static void pse_led_refresh_worker(struct work_struct *work)
+{
+	struct pse_controller_dev *pcdev =
+		container_of(work, struct pse_controller_dev, led_work.work);
+	unsigned long start = jiffies, delay;
+	bool bound = false, failed = false;
+	unsigned int n;
+
+	for (n = 0; n < pcdev->nr_lines && !failed; n++) {
+		unsigned int i = (pcdev->led_next + n) % pcdev->nr_lines;
+		struct pse_pi_leds *leds;
+
+		mutex_lock(&pcdev->lock);
+		leds = pcdev->pi[i].leds;
+		if (leds && !pcdev->unregistering &&
+		    (leds->nr_delivering ||
+		     (leds->nr_enabled && leds->enabled_retry))) {
+			bound = true;
+			if (pse_led_refresh_pi(pcdev, i)) {
+				/* Start the next round after this PI, so
+				 * one bad PI does not block the others.
+				 */
+				pcdev->led_next = (i + 1) % pcdev->nr_lines;
+				failed = true;
+			}
+		}
+		mutex_unlock(&pcdev->lock);
+	}
+
+	/* Stop when no LED shows "delivering" and no "enabled" read waits
+	 * for a retry. Binding an LED or a failed read starts it again.
+	 */
+	if (!bound)
+		return;
+
+	/* A failed read can take long and fail again, for example while
+	 * the controller updates its firmware. So wait longer after it.
+	 * Else wait at least as long as this round took, so on a slow
+	 * controller with many PIs, at most half of the time goes to the
+	 * LEDs.
+	 */
+	if (failed)
+		delay = msecs_to_jiffies(PSE_LED_RETRY_MS);
+	else
+		delay = max(msecs_to_jiffies(PSE_LED_REFRESH_MS),
+			    jiffies - start);
+	mod_delayed_work(system_freezable_power_efficient_wq,
+			 &pcdev->led_work, delay);
+}
+
+static ssize_t pi_show(struct device *dev, struct device_attribute *attr,
+		       char *buf)
+{
+	struct pse_led_data *d = led_trigger_get_drvdata(dev);
+	ssize_t len;
+
+	mutex_lock(&pse_led_mutex);
+	if (d->pcdev)
+		len = sysfs_emit(buf, "%s:pi%u\n", dev_name(d->pcdev->dev),
+				 d->id);
+	else
+		len = sysfs_emit(buf, "\n");
+	mutex_unlock(&pse_led_mutex);
+
+	return len;
+}
+
+/* Find PI "<controller device name>:pi<index>". Called with
+ * pse_list_mutex held.
+ */
+static struct pse_controller_dev *pse_led_find_pi(char *name,
+						  unsigned int *id)
+{
+	struct pse_controller_dev *pcdev;
+	char *sep = strrchr(name, ':');
+
+	if (!sep || strncmp(sep, ":pi", 3) || kstrtouint(sep + 3, 10, id))
+		return NULL;
+	*sep = '\0';
+
+	list_for_each_entry(pcdev, &pse_controller_list, list) {
+		if (!strcmp(dev_name(pcdev->dev), name) &&
+		    *id < pcdev->nr_lines && pcdev->pi[*id].leds)
+			return pcdev;
+	}
+
+	return NULL;
+}
+
+static ssize_t pi_store(struct device *dev, struct device_attribute *attr,
+			const char *buf, size_t size)
+{
+	struct pse_led_data *d = led_trigger_get_drvdata(dev);
+	struct pse_controller_dev *pcdev = NULL;
+	unsigned int id;
+	char *buf_copy, *name;
+	int ret = size;
+
+	buf_copy = kstrndup(buf, size, GFP_KERNEL);
+	if (!buf_copy)
+		return -ENOMEM;
+	name = strim(buf_copy);
+
+	/* Keeps the controller until the LED is bound, as
+	 * pse_led_detach() waits for it
+	 */
+	mutex_lock(&pse_led_mutex);
+	if (*name) {
+		mutex_lock(&pse_list_mutex);
+		pcdev = pse_led_find_pi(name, &id);
+		mutex_unlock(&pse_list_mutex);
+		if (!pcdev) {
+			/* A wrong name changes nothing */
+			ret = -ENODEV;
+			goto unlock;
+		}
+	}
+
+	if (d->pcdev)
+		pse_led_unbind(d);
+	/* A PI set by hand replaces the one from DT */
+	of_node_put(d->np);
+	d->np = NULL;
+
+	if (pcdev)
+		pse_led_bind(d, pcdev, id);
+	else
+		led_set_brightness(d->led_cdev, LED_OFF);
+unlock:
+	mutex_unlock(&pse_led_mutex);
+
+	kfree(buf_copy);
+	return ret;
+}
+static DEVICE_ATTR_RW(pi);
+
+static ssize_t pse_led_mode_show(struct device *dev, char *buf,
+				 bool is_delivering)
+{
+	struct pse_led_data *d = led_trigger_get_drvdata(dev);
+	bool val;
+
+	mutex_lock(&pse_led_mutex);
+	val = is_delivering ? d->delivering : d->enabled;
+	mutex_unlock(&pse_led_mutex);
+
+	return sysfs_emit(buf, "%u\n", val);
+}
+
+static ssize_t pse_led_mode_store(struct device *dev, const char *buf,
+				  size_t size, bool is_delivering)
+{
+	struct pse_led_data *d = led_trigger_get_drvdata(dev);
+	struct pse_controller_dev *pcdev;
+	unsigned int id;
+	bool val;
+	int ret;
+
+	ret = kstrtobool(buf, &val);
+	if (ret)
+		return ret;
+
+	mutex_lock(&pse_led_mutex);
+	/* Unbind and bind again, so the counters and the LED follow */
+	pcdev = d->pcdev;
+	id = d->id;
+	if (pcdev)
+		pse_led_unbind(d);
+	if (is_delivering)
+		d->delivering = val;
+	else
+		d->enabled = val;
+	if (pcdev)
+		pse_led_bind(d, pcdev, id);
+	mutex_unlock(&pse_led_mutex);
+
+	return size;
+}
+
+static ssize_t delivering_show(struct device *dev,
+			       struct device_attribute *attr, char *buf)
+{
+	return pse_led_mode_show(dev, buf, true);
+}
+
+static ssize_t delivering_store(struct device *dev,
+				struct device_attribute *attr,
+				const char *buf, size_t size)
+{
+	return pse_led_mode_store(dev, buf, size, true);
+}
+static DEVICE_ATTR_RW(delivering);
+
+static ssize_t enabled_show(struct device *dev,
+			    struct device_attribute *attr, char *buf)
+{
+	return pse_led_mode_show(dev, buf, false);
+}
+
+static ssize_t enabled_store(struct device *dev,
+			     struct device_attribute *attr,
+			     const char *buf, size_t size)
+{
+	return pse_led_mode_store(dev, buf, size, false);
+}
+static DEVICE_ATTR_RW(enabled);
+
+static struct attribute *pse_led_trigger_attrs[] = {
+	&dev_attr_pi.attr,
+	&dev_attr_delivering.attr,
+	&dev_attr_enabled.attr,
+	NULL
+};
+ATTRIBUTE_GROUPS(pse_led_trigger);
+
+static int pse_led_activate(struct led_classdev *led_cdev)
+{
+	struct of_phandle_args args;
+	struct pse_led_data *d;
+
+	d = kzalloc_obj(*d);
+	if (!d)
+		return -ENOMEM;
+
+	d->led_cdev = led_cdev;
+	d->delivering = true;
+	/* A board can name the PI of the LED in DT */
+	if (!of_parse_phandle_with_optional_args(led_cdev->dev->of_node,
+						 "trigger-sources",
+						 "#trigger-source-cells", 0,
+						 &args))
+		d->np = args.np;
+	led_set_trigger_data(led_cdev, d);
+
+	mutex_lock(&pse_led_mutex);
+	list_add_tail(&d->node, &pse_led_list);
+	if (d->np)
+		pse_led_bind_np(d);
+	mutex_unlock(&pse_led_mutex);
+
+	return 0;
+}
+
+static void pse_led_deactivate(struct led_classdev *led_cdev)
+{
+	struct pse_led_data *d = led_get_trigger_data(led_cdev);
+
+	mutex_lock(&pse_led_mutex);
+	if (d->pcdev)
+		pse_led_unbind(d);
+	list_del(&d->node);
+	mutex_unlock(&pse_led_mutex);
+
+	of_node_put(d->np);
+	kfree(d);
+}
+
+static struct led_trigger pse_led_trigger = {
+	.name = "pse",
+	.activate = pse_led_activate,
+	.deactivate = pse_led_deactivate,
+	.groups = pse_led_trigger_groups,
+};
+
+static int __init pse_led_trigger_init(void)
+{
+	return led_trigger_register(&pse_led_trigger);
+}
+device_initcall(pse_led_trigger_init);
+
+/* Allocate the LED state of each described PI */
+static int pse_led_alloc(struct pse_controller_dev *pcdev)
+{
+	struct pse_pi_leds *leds;
+	int i;
+
+	for (i = 0; i < pcdev->nr_lines; i++) {
+		if (!pcdev->no_of_pse_pi && !pcdev->pi[i].np)
+			continue;
+
+		leds = devm_kzalloc(pcdev->dev, sizeof(*leds), GFP_KERNEL);
+		if (!leds)
+			return -ENOMEM;
+
+		INIT_LIST_HEAD(&leds->list);
+		pcdev->pi[i].leds = leds;
+	}
+
+	return 0;
+}
+
+/* Software power control has just started for some PIs. Their "enabled"
+ * LED must now show the admin state that the core keeps.
+ */
+static void pse_led_sync_sw_pw_control(struct pse_controller_dev *pcdev)
+{
+	int i;
+
+	/* Not registered yet, so no LED shows a PI */
+	if (!pcdev->pi)
+		return;
+
+	for (i = 0; i < pcdev->nr_lines; i++) {
+		mutex_lock(&pcdev->lock);
+		if (pse_pw_d_is_sw_pw_control(pcdev, pcdev->pi[i].pw_d))
+			pse_led_update(pcdev, i);
+		mutex_unlock(&pcdev->lock);
+	}
+}
+#else
+static void pse_led_update(struct pse_controller_dev *pcdev, int id) {}
+static void pse_led_refresh_worker(struct work_struct *work) {}
+static int pse_led_alloc(struct pse_controller_dev *pcdev) { return 0; }
+static void pse_led_bind_pending(struct pse_controller_dev *pcdev) {}
+static void pse_led_detach(struct pse_controller_dev *pcdev) {}
+static void pse_led_sync_sw_pw_control(struct pse_controller_dev *pcdev) {}
+static void pse_led_update_enabled(struct pse_controller_dev *pcdev,
+				   int id)
+{
+}
+#endif /* CONFIG_PSE_LED_TRIGGERS */
+
 static int pse_pi_enable(struct regulator_dev *rdev)
 {
 	struct pse_controller_dev *pcdev = rdev_get_drvdata(rdev);
@@ -726,6 +1411,7 @@ static int pse_pi_enable(struct regulator_dev *rdev)
 		}
 		if (!ret || ret == -ERANGE) {
 			pcdev->pi[id].admin_state_enabled = 1;
+			pse_led_update(pcdev, id);
 			ret = 0;
 		}
 		mutex_unlock(&pcdev->lock);
@@ -733,8 +1419,10 @@ static int pse_pi_enable(struct regulator_dev *rdev)
 	}
 
 	ret = ops->pi_enable(pcdev, id);
-	if (!ret)
+	if (!ret) {
 		pcdev->pi[id].admin_state_enabled = 1;
+		pse_led_update(pcdev, id);
+	}
 	mutex_unlock(&pcdev->lock);
 
 	return ret;
@@ -750,8 +1438,10 @@ static int pse_pi_disable(struct regulator_dev *rdev)
 	pi = &pcdev->pi[id];
 	mutex_lock(&pcdev->lock);
 	ret = _pse_pi_disable(pcdev, id);
-	if (!ret)
+	if (!ret) {
 		pi->admin_state_enabled = 0;
+		pse_led_update(pcdev, id);
+	}
 
 	mutex_unlock(&pcdev->lock);
 	return 0;
@@ -1134,6 +1824,7 @@ int pse_controller_register(struct pse_controller_dev *pcdev)
 		return ret;
 	}
 	INIT_WORK(&pcdev->ntf_work, pse_send_ntf_worker);
+	INIT_DELAYED_WORK(&pcdev->led_work, pse_led_refresh_worker);
 
 	if (!pcdev->ops->pi_get_admin_state ||
 	    !pcdev->ops->pi_get_pw_status) {
@@ -1174,6 +1865,13 @@ int pse_controller_register(struct pse_controller_dev *pcdev)
 			goto free_kfifo;
 	}
 
+	/* The PI regulator ops update the LEDs, so devres must free the LED
+	 * state after the regulators.
+	 */
+	ret = pse_led_alloc(pcdev);
+	if (ret)
+		goto free_kfifo;
+
 	/* Each regulator name len is pcdev dev name + 7 char +
 	 * int max digit number (10) + 1
 	 */
@@ -1209,6 +1907,9 @@ int pse_controller_register(struct pse_controller_dev *pcdev)
 	list_add(&pcdev->list, &pse_controller_list);
 	mutex_unlock(&pse_list_mutex);
 
+	/* An LED can only find the controller once it is in the list */
+	pse_led_bind_pending(pcdev);
+
 	if (pcdev->poll)
 		queue_delayed_work(system_freezable_power_efficient_wq,
 				   &pcdev->poll->work,
@@ -1247,6 +1948,9 @@ void pse_controller_unregister(struct pse_controller_dev *pcdev)
 	mutex_lock(&pse_list_mutex);
 	list_del(&pcdev->list);
 	mutex_unlock(&pse_list_mutex);
+	/* No LED can find the controller now, so none starts the refresh */
+	pse_led_detach(pcdev);
+	cancel_delayed_work_sync(&pcdev->led_work);
 	cancel_work_sync(&pcdev->ntf_work);
 	pse_flush_pw_ds(pcdev);
 	kfifo_free(&pcdev->ntf_fifo);
@@ -1396,6 +2100,9 @@ static void pse_handle_events(struct pse_controller_dev *pcdev,
 				notifs |= ETHTOOL_PSE_EVENT_SW_PW_CONTROL_ERROR;
 		}
 
+		/* After pse_set_config_isr(), which can switch the PI */
+		pse_led_update(pcdev, i);
+
 		dev_dbg(pcdev->dev,
 			"Sending PSE notification EVT 0x%lx\n", notifs);
 
@@ -1533,6 +2240,11 @@ int devm_pse_irq_helper(struct pse_controller_dev *pcdev, int irq,
 		return ret;
 	}
 
+	/* With the "disabled" strategy, the IRQ starts software power
+	 * control
+	 */
+	pse_led_sync_sw_pw_control(pcdev);
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(devm_pse_irq_helper);
@@ -1659,11 +2371,22 @@ pse_control_get_internal(struct pse_controller_dev *pcdev, unsigned int index,
 	 * aims to have the right value reported in the first is_enabled
 	 * call in case of control managed by software.
 	 */
+	mutex_lock(&pcdev->lock);
 	ret = pse_pi_is_hw_enabled(pcdev, index);
+	if (ret >= 0) {
+		pcdev->pi[index].admin_state_enabled = ret;
+		/* The "enabled" LED shows this value only under software
+		 * power control. Otherwise it reads the hardware, which did
+		 * not change here. This needs no read, which matters as
+		 * pse_list_mutex is held.
+		 */
+		if (pse_pw_d_is_sw_pw_control(pcdev, pcdev->pi[index].pw_d))
+			pse_led_update_enabled(pcdev, index);
+	}
+	mutex_unlock(&pcdev->lock);
 	if (ret < 0)
 		goto put_module;
 
-	pcdev->pi[index].admin_state_enabled = ret;
 	psec->ps = regulator_get_exclusive(pcdev->dev,
 					   rdev_get_name(pcdev->pi[index].rdev));
 	if (IS_ERR(psec->ps)) {
diff --git a/include/linux/pse-pd/pse.h b/include/linux/pse-pd/pse.h
index bd4451ea7e6f..af41346cb603 100644
--- a/include/linux/pse-pd/pse.h
+++ b/include/linux/pse-pd/pse.h
@@ -224,6 +224,7 @@ struct device_node;
 struct of_phandle_args;
 struct pse_control;
 struct pse_poll;
+struct pse_pi_leds;
 struct ethtool_pse_control_status;
 
 /* PSE PI pairset pinout can either be Alternative A or Alternative B */
@@ -261,6 +262,7 @@ struct pse_pi_pairset {
  *		     budget evaluation strategy.
  * @pw_allocated_mW: Power allocated to a PSE PI to manage power budget in
  *		     static budget evaluation strategy.
+ * @leds: LED state of the PI, only used by the PSE core
  */
 struct pse_pi {
 	struct pse_pi_pairset pairset[2];
@@ -272,6 +274,7 @@ struct pse_pi {
 	int prio;
 	bool isr_pd_detected;
 	int pw_allocated_mW;
+	struct pse_pi_leds *leds;
 };
 
 /**
@@ -305,10 +308,14 @@ struct pse_ntf {
  * @supp_budget_eval_strategies: budget evaluation strategies supported
  *				 by the PSE
  * @ntf_work: workqueue for PSE notification management
+ * @led_work: reads "delivering" again while an LED shows it, and
+ *	      "enabled" after a failed read, only used by the core
+ * @led_next: PI where the next @led_work round starts, only used by the
+ *	      core
  * @ntf_fifo: PSE notifications FIFO
  * @ntf_fifo_lock: protect @ntf_fifo writer
  * @unregistering: set under @lock when unregistering starts; the PSE
- *		   core switches no PI on after that
+ *		   core then switches no PI on and stops the LED refresh
  */
 struct pse_controller_dev {
 	const struct pse_controller_ops *ops;
@@ -327,6 +334,8 @@ struct pse_controller_dev {
 	unsigned int pis_prio_max;
 	u32 supp_budget_eval_strategies;
 	struct work_struct ntf_work;
+	struct delayed_work led_work;
+	unsigned int led_next;
 	DECLARE_KFIFO_PTR(ntf_fifo, struct pse_ntf);
 	spinlock_t ntf_fifo_lock; /* Protect @ntf_fifo writer */
 	bool unregistering;
-- 
2.43.0

