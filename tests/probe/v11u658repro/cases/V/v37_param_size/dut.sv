module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  localparam int N = 3;
  word_u mem [N];
endmodule
