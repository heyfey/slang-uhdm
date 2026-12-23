module dut;
  typedef union packed {bit [7:0] lo; bit [7:0] hi;} word_u;
  for (genvar i = 0; i < 3; i++) begin : g
    word_u mem [4];
  end
endmodule
