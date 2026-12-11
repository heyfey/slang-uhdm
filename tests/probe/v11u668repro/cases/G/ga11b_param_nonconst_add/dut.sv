module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top #(parameter logic [3:0] K = 4'b0101)(input logic [3:0] s, output logic y);
  child u(.a(s + K[3:0]), .y(y));
endmodule
