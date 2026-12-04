// pass 564 grid A a18_lparam_var (§ typeOpNameTakesDeclTs564); README: tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, output logic [5:0] y);
  localparam type AT = type(a);
  var type(a) t;
  AT u;
  assign t = a;
  assign u = t;
  assign y = u;
endmodule
