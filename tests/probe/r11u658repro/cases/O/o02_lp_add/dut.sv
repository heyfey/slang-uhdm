module sync #(parameter int NumCopies = 1) ();
endmodule
module dut;
  localparam int N = 3;
  sync #(.NumCopies(N+2)) u ();
endmodule
