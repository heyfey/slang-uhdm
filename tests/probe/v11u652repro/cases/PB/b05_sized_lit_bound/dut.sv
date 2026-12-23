module wrap (output logic [7:0] w);
  localparam int A = 5;
  assign w = A[4'd3:0] + 1;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
