module top #(parameter integer N = 2) (input logic [3:0] s, output logic o);
  localparam integer NB = N == 1 ? 0 : N-1;
  assign o = s[NB];
endmodule
