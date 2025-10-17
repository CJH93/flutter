import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  //구글맵을 이용하면 위경도 위치를 담당하는 객체가 있음.. 그객체명이 LatLng 임..
  //얘를 이용해서 초기 맵의 위치값을 지정하도록 할 예정임.
  static final LatLng acaedmyLatLng = LatLng(37.497435, 127.024532);

  //내 폰에서 위치사용을 허가 받으려면, 사용자가 허가를 해줘야 합니다.
  //그 허가를 먼저 받도록 할 예정입니다.
  //그러기 위해서는 먼저, 위치 서비스가 활성화 되어 있는지를 판단해야 합니다. 아래는 해당 API 입니다.

  //화면에 마커 그리기..이 마커는 구글플러긴에서 제공함.. 여러 마커를 사용할 수 있는데, 핵심은 마커별로 개별 ID 를
  //부여하고, 중복되지 않는 위-경도 값을 할당하는 거임.. 이게 중요함..중복되면 표현 않됨..

  //학원 위치 마커 선언.
  static final Marker marker = Marker(
    markerId: MarkerId('academy'),
    position: acaedmyLatLng,
  );

  //Circle 선언
  static final Circle circle = Circle(
    circleId: CircleId('aroundid'),
    center: acaedmyLatLng,
    radius: 100, //반경 100m
    fillColor: Colors.blue.withOpacity(0.3),
    strokeColor: Colors.lightGreenAccent,
    strokeWidth: 1,
  );
  Future<String> checkPermission() async {
    final isLocationEnabled = await Geolocator.isLocationServiceEnabled();

    if (!isLocationEnabled) return '위치 서비스를 활성화해주세요.';

    //위치 권한을 확인 하도록 합니다.
    LocationPermission checkPermission = await Geolocator.checkPermission();

    if (checkPermission == LocationPermission.denied) {
      //다시한버 위치 권한 요청하기.
      checkPermission = await Geolocator.requestPermission();

      if (checkPermission == LocationPermission.denied) {
        return '위치 권한을 허가해주세요';
      }
    }

    //만약 위치 권한이 거절되면, 앱에서는 재요청 불가함..
    if (checkPermission == LocationPermission.deniedForever) {
      return '앱의 위치 권한을 설정에서 허가해주세요';
    }

    return '위치 권한이 허가 되었습니다.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: renderAppBar(),
      body: FutureBuilder<String>(
        future: checkPermission(),
        builder: (context, snapshot) {
          if (!snapshot.hasData &&
              snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.data == '위치 권한이 허가 되었습니다.') {
            return Column(
              children: [
                Expanded(
                  flex: 2,
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: acaedmyLatLng,
                      zoom: 32,
                    ),
                    myLocationButtonEnabled: true,
                    markers: Set.from([marker]),
                    circles: Set.from([circle]),
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.timelapse_outlined,
                        color: Colors.amber[900],
                        size: 50.0,
                      ),
                      const SizedBox(height: 15.0),
                      ElevatedButton(
                        onPressed: () async {
                          //이벤트에 따른 위치값 얻어내서, 알럿 출력시키기..
                          final curPosition =
                              await Geolocator.getCurrentPosition();
                          //위치 편차 구하기..
                          final distance = Geolocator.distanceBetween(
                            curPosition.latitude,
                            curPosition.longitude,
                            acaedmyLatLng.latitude,
                            acaedmyLatLng.longitude,
                          );

                          bool canCheck = distance < 100;

                          //이값을 기준으로 알러트를 생성합니다.
                          //showDialog 를 생성할건데, 여기에는 builder 가 무인자 빌더로 구현합니다.
                          showDialog(
                            context: context,
                            builder: (_) {
                              return AlertDialog(
                                title: Text('등교하기'),
                                content: Text(
                                  canCheck ? '비컨 찍기' : '학원에서 100M 아님',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop(false);
                                    },
                                    child: Text('취소'),
                                  ),
                                  if (canCheck)
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop(false);
                                      },
                                      child: Text('비콘찍기'),
                                    ),
                                ],
                              );
                            },
                          );
                        },
                        child: Text('비콘찍기'),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }
          //권한이 없는 상태에 대한 위젯 리턴합니다
          return Center(child: Text(snapshot.data.toString()));
        },
      ),
    );
  }

  //App custom 해서 사용 해보도록 하죠..즉 제목내용을 APP bar 로 설정합니다.
  AppBar renderAppBar() {
    return AppBar(
      centerTitle: true,
      title: Text(
        '출첵 하기',
        style: TextStyle(
          color: Colors.amberAccent,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: Colors.grey,
    );
  }
}
