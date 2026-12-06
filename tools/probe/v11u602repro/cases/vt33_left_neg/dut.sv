module top(output logic o);
  localparam bit [-1:-3] P = 3'b101;
  assign o = P[-2];
endmodule
