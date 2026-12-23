// r11u495 grid SI, cell si03: controls — a literal `[2]`, literal arithmetic
// `[1+1]` and a range `[0:R-1]` interface-array port (always full).
interface si03_if ();
  logic v;
  modport mp (output v);
endinterface
module si03_leaf #(parameter int R = 2) (si03_if.mp a [2], si03_if.mp b [1+1], si03_if.mp c [0:R-1]);
endmodule
module si03_port_lit;
  si03_if x [2] ();
  si03_if y [2] ();
  si03_if z [2] ();
  si03_leaf u (.a(x), .b(y), .c(z));
endmodule
