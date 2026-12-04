// pass 564 grid A a12_typedefname: residue or out-of-scope form, see tools/probe/r11u564repro/README.md
module dut(output logic [3:0] y);
  typedef logic [3:0] nib_t;
  var type(nib_t) t;
  assign t = 4'h3;
  assign y = t;
endmodule
