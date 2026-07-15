import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/core/widgets/custom_text_field_widget.dart';
import 'package:give_chain_app/features/cases/logic/cubit/get_cases_data/get_cases_data_cubit.dart';
import 'package:give_chain_app/features/cases/ui/widget/cases_body_cubit.dart';

class CasesBodyWidget extends StatefulWidget {
  const CasesBodyWidget({super.key});

  @override
  State<CasesBodyWidget> createState() => _CasesBodyWidgetState();
}

class _CasesBodyWidgetState extends State<CasesBodyWidget> {
  void initState() {
    super.initState();
    context.read<GetCasesDataCubit>().fetchCasesData();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
          child: Column(
            children: [
              Text(
                'استكشف الحملات النشطة',
                style: AppTextStyles.font30BlackBold,
              ),
              SizedBox(height: 24),
              AppTextFormField(
                filColor: Color(0xFFE2E3E9),
                hintText: ' ....ابحث عن حملة معينة',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال نص للبحث';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),
              CasesBodyCubit(),
            ],
          ),
        ),
      ),
    );
  }
}
