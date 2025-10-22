#!/usr/bin/env bash

# Check if .env file exists
if [[ -f ".env" ]]; then
  echo ".env file found. Loading..."
  
  # Load .env safely (ignores comments and empty lines)
  set -o allexport
  source <(grep -v '^#' .env | xargs -d '\n')
  set +o allexport

  # Assign .env variable "test" to a bash variable
  my_var="$test"

  echo "Value of test: $my_var"

  TEMPLATE="bedin"
  BEDIN_NEXT_PUBLIC_DOMAIN="https://bedin.example.com"

  # Build the variable name dynamically
  VAR_NAME="$(echo "${TEMPLATE^^}_NEXT_PUBLIC_DOMAIN")"

  # Get its value using indirect expansion
  VALUE="${!VAR_NAME}"

  # Print the result
  echo "Template: $TEMPLATE"
  echo "Resolved variable name: $VAR_NAME"
  echo "Resolved value: $VALUE"
else
  echo ".env file not found."
fi
