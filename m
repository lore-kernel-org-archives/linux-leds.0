Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155379;
	b=WfzUnZEzDgWyBVu4gmZ64X9/LQKnHQqABl0ZaDkb226TRXth+71U18jkS3uUgjGkObVB
	 hYvJokHyya3sVeSqBt6gLvOOgSRnfBSkSyqafMjcXYs0tjP3GjXWptBHNFnS97CK0ajg1
	 rH/e1E0icMTOOP6P1jtA+DTsHEW0t4V4XL6Pnl8ifrkJ+ocGgxv8j8QTEgfYRfn8Qa1rH
	 1EKQ4pRrMb1jBzIZuETS1sQ9a76ctKqUj0tMNEnjUicW2khcPGwbg2x1pHKK0bZsuwt46
	 RfxBp2KT2t6KPft9+lGo6d2UApip4nJvebvUUEQYrk8bU8LySV3Xpt8ODMFeJC6rHHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X83nb4iCEAyxXnpq+ioKy8xpMqVaE5j6anpmQXdHEZE=;
	b=411WMcbaBTBL0XrecmzQOztdMg6TiygBPNatEZEK/bu/zPLRxSobg5QKbt58Dc771Ryi
	 g3UMnpT98a6S0b+dw0u1nShEKz2kzUc3X7gwdqc5FMIEYg2MEFBeZAgaMJ7LGc1uxXSfk
	 10X3xnn4WrNvMJztGL+msPVFwBCKj422rArGn4doC6Sr/wUP9BE9ZzsZG9FOfiKBFcq/M
	 pXypv7fpvDC+j7UH6FpbEy5WoeNT9CxNuH5ZC6mHSGyeY8zlBmgkjlM46DqQqVscyh3U6
	 wBmJgSt01glH7idqFCRGnyH3A7sck66nVg1qmJEGiyESTB85oV+whP+dc11/a8WHC+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZbBJkjz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E6D606A329;
	Sun, 13 Dec 2026 09:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hZbBJkjz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E7A21F01562;
	Sun, 13 Dec 2026 09:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155378;
	bh=X83nb4iCEAyxXnpq+ioKy8xpMqVaE5j6anpmQXdHEZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hZbBJkjzlmc8Rm22mbwG3f9pLMgmp8rqSaA70gjC+GY4DJ/SRTQQLrnA2b8czkOX8
	 BKrzEEtHfVNPWiDX5kqL3aqLe+QI/quGPAZifs+d/qhV9Rlwfc8UYtUGd5xI7y8ndu
	 0TnxsSuGd9AwbVwv4IwK/WuQO3YTlgLowIn7vNog6nwJZxYW5ohbk/uK3iT2diweh7
	 FN3kgw9DWI5rfmbC+16feyon+12SRuE2SKneidrToLBqnWGlLVZG2JFpD7bmtpePno
	 9mFht4SDZJf92lgQhWrOIDGy/kok16UYv7L349NkomqvWnsyABKc33qbBD6OR3jQwq
	 stDWF5/PKiAXg==
Message-ID: <sashiko-outbox-266585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] media: mediatek: Add MT6983 raw camera capture
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-camera-v1-6-88d84cb310dc@yahoo.com>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
 <20261213-aries-camera-v1-6-88d84cb310dc@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:49:38 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] media: mtk-isp7: missing select VIDEO_V4L2_SUBDEV_API in
  Kconfig
- [Medium] media: mtk-isp7: writable subdev nodes allow format desync on
  streamon
- [Medium] media: mtk-isp7: stale format after link disable or bind
  failure
- [Medium] media: mediatek: IRQ completes vb2 buffer before
  camsv_start_streaming() fails
- [Medium] media: mediatek: camsv_set_fmt() mutates active sensor format
  before validation
- [Medium] media: mediatek: stale cam->format kept after camsv_unbind()
  or bind error
- [Medium] media: mediatek: camsv_remove() unregisters vdev before async
  notifier
- [Medium] media: mediatek: camsv_config() aligns CAMSV_IMGO_WIDTH to
  4-byte stride
- [Medium] media: mediatek: UAF and supplier-unbind race in
  mtk_seninf_get()
--

commit 2267fab37a68191caf5c00b4e1e0855103747d31
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

media: mediatek: Add MT6983 raw camera capture

This commit adds a raw camera capture driver for the MediaTek MT6983,
connecting the SENINF CSI-2 receiver to the CAMSV DMA engine.

> diff --git a/drivers/media/platform/mediatek/isp7/Kconfig b/drivers/media=
/platform/mediatek/isp7/Kconfig
> new file mode 100644
> index 0000000000000..f8c8670ae4157
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/isp7/Kconfig
> @@ -0,0 +1,14 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +config VIDEO_MEDIATEK_ISP7
> +	tristate "MediaTek ISP7 camera capture"
> +	depends on VIDEO_DEV && MEDIA_CONTROLLER && OF && PM
> +	depends on ARCH_MEDIATEK || COMPILE_TEST
> +	select V4L2_FWNODE
> +	select VIDEOBUF2_DMA_CONTIG
> +	select VIDEOBUF2_V4L2

[Severity: Medium]
Should VIDEO_MEDIATEK_ISP7 select VIDEO_V4L2_SUBDEV_API?

mtk-isp7-camsv.c unconditionally calls v4l2_subdev_enable_streams() and
v4l2_subdev_disable_streams(), which are only declared and built when
CONFIG_VIDEO_V4L2_SUBDEV_API is enabled.  Without selecting it, builds where
no other driver enables that promptless symbol fail to compile.

> diff --git a/drivers/media/platform/mediatek/isp7/mtk-isp7-camsv.c b/driv=
ers/media/platform/mediatek/isp7/mtk-isp7-camsv.c
> new file mode 100644
> index 0000000000000..41c258c5ecfeb
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/isp7/mtk-isp7-camsv.c

[ ... ]

> +static unsigned int camsv_raw10_line_bytes(unsigned int width)
> +{
> +	return ALIGN(width * 5 / 4, CAMSV_STRIDE_ALIGN);
> +}

[ ... ]

> +	writel(camsv_raw10_line_bytes(pix->width) - 1, base + CAMSV_IMGO_WIDTH);
> +	writel(pix->height - 1, base + CAMSV_IMGO_HEIGHT);
> +	writel(pix->bytesperline, base + CAMSV_IMGO_STRIDE);

[Severity: Medium]
Should CAMSV_IMGO_WIDTH be programmed with the exact packed RAW10 line width
(pix->width * 5 / 4) - 1 instead of the 4-byte-aligned stride?

camsv_fill_pix() accepts any width divisible by 4, so widths that are not a
multiple of 16 (such as 1928) produce packed lines whose byte length is not
4-byte aligned.  Rounding CAMSV_IMGO_WIDTH up adds 1 to 3 extra bytes per
line relative to CAMSV_TG_GRAB_WIDTH and CAMMUX_EXPECTED, which can cause
DMA line-size mismatches unless the hardware packer pads lines to 4 bytes
(or camsv_fill_pix() requires width % 16 =3D=3D 0).

[ ... ]

> +	spin_lock_irqsave(&cam->dma_lock, flags);
> +	cam->sequence =3D 0;
> +	cam->running =3D true;
> +	camsv_submit_locked(cam);
> +	spin_unlock_irqrestore(&cam->dma_lock, flags);
> +	writel(CAMSV_INT_MASK, cam->base + CAMSV_INT_ENABLE);
> +	enable_irq(cam->irq);
> +	writel(CAMSV_TG_VFDATA_ENABLE, cam->base + CAMSV_TG_VF_CON);
> +	writel(0, cam->base + CAMSV_TG_PATH_CFG);
> +	ret =3D v4l2_subdev_enable_streams(sensor, input->pad, BIT_ULL(0));

[Severity: Medium]
Can camsv_irq() complete a vb2 buffer before v4l2_subdev_enable_streams()
returns an error?

Because cam->running is set, the first buffer is submitted, and the IRQ is
enabled before v4l2_subdev_enable_streams() runs, a CAMSV_INT_IMGO_DONE
interrupt firing while the sensor stream-on is in progress will call
vb2_buffer_done() with VB2_BUF_STATE_DONE or VB2_BUF_STATE_ERROR and link
the buffer onto q->done_list.

If v4l2_subdev_enable_streams() then fails, vb2_start_streaming() hits
WARN_ON(!list_empty(&q->done_list)), and a subsequent VIDIOC_STREAMON retry
re-enqueues that buffer while it is still linked on q->done_list, corrupting
the list on the next completion.

[ ... ]

> +	if (state)
> +		v4l2_subdev_lock_state(state);
> +	ret =3D v4l2_subdev_call(input->sensor, pad, set_fmt, NULL, state, &fmt=
);
> +	if (state)
> +		v4l2_subdev_unlock_state(state);
> +	if (!active)
> +		__v4l2_subdev_state_free(state);
> +	return ret ? ret : camsv_fill_pix(pix, &fmt.format, pix->bytesperline);

[Severity: Medium]
Does camsv_set_fmt() leave the sensor active format out of sync with
cam->format when camsv_fill_pix() fails?

For VIDIOC_S_FMT, set_fmt is called with V4L2_SUBDEV_FORMAT_ACTIVE before
camsv_fill_pix() validates the resulting bus code and dimensions.  If a
sensor picks a mode rejected by camsv_fill_pix() (for example a width over
8192 or not divisible by 4), camsv_s_fmt() leaves cam->format unchanged
while the sensor stays on the new active format.  Validating with
V4L2_SUBDEV_FORMAT_TRY first would avoid mutating the sensor on error.

[ ... ]

> +	if (vb2_is_busy(&cam->queue))
> +		return -EBUSY;
> +	if (!(flags & MEDIA_LNK_FL_ENABLED))
> +		return 0;

[Severity: Medium]
Should disabling the active link clear cam->format, and should the format
and queue ioctls check that the link is enabled?

Right now, disabling the link via MEDIA_IOC_SETUP_LINK leaves cam->format
populated, and camsv_g_fmt(), camsv_enum_fmt(), camsv_set_fmt(),
camsv_enum_framesizes(), and camsv_queue_setup() do not check
MEDIA_LNK_FL_ENABLED.  After link disable, format queries and VIDIOC_REQBUFS
keep succeeding with stale format state and VIDIOC_S_FMT still mutates the
unlinked sensor until VIDIOC_STREAMON fails with -ENOLINK.

[ ... ]

> +	if (conn->index =3D=3D cam->input && !vb2_is_busy(&cam->queue)) {
> +		ret =3D camsv_sensor_format(input, &cam->format);
> +		flags =3D MEDIA_LNK_FL_ENABLED;
> +	}
> +	if (!ret)
> +		ret =3D media_create_pad_link(&sd->entity, pad, &cam->vdev.entity, 0, =
flags);
> +	if (ret)
> +		input->sensor =3D NULL;

[ ... ]

> +	mutex_lock(&cam->lock);
> +	if (conn->index =3D=3D cam->input && vb2_is_streaming(&cam->queue))
> +		vb2_streamoff(&cam->queue, cam->queue.type);
> +	input->sensor =3D NULL;
> +	input->link =3D NULL;
> +	mutex_unlock(&cam->lock);

[Severity: Medium]
Does camsv_unbind() (and the error path in camsv_bound()) leave stale data
in cam->format?

Neither path zeros cam->format when clearing input->sensor, while
camsv_g_fmt(), camsv_enum_fmt(), and camsv_queue_setup() check only
cam->format.  After a sensor unbinds or media_create_pad_link() fails,
userspace can still query the stale format and allocate buffers via
VIDIOC_REQBUFS; once buffers are allocated, vb2_is_busy() is true so a
rebinding sensor will skip format setup and leave its link disabled.

[ ... ]

> +static int camsv_complete(struct v4l2_async_notifier *notifier)
> +{
> +	struct mtk_camsv *cam =3D container_of(notifier, struct mtk_camsv, noti=
fier);
> +	int ret;
> +
> +	ret =3D v4l2_device_register_subdev_nodes(&cam->v4l2_dev);

[Severity: Medium]
Can userspace desynchronize the sensor active format from cam->format
through the writable /dev/v4l-subdevX nodes registered here?

This driver exposes a video-node-centric capture interface (without
V4L2_CAP_IO_MC) and configures CAMSV and SENINF from cam->format, yet
v4l2_device_register_subdev_nodes() allows userspace to change the active
sensor format directly via VIDIOC_SUBDEV_S_FMT.  camsv_start_streaming()
neither calls video_device_pipeline_start() nor validates the sensor active
format against cam->format, so capture can start with mismatched dimensions
or Bayer format.

Using v4l2_device_register_ro_subdev_nodes(), starting the media pipeline,
and validating the sensor format in camsv_start_streaming() would keep them
in sync.

[ ... ]

> +static void camsv_remove(struct platform_device *pdev)
> +{
> +	struct mtk_camsv *cam =3D platform_get_drvdata(pdev);
> +
> +	vb2_video_unregister_device(&cam->vdev);
> +	v4l2_async_nf_unregister(&cam->notifier);
> +	v4l2_async_nf_cleanup(&cam->notifier);

[Severity: Medium]
Can unregistering cam->vdev before cam->notifier crash in camsv_bound()
during device removal?

When no /dev/videoX fd is open, video_unregister_device() synchronously
unregisters cam->vdev.entity and clears its graph_obj.mdev while
cam->notifier is still active:

CPU0                              CPU1
camsv_remove()
  vb2_video_unregister_device()
    ...
      media_gobj_destroy()
        entity.graph_obj.mdev =3D NULL
                                  v4l2_async_register_subdev()
                                    camsv_bound()
                                      media_create_pad_link()
                                        media_gobj_create(NULL, ...)
                                          BUG_ON(!mdev)  <-- crash
  v4l2_async_nf_unregister()

Even with /dev/videoX open, a racing camsv_bound()/camsv_complete() can
still create links or register subdev nodes after vb2_queue_release().
Unregistering and cleaning up cam->notifier before
vb2_video_unregister_device() avoids both races.

> diff --git a/drivers/media/platform/mediatek/isp7/mtk-isp7-seninf.c b/dri=
vers/media/platform/mediatek/isp7/mtk-isp7-seninf.c
> new file mode 100644
> index 0000000000000..d007cc37b586b
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/isp7/mtk-isp7-seninf.c

[ ... ]

> +	seninf =3D platform_get_drvdata(pdev);
> +	if (!seninf || !device_link_add(consumer, &pdev->dev, DL_FLAG_AUTOREMOV=
E_CONSUMER))
> +		seninf =3D ERR_PTR(-EPROBE_DEFER);
> +	put_device(&pdev->dev);
> +	return seninf;

[Severity: Medium]
Can mtk_seninf_get() return a freed struct mtk_seninf if the SENINF device
unbinds concurrently?

platform_get_drvdata() is read without holding device_lock(&pdev->dev), and
device_unbind_cleanup() frees the devm-allocated struct mtk_seninf before
clearing driver_data.  device_link_add() also still returns a non-NULL link
when the supplier is unbinding (DL_DEV_UNBINDING) or unbound:

CPU0                              CPU1
__device_release_driver(seninf)
  device_links_busy() -> false
  links.status =3D DL_DEV_UNBINDING
  device_unbind_cleanup()
    devres_release_all()
      kfree(seninf)
                                  mtk_seninf_get()
                                    seninf =3D platform_get_drvdata(pdev)
                                    device_link_add(...) -> non-NULL
    dev_set_drvdata(dev, NULL)
                                  camsv_add_sensors()
                                    mtk_seninf_dev(seninf)
                                      <-- use-after-free

The same race triggers WARN_ON() in device_links_driver_cleanup() and
device_links_driver_bound().  In addition, pdev->dev.driver is never checked
against &mtk_seninf_driver.driver, so a DT endpoint pointing to another
bound platform device would cast its drvdata to struct mtk_seninf *.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-came=
ra-v1-0-88d84cb310dc@yahoo.com?part=3D6
