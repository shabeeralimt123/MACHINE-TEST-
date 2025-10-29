class GithubUser {
  final String login;
  final String name;
  final String bio;
  final int publicRepos;
  final String avatarUrl;

  GithubUser({
    required this.login,
    required this.name,
    required this.bio,
    required this.publicRepos,
    required this.avatarUrl,
  });

  factory GithubUser.fromJson(Map<String, dynamic> json) {
    return GithubUser(
      login: json['login'] ?? '',
      name: json['name'] ?? json['login'] ?? 'Unknown User',
      bio: json['bio'] ?? 'No bio available',
      publicRepos: json['public_repos'] ?? 0,
      avatarUrl: json['avatar_url'] ?? '',
    );
  }
}