parameter int UP = 5;
module top(input logic s, output logic [7:0] o);
  assign o = s ? UP : 8'd0;
endmodule
