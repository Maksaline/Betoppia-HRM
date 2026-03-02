import 'package:betopia_hrm/helpers/home_options_list.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: buildBodyColumn(Theme.of(context).textTheme, Theme.of(context).colorScheme),
          ),
        ),
      ),
    );
  }

  Column buildBodyColumn(TextTheme tt, ColorScheme cs) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.person_outline_rounded, size: 50,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '71002945', style: TextStyle(color: Color(0xFF737373), fontSize: 14, fontWeight: FontWeight.w400),
                ),
                Text(
                  'Yead Mosharof', style: TextStyle(color: cs.onPrimary, fontSize: 16, fontWeight: FontWeight.w600)
                )
              ]
            ),
            Spacer(),
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: Color(0xFFDADDDD), width: 0.77)
              ),
              child: Icon(Icons.notifications_none_rounded, size: 20),
            )
          ],
        ),
        const SizedBox(height: 20,),
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF00C3B9),
                Colors.white
              ]
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          padding: EdgeInsets.all(1),
          child: Container(
            height: 188,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFFCED1D7),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Marketing & Brand Dept.', style: const TextStyle(color: Color(0xFF797979), fontSize: 12, fontWeight: FontWeight.w400, letterSpacing: 0)
                    ),
                    Spacer(),
                    Icon(Icons.qr_code_scanner_rounded, size: 12, color: Color(0xFF797979),),
                    const SizedBox(width: 4,),
                    Text(
                      'Tap for Virtual Card', style: const TextStyle(color: Color(0xFF797979), fontSize: 10, fontWeight: FontWeight.w500, letterSpacing: 0)
                    )
                  ],
                ),
                const SizedBox(height: 4,),
                Text(
                  'Manager',
                  style: TextStyle(color: Color(0xFF0A2547), fontSize: 14, fontWeight: FontWeight.w600)
                ),
                const SizedBox(height: 12,),
                Text(
                  'Full Time',
                    style: const TextStyle(color: Color(0xFF797979), fontSize: 12, fontWeight: FontWeight.w600)
                ),
                const SizedBox(height: 4,),
                Text(
                    'Joining Date: 12-2-2020',
                    style: const TextStyle(color: Color(0xFF32363C), fontSize: 12, fontWeight: FontWeight.w400)
                ),
                const SizedBox(height: 2,),
                Text(
                    '6y-1m-12d',
                    style: const TextStyle(color: Color(0xFF797A73), fontSize: 12, fontWeight: FontWeight.w400)
                ),
              ]
            )
          ),
        ),
        const SizedBox(height: 20,),
        Container(
          decoration: BoxDecoration(
            color: cs.secondary,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 26,
                    width: 26,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFF1F8EC),
                    ),
                    child: Icon(
                      Icons.location_history_outlined,
                      size: 14,
                      color: Color(0xFF79AF44),
                    ),
                  ),
                  const SizedBox(width: 12,),
                  Text(
                    'Punch In at',
                    style: TextStyle(color: Color(0xFF0D263B), fontSize: 12, fontWeight: FontWeight.w500)
                  )
                ]
              ),
              const SizedBox(height: 12,),
              Row(
                children: [
                  Text(
                      '07:33 AM',
                      style: TextStyle(color: Color(0xFF0A2547), fontSize: 16, fontWeight: FontWeight.w600)
                  ),
                  Text(
                      ' | Wed, 11th Mar.2020',
                      style: TextStyle(color: cs.error, fontSize: 16, fontWeight: FontWeight.w600)
                  ),
                ]
              ),
              const SizedBox(height: 6,),
              Text(
                  "Today's Time: 04:33hr",
                  style: TextStyle(color: Color(0xFFA3A3A3), fontSize: 14, fontWeight: FontWeight.w400)
              )
            ]
          ),
        ),
        const SizedBox(height: 20,),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.29,
            mainAxisSpacing: 17,
            crossAxisSpacing: 17,
          ),
          itemCount: homeOptions.length,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: index == 9 ? Color(0xFFFFD4D4) : cs.secondary,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFF1F7FE),
                    ),
                    child: homeOptions[index].icon,
                  ),
                  Spacer(),
                  Text(
                    homeOptions[index].title,
                    style: TextStyle(color: Color(0xFF232732), fontSize: 16, fontWeight: FontWeight.w400, letterSpacing: 0)
                  )
                ]
              ),
            );
          }
        )
      ]
    );
  }
}
