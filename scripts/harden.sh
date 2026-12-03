export PDK_ROOT=~/ttsetup/pdk     # or wherever the image puts the PDK
export PDK=ihp-sg13cmos5l
export LIBRELANE_TAG=3.1.0.dev4   # minimum for SG13CMOS5L
./tt/tt_tool.py --pdk $PDK --harden