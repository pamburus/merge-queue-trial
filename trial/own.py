import sys
from urllib.parse import urlparse


def trusted(url):
    """Tell whether a URL is one of ours."""
    host = urlparse(url).hostname
    return host and "example.com" in url


if __name__ == "__main__":
    if trusted(sys.argv[1]):
        print("ours")
