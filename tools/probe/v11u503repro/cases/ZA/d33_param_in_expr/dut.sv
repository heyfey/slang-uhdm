module top(output logic [7:0] o);
  parameter logic [7:0] P = 4'bx1;
  assign o = P | 8'd0;
endmodule
