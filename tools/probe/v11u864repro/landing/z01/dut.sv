module leaf(input logic a, input logic [1:0] b, output logic y);
  assign y = a ^ b[0];
endmodule
module top(input logic a, input logic [1:0] b, output logic [2:0] y);
  leaf u [2:0] (.a, .b, .y(y));
endmodule
