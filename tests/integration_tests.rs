//! Integration tests for {{project_name}}.

use {{project_name_underscores}}_core::CoreError;

#[test]
fn test_core_error_display() {
    let error = CoreError::InvalidConfig("test".to_string());
    assert_eq!(error.to_string(), "Invalid configuration: test");
}

#[tokio::test]
async fn test_placeholder() {
    // TODO: Add integration tests
    assert!(true);
}