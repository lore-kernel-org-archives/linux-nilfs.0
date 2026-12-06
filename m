Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796555046;
	b=POedVaWRgD445kFEvPJInPMQfFuO/Hb9u93okfEe2ne+HsTEdhk8ptT2BHTYqZ3avU9F
	 nCaYiZD3jNP92t8pOVTiJXW1fwIxyfM9UUHkYRQutpDetfsgloSPppiix2aAOmICb1M6P
	 e/+AQnPovbkh/N664OIOOTEiM0alfe+Lvq+UiGPLFAk3rxbjNv4+eoayYg0e4UkBxu1cd
	 +4wEQHKJaTb0dDQWCSISiFQ+gN0Ftr00TSNAPZ5geqA0n7zF+NpEMLQq3jQkALC51nN1Y
	 jtVJwpmyQ9qc1BWkYNN1AfBN0fzG8ICBD8L91nNqV+tfome3cAjbFdcQf5W3sa4vstQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Yyx7mjYrIb4mtg29aTmv1g362qjs19BUYbz4l+r+GwU=;
	b=acl0qAap1q4x3aZ7s8wmmikDst6pm/dFoqovW+PfzpGrrsykAn9vfN5jHf3tmENLpyx1
	 inrfQM1d2r4yByRKJSU5GrLJHHf4GtkFfPv3wzaoBAx4yorJVgZhcoRYtE+KqUC4bdsvD
	 tFw6xk21eq68Mwd8I9I6xv6PKY0NQZUa6nNOW6mTOT8EQNXEiVojKCyNNckc/V2W6lHD0
	 lzUXUdEGNLWfD5pMKHJwvjfDAbDun4gcaIV4c64zDQPPSjYtVFhU1DIk8v6pPsRlUuR26
	 gpwR2UtBvt7bUGhaU6GCyN1yz25IYPH/82n0ccVH5XiXBUxovw+wK3jLmx7pLqa9R3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZeclsGr;
	arc=fail smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCFB606A321
	for <linux-nilfs@vger.kernel.org>; Sun,  6 Dec 2026 11:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCFB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZeclsGr
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso1737488f8f.1
        for <linux-nilfs@vger.kernel.org>; Sun, 06 Dec 2026 03:04:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555045; cv=none;
        d=google.com; s=arc-20260327;
        b=rhxUiBLRFwDDV68aVHWzvmWRjxxSQJqC3YfTkzPq65ZsMv+HHdFa4z5Vtw/8d4mIXz
         8yDVWHQry+ha2beia1JDSlV699/sjrh9bfqTWNHQq9w9irm9gjrpnU7Aq2FTcj9ZD+rp
         /AhnHbdD0W0yzMjlMY8LFMB1Rjv7H3TN91cgNpODaHwOfZNtG+BXufxRSZJxIUrifRdr
         1/S4u6ox4L2833ahN+WBDW1rO5+yorhShzDT291PFPPwEap56oG784s/de6/ILZ5C58i
         atVm3wvCO6+cYnRHDxnTrVkrcujfyF2w0wa+4Tg3sjlR7QzSMCLxvzwOYxFtRjElK4PJ
         7/0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yyx7mjYrIb4mtg29aTmv1g362qjs19BUYbz4l+r+GwU=;
        fh=kC2/Dh4gvzLF5e7jjKym9THeHd5v0dr6SghTKe+D6Oo=;
        b=WGZB7VAq63BInYA4Eb1EV/zwHGXE3my0MsXhMSyA+doaOlLnkn+aHyzB5fr7ZswhgQ
         JEhGKzoNXWsNUxTKoCF+Q4mBd0xQss0YrIcXw0LNOOBEkoZRuk0I2W4KCxos8jaVju5/
         YoXrPNkqHmZJrmHS1SRtx3vFCgmi7659z7OcI7/0RJeGrwBjph0tp7bluUW467no9VrE
         F6uUGL/NQrGc03dikLE/CK88MzWC+5oy/fYUWbmB2CWGKw0sARD9WwW5vMi6G/aT6o73
         3MsxL8p2nx44a24GGPjwg/p3td4aUQbNRgxnrsZYObIW4vWX+MjqKSWq+010CGfzluK1
         dDeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796555045; x=1797159845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yyx7mjYrIb4mtg29aTmv1g362qjs19BUYbz4l+r+GwU=;
        b=LZeclsGrdJ5UTivUuVgNIlBmz0oyedcWKntQQ8WheLxGTIKQWWnjkEwfEB6IFH7kLR
         LKwpqIMkUajtTJFzCRIFj2roPBrTNn9v1Nj+9S2RI8lF+wHM38ZWNClT7vekrzZSJG+X
         8IOKGsCx9R68UM56Q6Z+JmExw0b1SYz5kqJYggMRTIYC53Zqp0KAcNp+67tIlGfqtXtM
         ZokRO2YQHThbF1mEkyQvJNLfQGMmJKsSUI9Ba4aQ9juhMeMUhrv2fAPt75QJ7FVVcXQl
         phWyFHHCCm4AyyYdhjven/n0WKlYkBDnfC4UM9lPmN5KThD+3D9aYBY3vcI8SUwYPAy3
         rr0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555045; x=1797159845;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yyx7mjYrIb4mtg29aTmv1g362qjs19BUYbz4l+r+GwU=;
        b=PEhtj+ZmIVO3aoGdMUZiHXpVYdcVnJmhbZCNGoRDQjWxMh0zi6Uc4g+4UvJr7ciFcY
         KOELoIxtmwLIJuFe4A1loA1N+8s67cWwV7afOCFr5n10cjr7IMk9gCr69GLShvGAkCq4
         phWOiBw+rionA4J0bIlWJ/TrwxzGpoCZLrPpoOwBTq9ZiIvel4ggRmCt9zuy+B0mGQXb
         JwxEVrddTqLw32jP8Ro6/M3bRcLOWZT0Fl4N15RM6eea5Uw5TCFCAOw+crJlmZH0Dp5x
         7AKH3DITlrSv1mjTYcEZ4X21yGOTSfY5dn1oMdU02ORwlo24+m92OxY02U9yeo7s9a+e
         lYQA==
X-Gm-Message-State: APuU4Z8eJd0jCkFyN68XwV9kLs17t+ZcDFbutJSN1Sjq7qhW6iN8NQin
	+vUC58X2798Qru33SIPC7jwzoPUWMNtHVc4Cg+nI4gzCw/rS1ufoVD/W9V3S8YTw/iDFDvOnfq0
	kx1ONd5w/ZD6JiW3qAl96lyd7nejTtBo=
X-Gm-Gg: AZFdTZexfHwQB+Z4RC8x/OzO08qJ0+OHagsUrJRktq9pQOmoa6YZIp03aJ9vOAbqy9M
	uWU0N6Tc+ApInBbViL478k9KDB8triUt8inY4a59cSJAaScCVK5+CaZ2BC2lglTBtbY0lgq599Q
	47Jqw1KvRg3bD6O9QlBkpV9rZHf5nalSBnWA16ym/eKVOsRjNhRLV4b6bHoWmghiNyNCo80WXvp
	lTYLggsZsWs1uENxaKA3VT5NiyFqgdmKhruY6xnLgRMrNsHEFwK29To5kLhEG6ncwr2LuGt0E9r
	6XNgkWQwPyKwb89MSPkYVIer3fice9ama9satXdAv+KtH+0tTTMfA+jKeTVPmglf486xfaYOcGH
	QyOoUIoEbLmTiU5R3YBFwVcp/My6n0XXlpmyKUU1ynloIud64qe7dvL2QlmI=
X-Received: by 2002:a05:600c:4703:b0:4bb:e561:dda3 with SMTP id
 5b1f17b1804b1-4bbeb8c031bmr160637675e9.23.1796555044559; Sun, 06 Dec 2026
 03:04:04 -0800 (PST)
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179653694340.214440.15590580887677535982@skku.edu>
In-Reply-To: <179653694340.214440.15590580887677535982@skku.edu>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Sun, 6 Dec 2026 20:03:47 +0900
X-Gm-Features: Aa3M54rn9r2yaAckvp8ako5P14B3QrYgZwVujx7yLd5zp8sKboqn-axWim4_j_U
Message-ID: <CAKFNMo=x9wOcaaU=onYGB9JsCt2kboNXLT4BtOhgbdfQ5=7eFw@mail.gmail.com>
Subject: Re: [PATCH v2] nilfs2: validate segment summary sizes before recovery
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: linux-nilfs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 5:04=E2=80=AFPM Kyuwon Cho wrote:
>
> Recovery trusts ss_bytes as the initial offset into the segment summary.
> A corrupted value larger than the filesystem block size reaches the
> BUG_ON() in nilfs_read_summary_info(). The ss_sumbytes field can likewise
> place the recovered data past the logical segment.
>
> Validate that the header fits in its first block and that the complete
> summary starts after the header and fits in the declared log. Document wh=
y
> the lower header-size bound permits the historical format without ss_cno.
>
> Fixes: 8b94025c00f9 ("nilfs2: refactor recovery logic routines")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Fix the NIFLS kernel-doc typo and document the historical ss_cno lower
>   bound before validating the segment summary size, as requested by
>   Ryusuke Konishi.
>
> v1: https://lore.kernel.org/all/179621427629.2668950.8242567196312880856@=
skku.edu/
> Review reply: https://lore.kernel.org/all/179643157802.1720721.3384841973=
123776085@skku.edu/
>
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>
> A reproducer is available on request.

Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>

Hi Viacheslav,

Could you please apply this patch directly to the nilfs2 tree?

Thanks,
Ryusuke Konishi

>
>  fs/nilfs2/recovery.c | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)
>
> diff --git a/fs/nilfs2/recovery.c b/fs/nilfs2/recovery.c
> index c384325a57d0..f5e0d86abb0d 100644
> --- a/fs/nilfs2/recovery.c
> +++ b/fs/nilfs2/recovery.c
> @@ -208,7 +208,7 @@ nilfs_read_log_header(struct the_nilfs *nilfs, sector=
_t start_blocknr,
>   * Return: 0 on success, or one of the following internal codes on failu=
re:
>   * * %NILFS_SEG_FAIL_MAGIC         - Magic number mismatch.
>   * * %NILFS_SEG_FAIL_SEQ           - Sequence number mismatch.
> - * * %NIFLS_SEG_FAIL_CONSISTENCY    - Block count out of range.
> + * * %NILFS_SEG_FAIL_CONSISTENCY    - Block count or summary size out of=
 range.
>   * * %NILFS_SEG_FAIL_IO                    - I/O error.
>   * * %NILFS_SEG_FAIL_CHECKSUM_FULL  - Full log checksum verification fai=
led.
>   */
> @@ -217,6 +217,7 @@ static int nilfs_validate_log(struct the_nilfs *nilfs=
, u64 seg_seq,
>                               struct nilfs_segment_summary *sum)
>  {
>         unsigned long nblock;
> +       unsigned int header_bytes, summary_bytes;
>         u32 crc;
>         int ret;
>
> @@ -234,6 +235,19 @@ static int nilfs_validate_log(struct the_nilfs *nilf=
s, u64 seg_seq,
>                 /* This limits the number of blocks read in the CRC check=
 */
>                 goto out;
>
> +       /*
> +        * Validate header and summary sizes.  Allow the header size down=
 to
> +        * the offset of the ss_cno field for the earlier format lacking =
it.
> +        */
> +       header_bytes =3D le16_to_cpu(sum->ss_bytes);
> +       summary_bytes =3D le32_to_cpu(sum->ss_sumbytes);
> +       if (unlikely(header_bytes < offsetof(struct nilfs_segment_summary=
,
> +                                            ss_cno) ||
> +                    header_bytes > nilfs->ns_blocksize ||
> +                    summary_bytes < header_bytes ||
> +                    summary_bytes > (u64)nblock << nilfs->ns_blocksize_b=
its))
> +               goto out;
> +
>         ret =3D NILFS_SEG_FAIL_IO;
>         if (nilfs_compute_checksum(nilfs, bh_sum, &crc, sizeof(sum->ss_da=
tasum),
>                                    ((u64)nblock << nilfs->ns_blocksize_bi=
ts),
> --
> 2.43.0
>
