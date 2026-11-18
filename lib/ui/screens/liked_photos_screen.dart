import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reaxit/api/api_repository.dart';
import 'package:reaxit/blocs/detail_state.dart';
import 'package:reaxit/blocs/list_state.dart';
import 'package:reaxit/blocs/photos_cubit.dart';
import 'package:reaxit/models/photo.dart';
import 'package:reaxit/ui/widgets/album_photo_grid.dart';
import 'package:reaxit/ui/widgets/app_bar.dart';
import 'package:reaxit/ui/widgets/paginated_scroll_view.dart';

typedef PhotosState = DetailState<InnerListState<AlbumPhoto>>;

class LikedPhotosScreen extends StatelessWidget {
  const LikedPhotosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ThaliaAppBar(title: const Text('LIKED PHOTOS')),
      body: BlocProvider(
        create: (context) =>
            LikedPhotosCubit(RepositoryProvider.of<ApiRepository>(context))
              ..load(),
        child: PaginatedScrollView<LikedPhotosCubit, AlbumPhoto>(
          resultsBuilder: (context, photos) => [
            AlbumPhotoGrid<LikedPhotosCubit>(
              createCubit: (api) => LikedPhotosCubit(api),
              photos: photos,
            )
          ],
        ),
      ),
      // createCubit: (api) => LikedPhotosCubit(api),
    );
  }
}