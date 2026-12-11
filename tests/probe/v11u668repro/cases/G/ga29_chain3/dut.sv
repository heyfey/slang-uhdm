module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module m2 #(parameter logic [3:0] K = 0)(input logic [3:0] s, output logic y);
  child u(.a(s & K[3:0]), .y(y));
endmodule
module m1 #(parameter logic [3:0] K = 0)(input logic [3:0] s, output logic y);
  m2 #(.K(K)) n(.s(s), .y(y));
endmodule
module top(input logic [3:0] s, output logic y);
  m1 #(.K(4'b0110)) n(.s(s), .y(y));
endmodule
