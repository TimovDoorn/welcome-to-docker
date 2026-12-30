import { render, screen } from "@testing-library/react";
import "@testing-library/jest-dom";
import App from "./App";

// Replace the confetti animation with nothing, like mocker.patch in pytest
jest.mock("./Confetti", () => () => null);

test("shows the success message", () => {
  render(<App />);

  expect(
    screen.getByText(/You configured your Docker environment/i),
  ).toBeInTheDocument();

  expect(screen.getByText(/Congratulations/i)).toBeInTheDocument();
});
