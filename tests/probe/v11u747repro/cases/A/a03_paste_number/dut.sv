`define N(d) d``0
module top(output logic [7:0] y);
  assign y = `N(1) + 8'd1;
endmodule
