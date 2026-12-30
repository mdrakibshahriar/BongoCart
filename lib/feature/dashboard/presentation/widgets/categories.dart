import 'package:bongocart/core/utils/avatar_image.dart';
import 'package:bongocart/core/utils/show_snackbar.dart';
import 'package:bongocart/core/widgets/add_item_dialog.dart';
import 'package:bongocart/core/widgets/item_action_dialog.dart';
import 'package:bongocart/feature/category/cate_model.dart';
import 'package:bongocart/feature/category/cubit/cate_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 50.h,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.inversePrimary,
                ),
                child: Center(
                  child: Text(
                    "List of Categories",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),
              SizedBox(
                child: BlocConsumer<CateCubit, CateState>(
                  listener: (context, cateState) {
                    if (cateState is CateError) {
                      return showSnackbar("Error updating");
                    }
                  },
                  builder: (context, cateState) {
                    final categories = cateState is CateLoaded
                        ? cateState.cates
                        : const <CateModel>[];
                    final selectedCate = cateState is CateLoaded
                        ? cateState.selectedCate
                        : null;
                    final isLoading =
                        cateState is CateInitial || cateState is CateLoading;
                    final errorMessage = cateState is CateError
                        ? cateState.message
                        : null;
                    return ListView.separated(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        return ListTile(
                          leading: AvatarImage(
                            imageUrl: category.imageUrl,
                            size: 45,
                          ),
                          title: Text(category.name),
                          trailing: const Icon(Icons.more_vert),
                          onTap: () => _onBrandTap(category),
                        );
                      },
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemCount: categories.length,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: FloatingActionButton(
            onPressed: () {
              _showAddBrandDialog(context);
            },
            tooltip: "Add Brand",
            child: Icon(Icons.add),
          ),
        ),
      ],
    );
  }

  Future<void> _onBrandTap(CateModel category) async {
    final action = await showItemActionDialog(context, itemName: category.name);

    if (!mounted || action == null) return;

    switch (action) {
      case ItemAction.edit:
        await _editCategory(category);
        break;

      case ItemAction.delete:
        await _deleteCategory(category);
        break;
    }
  }

  Future<void> _editCategory(CateModel cate) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => AddItemDialog(
        title: 'Edit Category',
        submitText: 'Update Category',
        initialValues: {'name': cate.name, 'imageUrl': cate.imageUrl ?? ''},
        fields: const [
          AddItemField(key: 'name', label: 'Category Name', required: true),
          AddItemField(
            key: 'imageUrl',
            label: 'Image URL',
            keyboardType: TextInputType.url,
          ),
        ],
      ),
    );

    if (result == null || !mounted) return;

    context.read<CateCubit>().updateCate(
      id: cate.id,
      name: result['name']!,
      imageUrl: result['imageUrl'].toString(),
    );
  }

  Future<void> _deleteCategory(CateModel cate) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Category'),
        content: Text('Are you sure you want to delete "${cate.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    context.read<CateCubit>().deleteCate(id: cate.id);
  }

  Future<void> _showAddBrandDialog(BuildContext context) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) {
        return AddItemDialog(
          title: "Add New Category",
          fields: [
            AddItemField(
              key: "name",
              label: "Category Name",
              hint: "Enter Category Name",
              required: true,
            ),
            AddItemField(
              key: 'imageUrl',
              label: 'Image URL',
              hint: 'https://example.com/logo.png',
              keyboardType: TextInputType.url,
            ),
          ],
        );
      },
    );

    if (result == null || !mounted) return;
    context.read<CateCubit>().addCate(
      name: result['name']!,
      imageUrl: result['imageUrl']!,
    );
  }
}
