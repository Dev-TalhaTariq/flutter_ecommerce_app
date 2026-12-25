import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_ecommerce_app/customer_app/features/profile/controllers/address_controller.dart';
import 'package:new_ecommerce_app/customer_app/features/profile/models/address_model.dart';
import 'package:new_ecommerce_app/customer_app/features/profile/presentation/widgets/address_form_actions.dart';
import 'package:new_ecommerce_app/customer_app/features/profile/presentation/widgets/address_form_fields.dart';
import 'package:new_ecommerce_app/shared/constants/app_colors.dart';
import 'package:new_ecommerce_app/shared/constants/app_spacing.dart';

class AddressFormSheet extends StatefulWidget {
  final AddressModel? existing;

  const AddressFormSheet({super.key, this.existing});

  static Future<void> open({AddressModel? existing}) {
    return Get.bottomSheet(
      AddressFormSheet(existing: existing),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  @override
  State<AddressFormSheet> createState() => _AddressFormSheetState();
}

class _AddressFormSheetState extends State<AddressFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _label = TextEditingController();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _line = TextEditingController();
  final _city = TextEditingController();
  final _state = TextEditingController();
  final _postal = TextEditingController();
  final _country = TextEditingController();
  bool _isDefault = false;

  bool get _isEdit => widget.existing != null;

  List<TextEditingController> get _controllers => [
    _label,
    _name,
    _phone,
    _line,
    _city,
    _state,
    _postal,
    _country,
  ];

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    if (existing == null) return;
    _label.text = existing.label;
    _name.text = existing.fullName;
    _phone.text = existing.phone;
    _line.text = existing.addressLine;
    _city.text = existing.city;
    _state.text = existing.state;
    _postal.text = existing.postalCode;
    _country.text = existing.country;
    _isDefault = existing.isDefault;
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final controller = AddressController.instance;

    final model = (widget.existing ?? AddressModel.empty()).copyWith(
      label: _label.text.trim(),
      fullName: _name.text.trim(),
      phone: _phone.text.trim(),
      addressLine: _line.text.trim(),
      city: _city.text.trim(),
      state: _state.text.trim(),
      postalCode: _postal.text.trim(),
      country: _country.text.trim(),
      isDefault: _isDefault,
    );

    final saved = _isEdit
        ? await controller.updateAddress(model)
        : await controller.addAddress(model);
    if (saved) Get.back();
  }

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;
    final bottomPadding = math.max(
      MediaQuery.viewInsetsOf(context).bottom,
      MediaQuery.paddingOf(context).bottom,
    );

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.lg + bottomPadding,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.border(context),
                    borderRadius: AppSpacing.brPill,
                  ),
                ),
              ),
              Text(
                _isEdit ? "Edit Address" : "Add New Address",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              AddressFormFields(
                label: _label,
                name: _name,
                phone: _phone,
                addressLine: _line,
                city: _city,
                state: _state,
                postalCode: _postal,
                country: _country,
                onCountrySubmitted: _save,
              ),
              AddressFormActions(
                isDefault: _isDefault,
                onDefaultChanged: (value) => setState(() => _isDefault = value),
                buttonLabel: _isEdit ? "Save Changes" : "Add Address",
                isSaving: controller.isSaving,
                onSave: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
