module top(input logic [3:0] x, output logic z);
  assign z = x matches 5 ? 1'b0 : 1'b1;
endmodule
