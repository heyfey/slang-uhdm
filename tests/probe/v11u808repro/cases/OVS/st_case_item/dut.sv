module top(input logic [3:0] s, output logic [3:0] o);
  always_comb case (s)
    2'b11 + 2'b01: o = 1;
    default: o = 2;
  endcase
endmodule
