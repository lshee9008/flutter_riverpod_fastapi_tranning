import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_fastapi_tranning/joke.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('랜덤 농담 제조기')),
      body: SizedBox.expand(
        child: Consumer(
          builder: (context, ref, child) {
            // Provider 구독 - 값 변경 시 이 위젯만 리빌드됨
            final randomJoke = ref.watch(randomJokeProvider);

            return Stack(
              alignment: Alignment.center,
              children: [
                // 새 농담 로딩 중일 때 상단에 LinearProgressIndicator 표시
                if (randomJoke.isRefreshing)
                  const Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: LinearProgressIndicator(),
                  ),

                // AsyncValue의 세 가지 상태를 switch로 처리
                switch (randomJoke) {
                  // 데이터가 있을 때 -> 농담 표시
                  AsyncValue(:final value?) => SelectableText(
                    '${value.setup}\n\n${value.punchline}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24),
                  ),
                  // 에러가 있을 때 -> 에러 메시지
                  AsyncValue(error: != null) => const Text(
                    'Error fetching joke',
                  ),
                  // 로딩 중 -> 스피너
                  AsyncValue() => const CircularProgressIndicator(),
                },

                // 버튼: Provider를 invalidate하면 새 요청 자동 실행
                Positioned(
                  bottom: 20,
                  child: ElevatedButton(
                    onPressed: () => ref.invalidate(randomJokeProvider),
                    child: const Text('Get another joke'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// 전체 코드 흐름 요약
// 버튼 클릭
//   → ref.invalidate(randomJokeProvider)
//     → Provider 재실행 (fetchRandomJoke() 호출)
//       → isRefreshing = true (이전 데이터 유지 + LinearProgressIndicator 표시)
//         → 응답 도착
//           → AsyncData(joke) → UI 업데이트
