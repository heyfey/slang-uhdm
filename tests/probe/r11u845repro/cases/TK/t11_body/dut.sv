module top #(parameter integer N = 2) (output logic [7:0] o);
  localparam integer NB = N == 1 ? 0 : $clog2(N)-1;
  assign o = NB;
endmodule
