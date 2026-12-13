import torch
import transformers


def main() -> None:
    x = torch.tensor([1.0, 2.0, 3.0])
    assert x.sum().item() == 6.0
    assert transformers.__version__

    print("Python ML devshell OK: torch", torch.__version__)


if __name__ == "__main__":
    main()
