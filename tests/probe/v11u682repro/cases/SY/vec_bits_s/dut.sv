module top(input logic [7:0] i, output logic [63:0] o);
  assign o[$bits(1'b0)] = i[0];
endmodule
