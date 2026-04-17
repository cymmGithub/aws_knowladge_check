#!/usr/bin/env bash
# Crop full-page slide PNGs (2000x1125) to diagram regions only.
# Removes slide titles, bullet text, copyright margins, and "NOT FOR DISTRIBUTION" text
# that would otherwise compete visually with the diagram or leak answer hints.
#
# Format: convert IN -crop WxH+X+Y +repage OUT
# Coordinates determined by visual inspection of each slide.

set -e
cd "$(dirname "$0")"

# IAM
convert _full/iam-users-groups.png       -crop 1700x420+150+650 +repage iam-users-groups.png
convert _full/iam-permissions-json.png   -crop 1100x900+850+150 +repage iam-permissions-json.png
convert _full/iam-policy-inherit.png     -crop 1700x800+150+250 +repage iam-policy-inherit.png
convert _full/iam-policy-structure.png   -crop 880x900+1050+100 +repage iam-policy-structure.png
convert _full/iam-mfa.png                -crop 1400x220+250+540 +repage iam-mfa.png
convert _full/iam-roles-services.png     -crop 950x800+960+150  +repage iam-roles-services.png

# EC2
convert _full/ec2-instance-naming.png    -crop 1700x250+150+380 +repage ec2-instance-naming.png
convert _full/ec2-instance-table.png     -crop 1700x500+150+250 +repage ec2-instance-table.png
convert _full/ec2-sg-diagram.png         -crop 1700x800+150+250 +repage ec2-sg-diagram.png
convert _full/ec2-sg-reference.png       -crop 1700x800+150+250 +repage ec2-sg-reference.png
convert _full/ec2-dedicated-compare.png  -crop 870x800+1050+150 +repage ec2-dedicated-compare.png
convert _full/ec2-pricing.png            -crop 1700x650+150+280 +repage ec2-pricing.png

# Storage
convert _full/stg-ebs-example.png        -crop 1700x800+150+250 +repage stg-ebs-example.png
convert _full/stg-ebs-snapshot.png       -crop 1700x500+150+500 +repage stg-ebs-snapshot.png
convert _full/stg-ami.png                -crop 1700x400+150+600 +repage stg-ami.png
convert _full/stg-ebs-types-summary.png  -crop 1800x850+100+200 +repage stg-ebs-types-summary.png
convert _full/stg-ebs-multi-attach.png   -crop 750x800+1180+200 +repage stg-ebs-multi-attach.png
convert _full/stg-efs.png                -crop 1500x500+250+540 +repage stg-efs.png
convert _full/stg-ebs-vs-efs.png         -crop 850x900+1060+150 +repage stg-ebs-vs-efs.png

echo "Cropped 19 images. Verify visually before committing."
