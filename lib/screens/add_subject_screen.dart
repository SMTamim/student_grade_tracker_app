import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../providers/add_subject_form_provider.dart';
import '../providers/grade_tracker_provider.dart';

class AddSubjectScreen extends StatelessWidget {
  const AddSubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AddSubjectFormProvider>(
      create: (_) => AddSubjectFormProvider(),
      child: const _AddSubjectView(),
    );
  }
}

class _AddSubjectView extends StatelessWidget {
  const _AddSubjectView();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Consumer<AddSubjectFormProvider>(
            builder: (BuildContext context, AddSubjectFormProvider form, _) {
              return Form(
                key: form.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text(
                      'Add New Subject',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Enter a subject name and mark from 0 to 100.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: form.nameController,
                      decoration: const InputDecoration(
                        labelText: 'Subject Name',
                        hintText: 'Example: Mathematics',
                        prefixIcon: Icon(Icons.menu_book_outlined),
                      ),
                      textInputAction: TextInputAction.next,
                      validator: form.validateName,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: form.markController,
                      decoration: const InputDecoration(
                        labelText: 'Mark',
                        hintText: 'Example: 85',
                        prefixIcon: Icon(Icons.grade_outlined),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      textInputAction: TextInputAction.done,
                      validator: form.validateMark,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () => _submitForm(context, form),
                      icon: const Icon(Icons.add_circle_outline),
                      label: const Text('Add Subject'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _submitForm(BuildContext context, AddSubjectFormProvider form) {
    if (!form.validate()) {
      return;
    }

    context.read<GradeTrackerProvider>().addSubject(
          form.subjectName,
          form.subjectMark,
        );
    form.clearForm();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Subject added successfully')),
    );
  }
}
