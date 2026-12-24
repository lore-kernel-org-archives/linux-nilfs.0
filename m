Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798111428;
	b=v5xwu2hnEpDY6SBdxgfCuDeaOUx1Afoef+tC/jzOEZFfMMlrsoTFUxeU9bPTklZrd7he
	 Ot5jMjNm3rIro271Hzg0Uc8pBeFywMsUdNHvficS43NM+4WHFL0aSgm7Wp9PhCCSKl9Te
	 vyFbna6RjsGSWhxmv7QEpeZPSWVRUEpcFqhjcp3R/gTdxq4/J+pybvrn+G7CKNDb1q/U2
	 bRX8IUtq6d15KukSMh2MBfYAGz9we2zkHIdQZph/0GQ5y1QhWMmjaKYSBeUl2cT7hEC5R
	 Ix8PZkRYIzR7veItb03QRsGDAaOoJHXuSfsqbnhylBd/+7Dmw9mHiDuuntI4jC7PF5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t2pujZJaL2Qm/CzCz8xqmntifKdi4uZTNlyKLCbr+2g=;
	b=vFRd7Gy/2VHzCTwEbQyq2yQWZlkdmx2s/mmH8ZsQl6I9GETk/aq2aXeTqwEZGsLBFUFE
	 HIPxp3y3gx5fXiXPxlE74g67y2gz1SEBfAdfh6ja/fslBZ2DonhKSR+NIivUao+paESYI
	 0P41iuymb67bRG9G3rq9G261BlQh+G3M5xegjmtcQa7Oq/tinkm4XEsax/E6S3A39NeZT
	 wmPz+bOq4fAWjzAm29p5fh+p5SFIKmS0g7FFi6jciXai1iKFq9DxpZPfK/52MdvrPGUY6
	 lL0bfl6OiwPjRqU2OqW5X/dFI/DTXKG/WKIF/vFz/FzMc4ME+BbFhP52paNaof8K5Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WM1GK7L5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1353606A31A
	for <linux-nilfs@vger.kernel.org>; Thu, 24 Dec 2026 11:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1353606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WM1GK7L5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so25617245e9.1
        for <linux-nilfs@vger.kernel.org>; Thu, 24 Dec 2026 03:23:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111426; cv=none;
        d=google.com; s=arc-20260327;
        b=Z05XLfyebYLuCghmGEgE7avRo9h/rtlb1spvE/qNszBZV6Ultg3pJAf8OfkKnYW+9S
         BobwbbaUyekJVxfOm4oPD0c/2v1mrvAI8LMLWuqE0i1K1J2UgKJZq/GoAiAgz0BrSKXv
         kQ8CKnjW4zc/+gCBC3L79/xCBFkU6Zkrzni7hDaA4RU32kI2SYGl9HgEl0dnet483XgA
         qFZS4NLAxEKrlKK51W0CWyFvkzmPb72dtDRvdsJJy6PjQWsTuM2HcQqP0QMBesiycxKS
         cRA4kRF4HwVi5mhJXNURdT6uhA7TD1JL90bIzxHdLDTjVaKGkSFiwgAduw0s2FOk2D5G
         yBmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t2pujZJaL2Qm/CzCz8xqmntifKdi4uZTNlyKLCbr+2g=;
        fh=CGCj+G91jZknoTojVqac/HEmqlgggdb038pfj8AyUi4=;
        b=fEI1S4sVnxWV0vFzD6ocour9erF616k7e423tvMze7xh+Mw1liZmufCsIICpR07bpP
         IewY43yQedF1GR/fq5D7sTLl4H7HFIY2lRKdGbW066CUKTG8r7rjCq3PaeppKCEEvk7z
         GG02QdbKkYuNvTw9SUXq+dQmVAqSfWJVXrUJnfdgtCGsweUsf+pDVQdTzU8BZz96AD1T
         22UxNKkgZJee2Dd8Gllu23/07W+ZU2VxgccFWV+NnXMoBCrNBMTf5boiGnvk9F1W/Bgk
         AobImZhJw+DtRxoXV+avjEcxIFwd/qPL0SuYhfvVIQOEcBlOKHKi0xsjYz+YpEtO2W4Z
         trlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111426; x=1798716226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t2pujZJaL2Qm/CzCz8xqmntifKdi4uZTNlyKLCbr+2g=;
        b=WM1GK7L5DGBCO55UXyXVpIqpNKZLo2soiyeXnQEnCEMB7mVbGNqYNNbSFmK0e0PSsM
         0Krcqu2i8y4PKfRZY3vRsVmYdZ9bs7qnPg/UMR0xwNAYvjBsdUOoc5jmLFRUgyR3o03l
         3nyNNjEQ2/jy7kNDPofT89AoAoBmOasqCxaHkzyv88kD6gedRvISB22bN1C6uFaMgYo4
         xjIKm/OpnqQtr9iM0fFV2y6JWyHVVCG3vqXq+XySfJBQzn2jLPfIpqyr82sDQJj0gcO5
         FvySnN9eDS2QahMjkLcxqDILJZQSoryF0vDvIYX2svr/Un54H+VxP4xVq5ALv5FiU9Sm
         Xy4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111426; x=1798716226;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t2pujZJaL2Qm/CzCz8xqmntifKdi4uZTNlyKLCbr+2g=;
        b=lgUpy8m9D90Ld5wwc7NU5wJuR8KI+2JZXeYOH/fANBPlvJVMDP3Iz6isoVBKsDimbD
         uy+GfHJRmQgHazn5DThkKaXexbnGf0pnMtooD+cFyUvAqHvBPkRdriW9n4GPm1pUJUPm
         wo+6MWVQ0QBa5b9ikq/8VUGiou0RgmFiQYbLc7jU5eK4GZdVCN0xODcbn3W+6jYPRGAG
         ciPcbHRRbsxtxzI4d6BLphToQzLg5J1d+IAJqZoFKgIFbBRt/6g5/BwUJby+A0+G/WgG
         7zORqJh4hURmmjH7YpPiY1yigN+T727/1nuF1dbfWueqbIMtUKNGxy2MJ1HXYmtTa71D
         243A==
X-Forwarded-Encrypted: i=1; AL+hErE5REGCegVaH2xlTxYxuWvRMMSXn2KOc0lVLE24McnjQO/p9yuerj6iysx/PXmFALqyWgfgPMdwosquzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHNlJMDxBkfNpzePfOHll+8ECUIMsFWqn3l9WMv9ykKpcO3ilQ/
	uUDqbGyjuqZcITM65493/heaadz9dqGYoLEMRJN5Vco7x9weump6LHKWwETnCZYo1Dihig+iXh0
	fxoOKJOIlzapoI03cDcux2+0zYORdAlxTyFn1BRM=
X-Gm-Gg: AZFdTZfQ5jsxWy1wHxXR/0jOzBnKK8veeQcWNItB7tJcVQlbwd826ZqATNMkxiJk7Tu
	0bO5JvfLX1nfpMw0LO8AwTKvs6lrWV8H6L3jxaZLUu9zls1YqawqS63BgGYfZGmvKi8GVNXJXy3
	KQHngBCXl1Vo66gwzNAKhv0FSDkmSVtq7FBL80whi+RpA/RKb674lruZqqc7/WNbQPNk1gsZepO
	7k/qMF5Pk9PHzRNIw8A6hJhY3RlIu146RBq9kE64/RBplpCVqfmjPLLIPWMbJ1HGwD/AfCc5JmE
	Ko+gPxrz/brArAF62UyOhFNKMia8ARR4h1VijgO+iA6CaEXoK3tzwjcjf7auu14otu5aAj4y2Ae
	rVhvJB8M3at0pT5lWDXuf11IO557rCx1G9+j8puzb+h0D3v/2P8xSBxKMXedfA6pZf7it23SXPA
	XR0mO1
X-Received: by 2002:a05:600c:46c9:b0:4bd:d23e:5ad9 with SMTP id
 5b1f17b1804b1-4bdd23e5f27mr149644615e9.29.1798111426099; Thu, 24 Dec 2026
 03:23:46 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <8507802D-9D0E-478E-A925-7BE52BD75E5D@ndaal.eu>
In-Reply-To: <8507802D-9D0E-478E-A925-7BE52BD75E5D@ndaal.eu>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Thu, 24 Dec 2026 20:23:28 +0900
X-Gm-Features: Aa3M54qwMjl2S-QgmXl9flzFIORmott8WFt3PXT3MvmviJfEUUsGx6iUia9RQPs
Message-ID: <CAKFNMo=iq4xtKO9CUwXPC0YWmnSJt7U+UF-NjiZFhB38cosyWQ@mail.gmail.com>
Subject: Re: [BUG] nilfs2: MAP_SHARED stores lost after msync()/fsync(), still
 in v7.4 and mainline
To: "Pierre Gronau ndaal.eu" <pierre.gronau@ndaal.eu>
Cc: slava@dubeyko.com, linux-nilfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:54=E2=80=AFPM Pierre Gronau ndaal.eu wrote:
>
> Hello Ryusuke, hello Viacheslav,
>
> I reported this on GitHub in October and am bringing it to the list in
> case it was missed there. NILFS2 silently loses data written through a
> MAP_SHARED mapping, although the program calls msync(MS_SYNC) and
> fsync() without an error and the file system is unmounted cleanly. The
> problem is still present in v7.4 and in current mainline.
>
> We found it with /var/log on NILFS2: after a reboot, journalctl --verify
> reported corrupt journal files, and the entries of that boot were gone.
>
> Shortest case, one process and no concurrent load:
>
> Write an 8 MiB file with pwrite() and fsync(), then unmount and
> mount again, so that its pages are read from disk.
> Map it MAP_SHARED and append 64-byte records, updating a record
> count at offset 0 after each one.
> Call msync(MS_SYNC) once after record 50000 and go on to 100000.
> Call msync(MS_SYNC), munmap(), fsync() and close().
> Unmount, mount and compare.
>
> The page cache is correct before the unmount. On disk, the count is
> 50000 and records 50000-50047 are missing, which is the rest of the page
> being filled at the first msync().
>
> Results of 2026-12-24, runs with lost data:
>
>                                 v7.4      mainline
>
>                                           19ccdec18fd3
>
> one msync() in the middle 3 of 3 3 of 3
> concurrent fsync() on other file 3 of 3 3 of 3
> no msync() in the middle 0 of 3 0 of 3
> ext4, one msync() in the middle 0 of 3 0 of 3
>
> These runs used User Mode Linux (x86_64) and nilfs-utils 2.2.9. The
> October runs on 6.12.113, 7.2.9 and v7.3 code, in a VirtualBox VM,
> showed the same loss.
>
> From reading the code, not from tracing, I think this happens:
>
> mpage_read_folio() sets mappedtodisk and attaches no buffers. The
> first store is handled correctly by nilfs_dirty_folio().
> The log write then attaches buffers in
> nilfs_lookup_dirty_data_buffers() with create_empty_buffers(). They
> are never marked BH_Mapped.
> On the next store, nilfs_page_mkwrite() takes the mappedtodisk
> shortcut. nilfs_dirty_folio() now finds buffers, skips them because
> of !buffer_mapped(bh), and does not call nilfs_set_file_dirty().
> The folio is dirty, but its buffers are clean and the inode is not
> queued, so msync() and fsync() return 0 without writing the page.
>
> nilfs_dirty_folio(), nilfs_page_mkwrite() and
> nilfs_lookup_dirty_data_buffers() are identical in v7.3, v7.4, mainline
> 19ccdec18fd3 and for-next 124a4904ee3a. I have not run that for-next
> commit.
>
> The reproducer source, all measurements and the full analysis are here:
> https://github.com/nilfs-dev/nilfs2/issues/180
>
> Could you tell me whether you agree with the analysis, and where you
> would prefer to fix it? I am glad to test patches.
>
> Thank you for maintaining NILFS2.
>
> Best regards,
>
>
> Pierre Gronau

Hi Pierre,

Thank you for bringing this to the mailing list and for the
detailed report, including reproduction steps and code analysis.

Sorry for the late reply, and please rest assured that this report
has not been ignored or forgotten. I am aware of the issue, and it
is currently at the top of my TODO list, though a heavy backlog of
pending reports, reviews, and fixes has kept me from getting to it
so far.

I am prioritizing rest during the year-end merge window (echoing
Linus's call in his 7.4-rc7 mail as well), so I do not have a
patch yet and plan to pick this up once the merge window closes
around 7.5-rc1. When I get to it, I will go through your analysis
carefully.  Since you already
seem further along with the investigation than I am, would you be
open to proposing a patch (whenever you have time)?

Best regards,
Ryusuke Konishi

>
>
>
> ndaal Gesellschaft f=C3=BCr Sicherheit in der Informationstechnik mbH & C=
o KG
> Gesch=C3=A4ftsf=C3=BChrer Carsten Dingendahl
> Christophstra=C3=9Fe 15-17
>
>
> D 50670 K=C3=B6ln
>
> Telefon: +49 151 419 867 35
>
> B=C3=BCro: +49 221 650 86 200
>
> Fax: +49 221 96986811
> E-Mail: Pierre.Gronau@ndaal.eu
>
>
> VAT ID DE329537036
>
> Amtsgericht K       HRA 35474
>
> Komplement=C3=A4rin   XSTeam Beteiligungs GmbH
>
> Gesch=C3=A4ftsf=C3=BChrer   Carsten Dingendahl
>
> Amtsgericht K       HRB 105499
>
>
