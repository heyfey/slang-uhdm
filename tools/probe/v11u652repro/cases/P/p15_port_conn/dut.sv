module leaf (input logic [7:0] p, output logic [7:0] w);
  assign w = p;
endmodule
module wrap (output logic [7:0] w);
  localparam int A = 5;
  leaf l (.p(A[3:0] + 1), .w(w));
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
