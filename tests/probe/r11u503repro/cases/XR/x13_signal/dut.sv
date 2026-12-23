module top(input logic [7:0] a, output logic [7:0] o);
  assign o = a ^ 8'h0F;
endmodule
