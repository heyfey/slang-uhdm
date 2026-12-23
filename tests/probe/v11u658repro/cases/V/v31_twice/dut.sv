package defs;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
endpackage
module sub;
  defs::word_u mem [4];
endmodule
module dut;
  sub a ();
  sub b ();
endmodule
