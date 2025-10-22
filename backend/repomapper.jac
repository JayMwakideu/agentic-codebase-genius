walker RepoMapper {
    can build_tree(repo_path: str) -> str {
        tree = py_call("utils.build_file_tree", [repo_path]);
        report str(tree);  # Serialize as str for Jac (in real: use JSON)
    }

    can summarize_readme(repo_path: str) -> str {
        summary = py_call("utils.summarize_readme", []);
        # Pass repo_path implicitly via py
        report summary;
    }
}
