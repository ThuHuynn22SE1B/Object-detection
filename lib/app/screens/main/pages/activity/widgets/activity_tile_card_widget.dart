// widgets/activity_tile_card_widget.dart
part of "../activity_page.dart";

class _ActivityTileCardWidget extends StatelessWidget {
  const _ActivityTileCardWidget({
    required this.title,
    required this.icon,
    this.onPlayTap,
    this.onStartTap,
    this.buttonText,
    super.key,
  });

  final String title;
  final String icon;
  final Function()? onPlayTap;
  final Function()? onStartTap;
  final String? buttonText;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.h),
      decoration: BoxDecoration(
        color: context.isDarkTheme
            ? Colors.grey[900]
            : Colors.grey[100],
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.2),
            blurRadius: 2,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      child: Row(
        children: [
          SvgPicture.asset(
            icon,
            height: 42.h,
            width: 42.w,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: TextCustom(
              title,
              style: context.textStyle.bodyM.bold.copyWith(
                color: Colors.black87,
              ),
            ),
          ),
          Row(
            children: [
              if (onStartTap != null)
                ElevatedButton(
                  onPressed: onStartTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: Size(75.w, 38.h),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r)),
                  ),
                  child: Text(
                    "Bắt đầu",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              if (onStartTap != null && onPlayTap != null)
                SizedBox(width: 8.w),
              if (onPlayTap != null)
                ElevatedButton(
                  onPressed: onPlayTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: Size(75.w, 38.h),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r)),
                  ),
                  child: Text(
                    buttonText ?? "Chơi",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
