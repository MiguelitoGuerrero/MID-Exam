import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GRC Profile',
      theme: ThemeData(fontFamily: 'Arial'),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Global Reciprocal Colleges'),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Main GRC logo
            Container(
              padding: const EdgeInsets.all(4), // border thickness
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.red, width: 4), // 🔴 red border
              ),
              child: ClipOval(
                child: Image.network(
                  'https://th.bing.com/th/id/R.1f68eff5f99f9f7cf0c7c9ac1b6efca0?rik=KgsC%2bMDY%2fTJCVw&riu=http%3a%2f%2ferovoutika.ph%2fassets%2fimages%2flogo%2funiversities-logo%2funiv-logo36.webp&ehk=t8KibctG9xW9WaOOCyoMdfGBCByZFCiw4DB8pOR%2bxDY%3d&risl=&pid=ImgRaw&r=0',
                  width: 120,   // 🔑 smaller size (try 120–140)
                  height: 120,
                  fit: BoxFit.contain, // 🔑 show full image inside the circle
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Touching Hearts, Renewing Minds, Transforming Lives',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),



            // College logos row
            Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: [
                _logoCard(
                  'College of Accountancy',
                  'https://grc.edu.ph/wp-content/uploads/elementor/thumbs/images-2-outtq63o498hlpav7ag5ldp5whtc1z7ktq3ynb2wz4.jpg',
                ),
                _logoCard(
                  'College of Business Administration',
                  'https://grc.edu.ph/wp-content/uploads/elementor/thumbs/images-outtqfi2bkabm5mkp423ok2v07yv1f210lenh6ojhs.jpg',
                ),
                _logoCard(
                  'College of Education',
                  'https://grc.edu.ph/wp-content/uploads/elementor/thumbs/images-1-outtqbqpk856bps1b2flel10mohe6mn3o2spk2u46o.jpg',
                ),
                _logoCard(
                  'College of Computer Studies',
                  'https://grc.edu.ph/wp-content/uploads/elementor/thumbs/it-outu8f4vazq9hp49ntbuxv3pe85vgr5rndrar3lmiw.jpg',
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Buttons
            _collegeButton(
              context,
              'CCS',
              Colors.grey,
              'College of Computer Studies',
              'https://grc.edu.ph/wp-content/uploads/2023/03/grc-ccs-min-1.jpg',
              'The College of Computer Studies (CCS) develops a society for competitive IT professionals through values-based quality education guided by the principles and best practices of the IT Program in order to promote nation building.',
              'GRC-College of Computer Studies envisions producing quality IT professionals with values.',
              'The BS Information Technology program includes the study of the utilization of both hardware and software technologies involving planning, installing, customizing, operating, managing and administering; and maintaining information technology infrastructure that provides computing solutions to address the needs of an organization.',
            ),
            const SizedBox(height: 10),
            _collegeButton(
              context,
              'COA',
              Colors.red.shade900,
              'College of Accountancy',
              'https://grc.edu.ph/wp-content/uploads/2023/02/accountancy-1.5.-final-na-to-1.jpg',
              'GRC-College of Accountancy will instill in minds and hearts of future certified public accountants that there is reliance in reaching their goals and to make home for them to be nurtured, motivated, encouraged to be competent and God-fearing individuals.',
              'GRC-College of Accountancy envisions to be recognized as one of the producers of highly competent and responsive professionals in the field of Accountancy.',
              'The Bachelor of Science in Accountancy (BSA) is a four-year program which provides general accounting education to learners who wish to pursue a professional career as accountants, particularly as public accountants for the civil service...',
            ),
            const SizedBox(height: 10),
            _collegeButton(
              context,
              'CBAE',
              Colors.amber[700]!,
              'College of Business Administration and Entrepreneurship',
              'https://grc.edu.ph/wp-content/uploads/2023/02/FINAL-OUTPUT-JC-FINAL-PROMISE-min-1.jpg',
              'GRC-College of Business Administration prepares and supports its students with functional knowledge, practical skills with suitable values, and work ethics that can compete locally and globally.',
              'GRC-College of Business Administration envisions producing quality business professionals with values.',
              'The Bachelor of Science in Business Administration Major in Marketing Management is a four-year program designed to produce graduates with values...',
            ),
            const SizedBox(height: 10),
            _collegeButton(
              context,
              'COE',
              Colors.blue,
              'College of Education',
              'https://grc.edu.ph/wp-content/uploads/2022/03/EDUC.jpg',
              'GRC-College of Education provides training for future professional teachers to be reliable facilitators of learning equipped with specialized skills anchored on moral and global standards.',
              'GRC-College of Education will be a distinguished tertiary institution specializing in the degree of Education through meaningful collaborations, commitment to public scholarship and integration of research, practice, and policy abreast to the challenges of globalization.',
              'GRC-College of Education offers Bachelor of Secondary Education (BSEd) and Bachelor of Elementary Education (BEEd)...',
            ),
          ],
        ),
      ),
    );
  }

  Widget _logoCard(String title, String url) {
    return SizedBox(
      width: 110,
      height: 110,
      child: Card(
        elevation: 10,
        shadowColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.network(url, fit: BoxFit.contain),
        ),
      ),
    );
  }

  Widget _collegeButton(
      BuildContext context,
      String label,
      Color theme,
      String title,
      String bannerUrl,
      String mission,
      String vision,
      String program,
      ) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: theme,
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => GenericCollegePage(
                theme: theme,
                title: title,
                bannerUrl: bannerUrl,
                mission: mission,
                vision: vision,
                program: program,
              ),
            ),
          );
        },
        child: Text(label, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}

// =================== COLLEGE PAGE ===================
class GenericCollegePage extends StatelessWidget {
  final Color theme;
  final String title;
  final String bannerUrl;
  final String mission;
  final String vision;
  final String program;

  const GenericCollegePage({
    super.key,
    required this.theme,
    required this.title,
    required this.bannerUrl,
    required this.mission,
    required this.vision,
    required this.program,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: theme,
        title: Text(title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(bannerUrl,
                  height: 180, fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),
            _section('MISSION', mission, theme),
            const SizedBox(height: 16),
            _section('VISION', vision, theme),
            const SizedBox(height: 16),
            _section('PROGRAM DESCRIPTION', program, theme),
          ],
        ),
      ),
    );
  }

  Widget _section(String heading, String text, Color theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: theme),
        ),
        const SizedBox(height: 8),
        Text(
          text,
          style: const TextStyle(fontSize: 16, height: 1.4),
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }
}
