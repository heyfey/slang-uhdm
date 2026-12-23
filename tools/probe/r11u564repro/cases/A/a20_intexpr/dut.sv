// pass 564 grid A a20_intexpr: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module dut(output int y);
  int a, b;
  var type(a+b) t;
  assign a = 1;
  assign b = 2;
  assign t = a + b;
  assign y = t;
endmodule
