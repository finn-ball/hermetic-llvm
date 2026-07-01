load("@bazel_skylib//rules:write_file.bzl", "write_file")

def make_glibc_linker_script(name, lib_name, lib_version, additional_linker_inputs = []):
    write_file(
        name = name,
        out = "lib{lib}.so".format(lib = lib_name),
        # GROUP(file) is the same as INPUT(file) when there is just one file.
        # Keep one input per line so callers can add configurable inputs.
        content = ["GROUP(", "lib{lib}.so.{version}".format(
            lib = lib_name,
            version = lib_version,
        )] + additional_linker_inputs + [")"],
    )
    return name

def make_glibc_static_libm_linker_script(name, lib_version, target_compatible_with = None):
    write_file(
        name = name,
        out = "libm.a",
        content = [
            "GROUP(",
            "libm-{version}.a".format(version = lib_version),
            "libmvec.a",
            ")",
        ],
        target_compatible_with = target_compatible_with,
    )
    return name
