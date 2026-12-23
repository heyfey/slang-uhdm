parameter int UP = 5;
module top(output logic [7:0] o);
  assign o[3:0] = UP;
  assign o[7:4] = 4'd0;
endmodule
