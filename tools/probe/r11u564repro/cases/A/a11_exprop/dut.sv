// pass 564 grid A a11_exprop: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module dut(input logic [5:0] a, input logic [5:0] b, output logic [5:0] y);
  var type(a+b) t;
  assign t = a + b;
  assign y = t;
endmodule
