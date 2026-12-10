module wrap (input logic [7:0] x, output logic [7:0] w);
  localparam int A = 5;
  localparam int B = 9;
  assign w = A[3:0] * B[3:0];
endmodule
module dut (input logic [7:0] x, output logic [7:0] w, output logic [7:0] w2);
  wrap u (.x(x), .w(w));
endmodule
