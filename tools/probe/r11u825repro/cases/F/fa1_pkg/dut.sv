// § forInitPathBaseLhs825 abstains: a package-scoped for-init target (golden: int_var pv over `pv::x`)
package pv; int x; endpackage
module top(output int o);
  initial begin o = 0; for (pv::x = 0; pv::x < 3; pv::x++) o++; end
endmodule
