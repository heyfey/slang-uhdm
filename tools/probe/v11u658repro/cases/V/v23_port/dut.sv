package defs;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
endpackage
module dut (input defs::word_u mem [4]);
endmodule
