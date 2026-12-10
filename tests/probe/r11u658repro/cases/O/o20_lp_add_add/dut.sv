module sync #(parameter int NumCopies = 1) ();
endmodule
module dut;
  localparam int N = 3;
  sync #(.NumCopies(1+N+1)) u ();
endmodule
