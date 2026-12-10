module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  struct {word_u m [2]; logic z;} s;
endmodule
