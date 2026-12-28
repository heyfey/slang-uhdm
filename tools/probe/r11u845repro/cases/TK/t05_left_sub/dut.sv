module top #(parameter integer N = 2, localparam integer NB = N == 2 ? $clog2(N)-1 : 0) (output logic [NB:0] o);
  assign o = '0;
endmodule
