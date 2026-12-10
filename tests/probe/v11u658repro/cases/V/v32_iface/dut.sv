interface bus;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  word_u mem [4];
endinterface
module dut;
  bus b ();
endmodule
