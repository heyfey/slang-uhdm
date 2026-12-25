module top #(parameter integer N = 2,
             localparam integer NB = N == 2 ? 0 : $clog2(N)-1)
            (input logic [NB:0] s, output logic o);
  assign o = s[0];
endmodule
