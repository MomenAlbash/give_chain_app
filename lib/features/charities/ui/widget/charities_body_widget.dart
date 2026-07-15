import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/core/widgets/custom_text_field_widget.dart';
import 'package:give_chain_app/features/charities/logic/cubit/get_charities_data/get_charities_data_cubit.dart';
import 'package:give_chain_app/features/charities/ui/widget/charities_body_cubit.dart';

class CharitiesBodyWidget extends StatefulWidget {
  const CharitiesBodyWidget({super.key});

  @override
  State<CharitiesBodyWidget> createState() => _CharitiesBodyWidgetState();
}

class _CharitiesBodyWidgetState extends State<CharitiesBodyWidget> {
  @override
  void initState() {
    super.initState();
    context.read<GetCharitiesDataCubit>().fetchCharitesData();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
          child: Column(
            children: [
              Text('استكشف الجمعيات', style: AppTextStyles.font30BlackBold),
              const SizedBox(height: 24),
              AppTextFormField(
                filColor: const Color(0xFFE2E3E9),
                hintText: ' ....ابحث عن جمعية معينة',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال نص للبحث';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              const CharitiesBodyCubit(),
            ],
          ),
        ),
      ),
    );
  }
}
