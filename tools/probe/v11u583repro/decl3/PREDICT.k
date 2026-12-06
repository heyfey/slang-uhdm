# batch k, the package definition listing's element, predicted by the local-alias rule
# before the batch was run (bare = golden leaves it untyped, typed = golden types it)
k01_three_members_alias bare(a,c)
k02_two_pkgs_two_aliases D.a bare; s::E.b typed (ref s)
k03_local_alias_of_other_alias bare
k06_param_base_localparam_reader bare
k07_two_readers_mixed bare (all three reads)
k08_logic_signed_alias bare
k09_signed_struct_read_b bare
k12_reader_pkg_imports_alias_pkg typed (holder in s, reader in p)
k13_typeparam_of_alias2 bare
k15_alias_reads_direct_holder typed (holder B0 cfg_t)
k18_mod_unpacked_alias module: typed (no definition listing)
k21_scoped_read_own_alias bare
k21c_scoped_read_own_direct typed (ref p)
k22_alias_after_import bare
k23_forward_then_alias bare
k24_nested_reader_alias_base bare
k26_hex_alias bare
k27_enum_only_alias bare
k28_localparam_type_alias bare
k29_mod_port_reader_pkg_alias module: typed
k30_two_insts_alias_ovr module: typed
k31_unit_alias_two $unit: not walked by the law
k32_ifc_param_port_alias interface: typed
k33_gen_alias_in_gen generate: not walked by the law
k34_alias_pkg_reader_mod_and_pkg p: bare; module: typed
k35_typedef_struct_named_like_alias typed (alias_t is the struct typedef)
k36_reader_alias_base_typeparam_struct typed
