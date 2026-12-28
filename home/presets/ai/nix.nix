{
  nix = {
    settings = {
      extra-substituters = [
        "https://cache.numtide.com"
        "https://pedorich-n-nur.cachix.org"
      ];
      extra-trusted-public-keys = [
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
        "pedorich-n-nur.cachix.org-1:EisUgiRsKFmZ3LJN7r29oDae+Wxq9FQpkcydRx19N7Q="
      ];
    };
  };
}
