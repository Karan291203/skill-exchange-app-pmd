import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/skill.dart';

class RequestsScreen extends StatefulWidget {
  const RequestsScreen({super.key});

  @override
  State<RequestsScreen> createState() =>
      _RequestsScreenState();
}

class _RequestsScreenState
    extends State<RequestsScreen> {

  List<Skill> requests = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadRequests();
  }

  // =========================
  // LOAD SQLITE DATA
  // =========================
  Future<void> loadRequests() async {
    final data =
        await DatabaseHelper.instance.getSkills();

    setState(() {
      requests = data;
      isLoading = false;
    });
  }

  // =========================
  // ACCEPT REQUEST
  // =========================
  void acceptRequest(Skill skill) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "${skill.title} request accepted",
        ),
      ),
    );
  }

  // =========================
  // REJECT REQUEST
  // =========================
  Future<void> rejectRequest(int id) async {
    await DatabaseHelper.instance.deleteSkill(id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Request rejected"),
      ),
    );

    loadRequests();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue,
              Colors.purple,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                // =========================
                // TITLE
                // =========================
                const Text(
                  "Requests 💬",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                // =========================
                // LOADING
                // =========================
                if (isLoading)
                  const Expanded(
                    child: Center(
                      child:
                          CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    ),
                  )

                // =========================
                // EMPTY STATE
                // =========================
                else if (requests.isEmpty)
                  const Expanded(
                    child: Center(
                      child: Text(
                        "No requests found",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  )

                // =========================
                // REQUEST LIST
                // =========================
                else
                  Expanded(
                    child: ListView.builder(
                      itemCount: requests.length,

                      itemBuilder:
                          (context, index) {
                        final req =
                            requests[index];

                        return buildRequestCard(
                            req);
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =========================
  // REQUEST CARD
  // =========================
  Widget buildRequestCard(Skill req) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        children: [

          // =========================
          // ICON
          // =========================
          CircleAvatar(
            backgroundColor:
                Colors.orange.withOpacity(0.15),

            child: const Icon(
              Icons.message,
              color: Colors.orange,
            ),
          ),

          const SizedBox(width: 15),

          // =========================
          // TEXT
          // =========================
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Text(
                  req.title,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  req.description,
                ),

                const SizedBox(height: 5),

                Text(
                  "Category: ${req.category}",
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          // =========================
          // ACTION BUTTONS
          // =========================
          Row(
            children: [

              // ACCEPT
              Container(
                decoration: BoxDecoration(
                  color:
                      Colors.green.withOpacity(
                          0.15),
                  shape: BoxShape.circle,
                ),

                child: IconButton(
                  icon: const Icon(
                    Icons.check,
                    color: Colors.green,
                  ),

                  onPressed: () {
                    acceptRequest(req);
                  },
                ),
              ),

              const SizedBox(width: 5),

              // REJECT
              Container(
                decoration: BoxDecoration(
                  color:
                      Colors.red.withOpacity(
                          0.15),
                  shape: BoxShape.circle,
                ),

                child: IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: Colors.red,
                  ),

                  onPressed: () {
                    if (req.id != null) {
                      rejectRequest(req.id!);
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}