module top(input logic [7:0] a, output logic o);
  localparam [7:0] p = 5;
  always_comb case (a) p: o = 1; default: o = 0; endcase
endmodule
