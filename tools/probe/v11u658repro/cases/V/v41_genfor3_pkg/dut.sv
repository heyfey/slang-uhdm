package defs;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
endpackage
module dut;
  for (genvar i = 0; i < 3; i++) begin : g
    defs::word_u mem [4];
  end
endmodule
