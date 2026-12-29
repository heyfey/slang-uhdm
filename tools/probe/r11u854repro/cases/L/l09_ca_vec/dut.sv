module top(input logic [3:0] x, output logic z);
  assign z = x matches 5 ? 0 : 1;
endmodule
