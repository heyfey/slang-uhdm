// pass 564 grid A a03_typedefvar: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module dut(output logic [3:0] y);
  typedef logic [3:0] nib_t;
  nib_t x;
  var type(x) t;
  assign x = 4'h5;
  assign t = x;
  assign y = t;
endmodule
