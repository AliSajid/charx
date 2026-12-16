fn main() {
    let input = "Rust 2026!";

    let matches: Vec<&str> = input.matches(charx::is_ascii_alphanumeric).collect();

    println!("{matches:?}");
}
