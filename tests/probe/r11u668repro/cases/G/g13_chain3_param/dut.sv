module sub (input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module mid #(parameter logic [3:0] K = 4'b0000) (output logic y);
  sub s (.a(K[2:1]), .y(y));
endmodule
module top (output logic y);
  mid #(.K(4'b0110)) m (.y(y));
endmodule
