import 'package:flutter/material.dart';
import 'package:flutter_application_4/model/usercomment.dart';
import 'package:flutter_application_4/model/userpost.dart';

class CommentsView extends StatefulWidget {
  final Userpost userpost;
  final Function(Userpost) onCommentsUpdated;

  const CommentsView({
    super.key,
    required this.userpost,
    required this.onCommentsUpdated,
  });

  @override
  State<CommentsView> createState() => _CommentsViewState();
}

class _CommentsViewState extends State<CommentsView> {
  final TextEditingController _commentController = TextEditingController();
  late List<Usercomment> _comments;

  @override
  void initState() {
    super.initState();
    _comments = List.from(widget.userpost.comments);
  }

  void _addComment() {
    if (_commentController.text.trim().isNotEmpty) {
      setState(() {
        _comments.add(
          Usercomment(
            commenterImg: 'assets/pfp.jpg',
            commenterName: 'Dave Damondamon',
            commenterTime: 'Just now',
            commenterContent: _commentController.text.trim(),
          ),
        );
      });

      // Update the post with new comments
      final updatedPost = Userpost(
        userimg: widget.userpost.userimg,
        username: widget.userpost.username,
        time: widget.userpost.time,
        postcontent: widget.userpost.postcontent,
        postimg: widget.userpost.postimg,
        numcomments: _comments.length.toString(),
        numshare: widget.userpost.numshare,
        isLiked: widget.userpost.isLiked,
        comments: _comments,
      );

      widget.onCommentsUpdated(updatedPost);
      _commentController.clear();
    }
  }

  Widget _buildComment(Usercomment comment) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage(comment.commenterImg),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        comment.commenterName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(comment.commenterContent),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  comment.commenterTime,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comments'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _comments.length,
              itemBuilder: (context, index) {
                return _buildComment(_comments[index]);
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                    ),
                    onSubmitted: (_) => _addComment(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _addComment,
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}