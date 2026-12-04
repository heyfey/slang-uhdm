// pass 564 grid A a10_paramval: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module dut(output logic [31:0] y);
  parameter P = 3;
  var type(P) t;
  assign t = P;
  assign y = t;
endmodule
