module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top #(parameter logic [3:0] K = 4'b0101)(output logic y);
  child u(.a(K[3:0] + 'h1), .y(y));
endmodule
