module wrap #(parameter int A = 5) (input logic [7:0] x, output logic [7:0] w);
  assign w = A[3:0] + 1;
endmodule
module dut (input logic [7:0] x, output logic [7:0] w, output logic [7:0] w2);
  wrap #(.A(9)) u (.x(x), .w(w));
endmodule
