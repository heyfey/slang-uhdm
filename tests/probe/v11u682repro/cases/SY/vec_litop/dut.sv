module top(input logic [7:0] i, output logic [63:0] o);
  assign o[0 + 1] = i[0];
endmodule
