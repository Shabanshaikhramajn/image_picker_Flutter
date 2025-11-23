import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_ipker/bloc/countr/counter_bloc.dart';
import 'package:image_ipker/bloc/countr/counter_state.dart';
import 'package:image_ipker/bloc/posts/posts_block.dart';
import 'package:image_ipker/bloc/posts/posts_events.dart';
import 'package:image_ipker/bloc/posts/posts_state.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<PostsBlock>().add(PostsFetched());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          BlocBuilder<CounterBloc,CounterState>(
            builder: (context, state) {
              return Text('${state.number}');
            },
          ),
        ],
      ),
      body: BlocBuilder<PostsBlock, PostsState>(
        builder: (context, state) {
          if (state.postStatus == PostStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.postStatus == PostStatus.success) {
            return ListView.builder(
              itemCount: state.postModelList.length,
              itemBuilder: (context, index) {
                final item = state.postModelList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        item.name.isNotEmpty ? item.name[0].toUpperCase() : '?',
                      ),
                    ),
                    title: Text(item.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.email),
                        const SizedBox(height: 4),
                        Text(item.body),
                        InkWell(
                          onTap: () {
                            context.read<PostsBlock>().add(PostsDeleted(index));
                          },
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Icon(Icons.delete, color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('No data found'));
        },
      ),
    );
  }
}
