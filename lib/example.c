int foo(int x) {
    return x + 1;
}

int bar(int x) {
    return foo(x) * 2;
}

int baz(int x) {
    if (x > 0)
        return bar(x);
    else
        return foo(x);
}

int main(int argc, char **argv) {
    return baz(argc);
}

