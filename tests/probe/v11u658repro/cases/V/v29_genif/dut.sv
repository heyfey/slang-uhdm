module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  if (1) begin : g
    word_u mem [4];
  end
endmodule
