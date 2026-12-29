Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574680;
	b=ttDmfTuSqnMTNfr+gRyUYd/imvPPG+O9AIdwQ2FgI/73f5u8vRwy++58FgparomO9DMX
	 y3w4KY/oJQ6hGY7qLCMGgp0HGR9xkZifQhuFGCPPx7zdz0Kc/n5aK/yKYGHdA5heoOo4F
	 Fb6eolCFD+/OjF4UrnrEDubo0v3ztKcXzLdQG8iuJN0Pn1kyWK4VjCo4wT3kIqvBp1P47
	 5iMWXRdYWpP5Mn4e+oJsUk0QUEC8mPj1wWIZSaxn93T9F9ixbHlR7ZA8wNJ5ZoJHiansk
	 7IrTyuRyyHmoiJkmjexbGvdhcHZxk2+NtRFGpOXUYssfaZC6drq3b5m6wL+J1lz5mUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=suWUQruBnZkp9PeX/NFEGOeo4GvcCbdKVEQ3VGeQf1M=;
	b=nq407/tPaMPFHx3AMm8TnJi5ZJvCHvSxJlf2K7bF1dkqSawJ+gTH6f2KThCuXyd7SJbv
	 cZDpoSyI0AdBV1B/D7VMJU9oqqMB5kwth7F9zBTYxfgIrwMUszF9lgKz1lzoAkYuHQhxr
	 da7kPtm20czf8E+9bcsec+cnml3mfGygWFWPGtt9hlsuOJiAgVTryElwHgn9+jFsyM6fB
	 jtB/I8sk/8ABPlwP4JPqSIgpgAg/OqQ0vHm174A7BWGFeO7ejDe56MkgB7Fkz0DmYsRXN
	 2U4TTwvjDa3kRRQtnHv1keAnaPAYJlDep+ahJTglEkUZVUn8GzFCMItOO8bnTt8W4eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gHao6yHq;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBABB606A683
	for <linux-nilfs@vger.kernel.org>; Tue, 29 Dec 2026 20:04:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBABB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gHao6yHq
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b91ed58f1fso53179807b3.2
        for <linux-nilfs@vger.kernel.org>; Tue, 29 Dec 2026 12:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798574679; x=1799179479; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=suWUQruBnZkp9PeX/NFEGOeo4GvcCbdKVEQ3VGeQf1M=;
        b=gHao6yHqLvA8FGR5LSexiG3uvFTa6Pz/CXDxjsVgYYnhkvNbeOP8wTfbvmVQzYpcfH
         LfvyMYuhCdkcWeQwKUA6iZWcJRvFSbsFHRhyOn/oVCZEDW7N6Or7dXx0Q78/WZ7em76g
         0uhaK8+qTCfljEd4DGXix6Wa4TzNov1wi6mRPXLZHygfT0SO/g4DHXdZ7jpEKUFktGIA
         VTfqtZXC9gnYP2gD1YDOdC1gPCqo77agw92h2CPfESfH1vKV/y0mntO95fMgk1so0k0P
         p7rf2RwzWVkBR7sAC9Y8mPa6VEawNG7drUC8pbGiIBk5Ctt5c2DWPRGqRtHm3tjeapzT
         zXUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574679; x=1799179479;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=suWUQruBnZkp9PeX/NFEGOeo4GvcCbdKVEQ3VGeQf1M=;
        b=vtQmZN9vZyMc1bACX4So8QVPzfsVY62i9Nb8opagT0f7cTCSGkbg74aUnkamaULdso
         yUOf5gbZ1555DcbeNIz7YAXI53brOK0GvbWv6EHO4vF+A5nViS/HsX9VFwd1HpyN5ErZ
         X+HaKDgLKTCVE7tGYmKwiLpKX8xnlhxshqP3vxVIFJXzDf1V4wsTnqEeUVyLTXNKrp1G
         r+RvyDU5feghhE1eQrRw0JUXSVX+FrxKbufB8K4P6X96kDKEAggSKp9X1VvPcm5VSLm/
         qqSM3Z/CrqMxBL+pXq3gkuAUWaWLUCT+4OWchxYef50iuobDUBmUtfgjuxrtmk3ZgmRC
         hwIg==
X-Gm-Message-State: AB4q+uGsI3FO7ZuQfWrVRE/rBwHP6yh3tqN4vCQNYdciIVuB0BuVDQIk
	hotMnBWFJrvlc+/R/qA5aRX29W+AEIIGZL4WZgB8uUBpbi6U9D96mUgEU2jfGPpujqc=
X-Gm-Gg: AZFdTZeUuDGLpPnapmL86AfyABlOegmC/AkoSB0HmuPYXjyOF2kl1jHN5vERL1Rsoms
	s8G6jLgr3FeVqLtTs8qC4qavucMI8Hy32gzqLbB2vs3C9KngIhyw1zNRkBCHPnOJAW6fGe2v38x
	thzlu/B/x8tzjTH3C6FI667rSrMRWI0tCZ8h54R5LIleFVFDPr/OEgaw9CkIecnErUTqIrsl9cq
	Hrgzyg9OX8mnq8pokCdvvA8yFo5HfM1LdOZY4eWpCQ0NATegLknv4LqO9JHzMQ4RCrYIS/y0lAM
	iQiUP1IfJMNXI4/Zii1puhmoeNMCgP9a50BywaOIPxTp7u2XQ7N7qK6T6AN142Oi0WmvOfFdazn
	Xrww970ObCrymHBFL0a+0AOexLbEEKn95J7Gys+W9iZebvzjc/0vNVRD2yyBKHpM8pE+ls0bAq1
	HKNgceuLPUG7npeNXocgRsDd0B3vjGba/QJZPdbhKTbY2eAiEiDxZwvLVRgNxSCsasEHbgSVhU5
	qUgaDX3UvCCY3nRv2TgG4zlJpWIoighR9ZfNWDqSL15Uww+x2DU7DDVOXKKQBXfSeYRES2d4tW3
	zOzkfkX+GaCH2SMOlitT5+yEo+vABU7L3Hd/+6tGMqEpLXpXylb6TMNOgmGuHMNX9QUfdSo7ekq
	bFMFPyma8N2NJ+oKAnwYij3Nby5Hpzn4CkRuyELbvYavnFdolYOaDQw7kPUWa8v/gsHa+YLlu09
	5ORZeeyO0Uk8wGamUcFaMlh8mpowMw32tBVke8DzTnvw==
X-Received: by 2002:a05:690c:e193:10b0:8b9:2229:f2ce with SMTP id 00721157ae682-8b92229f54amr51574037b3.13.1798574678699;
        Tue, 29 Dec 2026 12:04:38 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:dd81:e679:235c:5c81? ([2600:1700:6476:1430:dd81:e679:235c:5c81])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8fb6befadsm125722917b3.27.2026.12.29.12.04.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:04:38 -0800 (PST)
Message-ID: <129eaf43679fb19d067110b6379c15e1bed5ed7d.camel@dubeyko.com>
Subject: Re: [BUG] nilfs2: MAP_SHARED stores lost after msync()/fsync(),
 still in v7.4 and mainline
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: "wangjianjian (C)" <wangjianjian3@huawei.com>, Ryusuke Konishi	
 <konishi.ryusuke@gmail.com>, "Pierre Gronau ndaal.eu"
 <pierre.gronau@ndaal.eu>
Cc: linux-nilfs@vger.kernel.org
Date: Tue, 29 Dec 2026 12:04:37 -0800
In-Reply-To: <b5a7f0af-9e95-4330-a2be-153a43bd59db@huawei.com>
References: <8507802D-9D0E-478E-A925-7BE52BD75E5D@ndaal.eu>
	 <CAKFNMo=iq4xtKO9CUwXPC0YWmnSJt7U+UF-NjiZFhB38cosyWQ@mail.gmail.com>
	 <b5a7f0af-9e95-4330-a2be-153a43bd59db@huawei.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-29 at 20:44 +0800, wangjianjian (C) wrote:
> Hi Pierre,
>=20
> As far as my understanding,=C2=A0 I think your analysis is right:
>=20
> 1.=C2=A0 mpage_read_folio() will try its best to use page read so that no=
=20
> buffer heads attached and
>=20
> mark page as mappedtodisk.
>=20
> 2. For the lost particular page, the first page fault,=20
> nilfs_page_mkwrite() takes mappedtodisk
>=20
> shortcut and set page to dirty. nilfs_dirty_folio() takes no buffer
> head=20
> path and set folio as dirty
>=20
> and add file to nilfs dirty list.
>=20
> 3. msync() will wakeup log writer and
> nilfs_lookup_dirty_data_buffers()=20
> will create buffer heads for
>=20
> folio if it doesn't have but don't set buffer head state correctly
> per=20
> folio's state.
>=20
> 4. If write the folio again, trigger the second page fault,=20
> nilfs_page_mkwrite() still takes mappedtodisk
>=20
> path and set page to dirty. but at this time, nilfs_dirty_folio()
> takes=20
> the buffer head path and since buffer head's
>=20
> state is not right(!dirty and !mapped), then nr_dirty =3D=3D 0, so this
> file=20
> won't add to dirty list, then the second mmap
>=20
> write lost.

I agree with the analysis, and I can reproduce the issue. I wrote
a test program following Pierre's description and ran it in a
KASAN/lockdep VM on 204d9a62039b (the 7.5 merge window base):

  one msync() in the middle            lost data in 3 of 3 runs
  no msync() in the middle             lost data in 0 of 3 runs
  ext4, one msync() in the middle      lost data in 0 of 2 runs

The page cache is correct before the unmount. After the remount, the
count is 50000, and the rest of the page that was being filled at
the first msync() is missing, exactly as Pierre described.

Only one small correction to step 3. create_empty_buffers() copies
the dirty and uptodate state of the folio to the new buffers. So,
the first store is written correctly. The problem is that the
buffers are never mapped, because nothing in the nilfs2 log writer
sets BH_Mapped. After the log write, they are clean and unmapped,
and nilfs_dirty_folio() skips them on the next store. Also,
mpage_read_folio() sets mappedtodisk only if the folio has no holes.

>=20
> Since mpage_read_folio() will always set folio as mappedtodisk(if all
> blocks are contiguous) and log writer always try
>=20
> to create buffer heads for folio, and consider the iomap conversion,=20
> nilfs will finally convert to use it, I think we can just
>=20
> delete the mappedtodisk shortcut in nilfs_page_mkwrite():
>=20
> diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
> index cce9bd98cc84..cffa7c8453a8 100644
> --- a/fs/nilfs2/file.c
> +++ b/fs/nilfs2/file.c
> @@ -80,9 +80,6 @@ static vm_fault_t nilfs_page_mkwrite(struct
> vm_fault *vmf)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * check to see if =
the folio is mapped already (no holes)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (folio_test_mappedtodisk(folio))
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 goto mapped;
> -
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 head =3D folio_buffers(f=
olio);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (head) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 int fully_mapped =3D 1;
>=20
> By this way, nilfs_page_mkwrite() can ensure folio has buffer heads=20
> attached, although this may have some performance penalty.

This change fixes the issue: no data was lost in 5 of 5 runs. But
the performance penalty is not small. Every first write fault on a
folio that was read by mpage_read_folio() now starts a transaction
and goes through block_page_mkwrite() and nilfs_get_block() for every
block. I measured one store per page into a 512 MiB file that was
just read from disk (5 runs each, KASAN kernel, so the absolute
numbers are high):

  204d9a62039b                       222 - 224 ms
  without the mappedtodisk shortcut  2558 - 2856 ms
  with the change below              224 - 226 ms

I think we don't need to remove the shortcut completely. The
problem exists only if the folio already has buffers, and in this
case nilfs_page_mkwrite() can simply check the buffers instead of
the mappedtodisk flag. If the folio has no buffers,
nilfs_dirty_folio() takes the path without buffer heads and
handles it correctly. So, the shortcut can stay for this case:

--- a/fs/nilfs2/file.c
+++ b/fs/nilfs2/file.c
@@ -78,11 +78,11 @@ static vm_fault_t nilfs_page_mkwrite(struct
vm_fault *vmf)
        }

        /*
-        * check to see if the folio is mapped already (no holes)
+        * Check to see if the folio is mapped already (no holes).=20
Check the
+        * buffers if the folio has them, not the mappedtodisk flag:
the log
+        * writer attaches buffers that are not mapped to a folio read
by
+        * mpage_read_folio(), and nilfs_dirty_folio() skips such
buffers.
         */
-       if (folio_test_mappedtodisk(folio))
-               goto mapped;
-
        head =3D folio_buffers(folio);
        if (head) {
                int fully_mapped =3D 1;
@@ -99,6 +99,8 @@ static vm_fault_t nilfs_page_mkwrite(struct vm_fault
*vmf)
                        folio_set_mappedtodisk(folio);
                        goto mapped;
                }
+       } else if (folio_test_mappedtodisk(folio)) {
+               goto mapped;
        }
        folio_unlock(folio);


A folio with unmapped buffers goes through block_page_mkwrite()
once. nilfs_get_block() maps the buffers, block_page_mkwrite() makes
them dirty, and nilfs_set_file_dirty() queues the inode. The log
writer doesn't clear BH_Mapped, so the next faults on this folio
take the fully mapped path, and nilfs_dirty_folio() marks the
buffers dirty as it should. With this change, no data was lost in
5 of 5 runs, and the speed is the same as without the fix.

I also ran xfstests -g quick on nilfs2 with this change. It fails the
same 102 of 650 tests as 204d9a62039b without the change, so there
are no new failures. KASAN and lockdep reported nothing.


What do you think? If you agree, could you prepare the patch with
this change? Pierre offered to test patches, so it would be good to
have his Tested-by too.

Thanks,
Slava.
