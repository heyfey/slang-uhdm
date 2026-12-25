module top(output logic [15:0] y);
  logic [3:0] x = 8'h42;
  assign y = x;
endmodule
