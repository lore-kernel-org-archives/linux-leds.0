Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437755;
	b=AWhQJ2zkMxEO6WMeOGbRCZgQ9zbb3QMWfTakDPu6+Ss+HsN/1VlvNcq5vASNM+ON1oiX
	 gQ0E3d6kkzmY9oA3ge+C/fdr18YYOE4B4dVz6GQwtBD27tI0JjohIE5CRT/Qo/r3qpTjZ
	 llh5j28qBEzeopJKLHoGvOtWfPPyZT/p0YWhgm61j2+2+V+zgTOPuWBAGVEnvbEVAsADs
	 8oS+oRNYW5dsz6+1BfQ2qQKlww2R7JcSxQIBR9BAPsEo9QzsjpoStqEH2ManpRdwdCxft
	 GfQDcMAtzM0KFWoWHAxgY691ziVwkj3ZWMSAUe1IG0asGLPsBzMHBRzAj7o43c07uHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4hz19BIHGxaMxtoZ3uAtTUE23ZhN/vd938nDmetmxWQ=;
	b=zTdb/e7g0eFplJRkVSS0MjO7C+dxFf2AEMkovc29cQY6JBlteWbcAABpCRiwCmaMcJZO
	 ExBlRnsKZehjYKnb+7XBY76XFBYExrlaWDy0v58217lzBMYQ/z0HDOEC9JEbHIF2uP5Ji
	 ahwhhCgTiH96+YDYLRQg38MkDBZF/TD9jOwBuJRmA6LBYauK3NTdDcHxcPjPYZCadT6Cy
	 paTr8R1FlWFWSm6nm++yrl1AjUSH80cYdDCVhkQGuJkGD5fiJJpyjtJjUSIB2LXe3TdEe
	 86XqHnmxS5Q3YadTyxynYg/zmXWV+08bux++AASrlM2RLygGS7P9JSRYGsHPnfkUCgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b="IDPMr/g0";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F79606A327
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 16:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F79606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=IDPMr/g0
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso20963155e9.3
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797437753; x=1798042553; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hz19BIHGxaMxtoZ3uAtTUE23ZhN/vd938nDmetmxWQ=;
        b=IDPMr/g0B8YYiLgDcKF+lRp56C6/mhwWlJ3r1ZnI7NvkJ822cjfgNkBGEmRiavgaCY
         SpeSQ1XqFldPXAJhfCcZsH0yH97o2huljtJvdOSREco/8yWaKyPN/8mVViq1HLgqTQW3
         CfvxXp1FVBblNDzUKqHPOeu+jGZl1SXX92/fHs6c4KOz6Yuw8d9HiT2ZYAu0nSJdiF76
         Bsnk2o4Wrk8zgY9mThZ68qZ/cCDRj1uLBVt1rZiDM2JU3xH00od2HU2fdds1COAjga/E
         e38xYARtuRzDteA7y2GsjNBxDk7onHoA3YRlblx7HEVdLj6Wl6bClCilqjB08p9AGn5F
         jXMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437753; x=1798042553;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hz19BIHGxaMxtoZ3uAtTUE23ZhN/vd938nDmetmxWQ=;
        b=zxYHHCKdC+kjAWHFGMTGKD+z4xFdNKXcQZqyl7kEzRtwqvnYxPRDkktI3JSdMqwZ7A
         1+ZEBYjBORO4itx1X2edFV7x5D+gU8I0fl7UC2+IQmcgBoQ8doeCaEksYoONc3sWDyQ9
         FCToKv6Tt6z49C6RV7Jt15m/K6EXn3lPZ4nGbu2TwCDPxEDtOGhJxnd0xXmup0PVcDJg
         0cO0vVnIA1saLbEXngfAad4jb8Hli1fywydd/vKWCL+7NhnefRSL08lx0aprQZ67HeFY
         GDne9GmJ93Z9xOaw9yZI8JCSJcT+hiWrizkU9aLCiCr9MeOTw4F8hxE692uAT5H08hB4
         btRg==
X-Forwarded-Encrypted: i=1; AL+hErF7P5H22Hp+Ogaf8qETLDUto7rTYBSGgIkHnsIAc3Ar2MK8Ggl5+lIPK52y6JRWpWrFP723FwCPmQJy@vger.kernel.org
X-Gm-Message-State: AB4q+uGNPGFvRukK6Yed7IFhSUWSM2cvQzHbhWMTUo5mYJHtPx3NpXyf
	5iuLBbgbH0PVwywI5IyfTG9tEOQhnF7g5R13YktpVDl1lhe+jdPlpmmPKgChVRzkXY4=
X-Gm-Gg: AZFdTZe3VxxetA1H0YCCxMGI4nvxveMeEYTRKSkMwB2+2/Q0axu8/N48IGvBFC+J/bE
	p7B9SN1lMRFYjyfwYgiGEHi3lWpKWhiZ9/9eaGPdC91J6eE8XYBL+DRlIz3mzw+lxwDFW4rqaz1
	dSc+0hCIj9HNYGz6h0+R1DdgnN5Hw2xqD5a600rgbsIwoku80RQ+xW9Hsk9+tTWvXwZbmrKP3qO
	C9Uu01xlWSME7AmER2w22jRDblHQXTqK15yOYzePnq1BXKGkLSeaUAoDXy0tD/3PXqdoVS9Cdqa
	7xQcM5lZ9X/+d62IQHzHYBiEkwEKyrtFCLU5nAQ7asOO+W8kQh0xfmmmwSixcq+wcTp/Mt7uFKb
	/6a9hqiMrAVS8wit6SOrojb2//bi2wgwAWnNtZU1+aGPEUMECF9wpgdYNRMVrC5RM28bMZUne0L
	BvVklr1LJWGTnoGfgVigdvfSdS2wOSjxZF1V1fpii89VahDMaz+SqemOfiszmuM2/XzzLhCeZY1
	PGf2SQsx4Tf5UT5X0hv5ULCBjygVDF6uILEoz9AoyBQKdyXBnKBceGhxrG6bjeewnw3a4KtKuQl
	ieWVFfPJ8CN/+JPz4Obn2C1NxImgLWCHy6xRgP8EQ74AQXbBJcXKgRvmB7uxPyzj8R4LJ2xHtQ=
	=
X-Received: by 2002:a05:600c:3e05:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bd93ffd18emr42589175e9.33.1797437752710;
        Wed, 16 Dec 2026 08:15:52 -0800 (PST)
Received: from box-zli (78-199-60-143.subs.proxad.net. [78.199.60.143])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm1466995e9.1.2026.12.16.08.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:52 -0800 (PST)
From: Zixun LI <admin@hifiphile.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
Date: Wed, 16 Dec 2026 17:15:50 +0100
Message-ID: <20261216161551.1120431-1-admin@hifiphile.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121639-surrender-nimbly-dc51@gregkh>
References: <2026121639-surrender-nimbly-dc51@gregkh>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2026 at 08:45:16AM +0100, Greg Kroah-Hartman wrote:
> Is this a new bug, or has this always been this way?

It has been this way since v4.2, with commit 5235552273e6
("tty/vt/keyboard: define LED triggers for VT LED states"). Before it,
kbd_start() injected the VT state into the keyboard being started only.
That commit routed it through the kbd-* LED triggers, which set the LEDs
of every keyboard. It has been reported to distributions, for example
Ubuntu LP #1845214 (2019), but I found no upstream report.

> How does this work properly under x.org?  Odds are someone would have
> seen this by now here, right?  What is different to cause this?

It doesn't work under X.org either; the test below covers both this and
the latest kernel. The X server, like the Wayland compositors, writes a
keyboard's LEDs only when its own lock state changes, so nothing puts
them back. The Ubuntu reporter above saw it under both Xorg and a
Wayland greeter.

It goes mostly unnoticed because it needs two things at once: a lock
state in the session that differs from the VT's (NumLock is off on the
VT by default, and most sessions leave it off), and a keyboard being
connected or ungrabbed while it is on. Then the LED is just wrong until
the next toggle, which looks like flaky hardware. On our production PCs
it happens all the time: NumLock is on in the session, a remote desktop
tool creates a uinput keyboard per connection, and the barcode scanner
application grabs and releases the scanner.

> That's a very old kernel, can you test the latest version?

Done, on d74658b96e25 (v7.4-rc7 + merges from yesterday) in QEMU. The
test uses only uinput keyboards A, B and C. It sets A's NumLock LED on
while the VT's NumLock is off, as a display server would, and reads
A's LED after each step:

  B grabbed (control)     on
  grab of B released      off
  keyboard C connected    off

The results are the same when Xorg 21.1.26 (xf86-input-libinput) drives
A with NumLock on in X (A configured statically, so X didn't add C
itself; X's own NumLock stays on throughout). With the VT's NumLock on
and A's LED off, the results are reversed.

> Still, testing the latest would be good.  That way you can send a patch
> to resolve this issue on that tree if it is still present there.

Patch follows. It makes kbd_start() set only the LEDs whose class device
belongs to the keyboard being started, which is what it did before
v4.2. Its test results are in the patch.

It walks the triggers' LED lists from keyboard.c, as led_trigger_event()
does. If the LED maintainers would rather not have that outside
drivers/leds, a small led_trigger_event() variant that takes a parent
device would do the same; I've added them to Cc.

The test program is below (run as root; "vt-on" as its argument sets
the VT NumLock on first).

thanks,
Zixun

---8<--- kbdled_test.c ---8<---
// kbdled_test: show that kbd_start() rewrites the lock LEDs of every keyboard.
//
// Uses only uinput keyboards, so it touches no real device state except that
// real keyboards also get the VT's LED state pushed (the bug under test).
//
// Keyboard A's NumLock LED is set to the opposite of the foreground VT's
// (as a display server would), something is done on another keyboard, and
// A's LED is read back (EVIOCGLED), with the EV_LED events A's driver
// (uinput) received:
//   control: grab keyboard B (EVIOCGRAB 1), no release
//   case 1:  release the grab of B; B itself should get the VT state
//   case 2:  connect a new keyboard C; C itself should get the VT state
//   case 4:  toggle the VT NumLock (KDSKBLED); A and C must follow
// Argument "vt-on" first sets the VT NumLock on, so that case 2 also checks
// that C was set (a new uinput keyboard starts with its LEDs off).
// Case 4 briefly changes the VT LED state; on a machine in use, every
// keyboard's LEDs follow it for 0.2 s.
//
// Built static so it can also be /init of an initramfs (then it mounts
// devtmpfs/sysfs, prints the kernel version, and powers the VM off).
#define _GNU_SOURCE
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <linux/input.h>
#include <linux/kd.h>
#include <linux/uinput.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/utsname.h>
#include <unistd.h>

static int failed;

static void die(const char *what)
{
	printf("ERROR: %s: %s\n", what, strerror(errno));
	exit(2);
}

struct kbd {
	char name[32];
	int ufd;          /* uinput side: receives the EV_LED events */
	char node[64];    /* /dev/input/eventN */
};

static void make_kbd(struct kbd *k, const char *name)
{
	struct uinput_setup us = { 0 };
	char sys[64], path[160];
	int i;

	snprintf(k->name, sizeof(k->name), "%s", name);
	k->ufd = open("/dev/uinput", O_RDWR | O_NONBLOCK);
	if (k->ufd < 0)
		die("open /dev/uinput");
	ioctl(k->ufd, UI_SET_EVBIT, EV_KEY);
	ioctl(k->ufd, UI_SET_EVBIT, EV_LED);
	for (i = KEY_ESC; i <= KEY_KPDOT; i++)
		ioctl(k->ufd, UI_SET_KEYBIT, i);
	ioctl(k->ufd, UI_SET_LEDBIT, LED_NUML);
	ioctl(k->ufd, UI_SET_LEDBIT, LED_CAPSL);
	ioctl(k->ufd, UI_SET_LEDBIT, LED_SCROLLL);
	us.id.bustype = BUS_VIRTUAL;
	us.id.vendor = 0x1234;
	us.id.product = 0x5678;
	snprintf(us.name, sizeof(us.name), "kbdled-test %s", name);
	if (ioctl(k->ufd, UI_DEV_SETUP, &us) < 0 || ioctl(k->ufd, UI_DEV_CREATE) < 0)
		die("create uinput keyboard");
	if (ioctl(k->ufd, UI_GET_SYSNAME(sizeof(sys)), sys) < 0)
		die("UI_GET_SYSNAME");
	snprintf(path, sizeof(path), "/sys/devices/virtual/input/%s", sys);
	for (i = 0; i < 200; i++) {   /* up to 2 s for the event node */
		DIR *d = opendir(path);
		struct dirent *e;
		k->node[0] = 0;
		while (d && (e = readdir(d)))
			if (!strncmp(e->d_name, "event", 5))
				snprintf(k->node, sizeof(k->node), "/dev/input/%s", e->d_name);
		if (d)
			closedir(d);
		if (k->node[0] && access(k->node, R_OK | W_OK) == 0)
			break;
		usleep(10000);
	}
	if (!k->node[0])
		die("find event node");
	usleep(100000);
}

static int numl(struct kbd *k)
{
	unsigned long bits[1] = { 0 };
	int fd = open(k->node, O_RDONLY);

	if (fd < 0 || ioctl(fd, EVIOCGLED(sizeof(bits)), bits) < 0)
		die("EVIOCGLED");
	close(fd);
	return !!(bits[0] & (1UL << LED_NUML));
}

/* EV_LED/LED_NUML events the driver of k received since the last call */
static void drain(struct kbd *k, char *out, size_t n)
{
	struct input_event ev;
	size_t len = 0;

	out[0] = 0;
	while (read(k->ufd, &ev, sizeof(ev)) == sizeof(ev))
		if (ev.type == EV_LED && ev.code == LED_NUML)
			len += snprintf(out + len, n - len, " %d", ev.value);
	if (!out[0])
		snprintf(out, n, " none");
}

static void set_numl(struct kbd *k, int on)   /* what a compositor does */
{
	struct input_event ev[2] = { 0 };
	int fd = open(k->node, O_WRONLY);
	char junk[64];

	ev[0].type = EV_LED; ev[0].code = LED_NUML; ev[0].value = on;
	ev[1].type = EV_SYN; ev[1].code = SYN_REPORT;
	if (fd < 0 || write(fd, ev, sizeof(ev)) != sizeof(ev))
		die("write EV_LED");
	close(fd);
	usleep(50000);
	drain(k, junk, sizeof(junk));
}

static int vt_numl(void)
{
	char leds = 0;
	int fd = open("/dev/tty0", O_RDONLY);

	if (fd < 0 || ioctl(fd, KDGETLED, &leds) < 0)
		die("KDGETLED on /dev/tty0");
	close(fd);
	return !!(leds & LED_NUM);
}

static int a_rewritten, own_not_synced;

/* A must keep its LED; "own" (the keyboard that was started) should get the VT state */
static void report(const char *what, struct kbd *a, int want, struct kbd *own, int vt)
{
	char evs[64];
	int now;

	usleep(100000);
	now = numl(a);
	drain(a, evs, sizeof(evs));
	printf("  %-34s A's LED %s (EV_LED NUML received:%s) %s", what,
	       now ? "ON " : "OFF", evs,
	       now == want ? "kept" : "REWRITTEN to the VT state");
	if (now != want)
		a_rewritten = 1;
	if (own) {
		int o = numl(own);
		printf("; %s's own LED %s%s", own->name, o ? "ON" : "OFF",
		       o == vt ? " (= VT)" : " (not resynced)");
		if (o != vt)
			own_not_synced = 1;
	}
	printf("\n");
}

int main(int argc, char **argv)
{
	struct kbd a, b, c;
	struct utsname u;
	int vt, want, gfd, pid1 = getpid() == 1;

	setvbuf(stdout, NULL, _IONBF, 0);
	if (pid1) {
		mount("devtmpfs", "/dev", "devtmpfs", 0, NULL);
		mount("sysfs", "/sys", "sysfs", 0, NULL);
		mount("proc", "/proc", "proc", 0, NULL);
	}
	uname(&u);
	printf("kbdled_test on %s %s\n", u.release, u.version);

	if ((argc > 1 && !strcmp(argv[1], "vt-on")) ||
	    (pid1 && strstr(getenv("KBDLED") ?: "", "vt-on"))) {
		int fd = open("/dev/tty0", O_RDWR);
		/* current and default flags: NumLock on */
		if (fd < 0 || ioctl(fd, KDSKBLED, 0x22) < 0)
			die("KDSKBLED on /dev/tty0");
		close(fd);
		usleep(200000);
	}
	vt = vt_numl();
	want = !vt;
	printf("  foreground VT NumLock: %s; A is set to %s before each case\n",
	       vt ? "ON" : "OFF", want ? "ON" : "OFF");

	make_kbd(&a, "A");
	make_kbd(&b, "B");
	{
		char p[128], t[512] = "";
		FILE *f;
		snprintf(p, sizeof(p), "/sys/class/input/%s/device", strrchr(a.node, '/') + 1);
		DIR *d = opendir(p);
		struct dirent *e;
		while (d && (e = readdir(d)))
			if (strstr(e->d_name, "::numlock")) {
				snprintf(p, sizeof(p), "/sys/class/input/%s/device/%s/trigger",
					 strrchr(a.node, '/') + 1, e->d_name);
				if ((f = fopen(p, "r"))) {
					if (!fgets(t, sizeof(t), f))
						t[0] = 0;
					fclose(f);
				}
			}
		if (d)
			closedir(d);
		char *s = strchr(t, '['), *x = s ? strchr(s, ']') : NULL;
		if (x)
			*++x = 0;
		printf("  A's numlock LED trigger: %s\n", s ? s : "(no input-leds LED)");
	}

	set_numl(&a, want);
	set_numl(&b, want);
	gfd = open(b.node, O_RDONLY);
	if (gfd < 0 || ioctl(gfd, EVIOCGRAB, 1) < 0)
		die("grab B");
	report("control: B grabbed, not released:", &a, want, NULL, vt);
	if (ioctl(gfd, EVIOCGRAB, 0) < 0)
		die("release B");
	report("case 1: grab of B released:", &a, want, &b, vt);
	close(gfd);

	set_numl(&a, want);
	make_kbd(&c, "C");
	report("case 2: keyboard C connected:", &a, want, &c, vt);

	{	/* the VT's own changes must still reach every keyboard */
		char fl;
		int fd = open("/dev/tty0", O_RDWR), now;
		if (fd < 0 || ioctl(fd, KDGKBLED, &fl) < 0)
			die("KDGKBLED");
		ioctl(fd, KDSKBLED, (fl & 0xf0) | ((fl ^ LED_NUM) & 0x0f));
		usleep(200000);
		now = numl(&a);
		printf("  %-34s A %s, C %s (VT NumLock now %s)\n", "case 4: VT NumLock toggled:",
		       now ? "ON" : "OFF", numl(&c) ? "ON" : "OFF", vt_numl() ? "ON" : "OFF");
		if (now != vt_numl() || numl(&c) != vt_numl())
			own_not_synced = 1;
		ioctl(fd, KDSKBLED, fl);   /* restore */
		close(fd);
		usleep(200000);
	}
	printf("result: %s%s\n",
	       a_rewritten ? "BUG PRESENT: A's LED rewritten by events on other keyboards"
			   : "fixed: A's LED kept",
	       own_not_synced ? "; a started keyboard was NOT resynced, or a VT change did not propagate" : "");
	failed = a_rewritten || own_not_synced;
	if (pid1) {
		sync();
		reboot(RB_POWER_OFF);
	}
	return failed;
}
