import 'package:bongocart/core/utils/avatar_image.dart';
import 'package:bongocart/core/utils/show_snackbar.dart';
import 'package:bongocart/core/widgets/add_item_dialog.dart';
import 'package:bongocart/core/widgets/item_action_dialog.dart';
import 'package:bongocart/feature/brand/brand_model.dart';
import 'package:bongocart/feature/brand/cubit/brand_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrandsPage extends StatefulWidget {
  const BrandsPage({super.key});

  @override
  State<BrandsPage> createState() => _BrandsPageState();
}

class _BrandsPageState extends State<BrandsPage> {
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
                    "List of Brands",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ),
              SizedBox(
                child: BlocConsumer<BrandCubit, BrandState>(
                  listener: (context, brandState) {
                    if (brandState is BrandError) {
                      return showSnackbar("Error updating");
                    }
                  },
                  builder: (context, brandState) {
                    final brands = brandState is BrandLoaded
                        ? brandState.brands
                        : const <BrandModel>[];
                    final selectedBrand = brandState is BrandLoaded
                        ? brandState.selectedBrand
                        : null;
                    final isLoading =
                        brandState is BrandInitial ||
                        brandState is BrandLoading;
                    final errorMessage = brandState is BrandError
                        ? brandState.message
                        : null;
                    return ListView.separated(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final brand = brands[index];
                        return ListTile(
                          leading: AvatarImage(
                            imageUrl: brand.imageUrl,
                            size: 45,
                          ),
                          title: Text(brand.name),
                          trailing: const Icon(Icons.more_vert),
                          onTap: () => _onBrandTap(brand),
                        );
                      },
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemCount: brands.length,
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

  Future<void> _onBrandTap(BrandModel brand) async {
    final action = await showItemActionDialog(context, itemName: brand.name);

    if (!mounted || action == null) return;

    switch (action) {
      case ItemAction.edit:
        await _editBrand(brand);
        break;

      case ItemAction.delete:
        await _deleteBrand(brand);
        break;
    }
  }

  Future<void> _editBrand(BrandModel brand) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => AddItemDialog(
        title: 'Edit Brand',
        submitText: 'Update Brand',
        initialValues: {'name': brand.name, 'imageUrl': brand.imageUrl ?? ''},
        fields: const [
          AddItemField(key: 'name', label: 'Brand Name', required: true),
          AddItemField(
            key: 'imageUrl',
            label: 'Image URL',
            keyboardType: TextInputType.url,
          ),
        ],
      ),
    );

    if (result == null || !mounted) return;

    context.read<BrandCubit>().updateBrand(
      id: brand.id,
      name: result['name']!,
      imageUrl: result['imageUrl'].toString(),
    );
  }

  Future<void> _deleteBrand(BrandModel brand) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Brand'),
        content: Text('Are you sure you want to delete "${brand.name}"?'),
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

    context.read<BrandCubit>().deleteBrand(id: brand.id);
  }

  Future<void> _showAddBrandDialog(BuildContext context) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) {
        return AddItemDialog(
          title: "Add New Brand",
          fields: [
            AddItemField(
              key: "name",
              label: "Brand Name",
              hint: "Enter Brand Name",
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
    context.read<BrandCubit>().addBrand(
      name: result['name']!,
      imageUrl: result['imageUrl']!,
    );
  }
}
