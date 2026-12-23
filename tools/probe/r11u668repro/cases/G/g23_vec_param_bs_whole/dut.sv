module sub (input logic a, output logic y);
  assign y = a;
endmodule
module top #(parameter logic [3:0] K = 4'b0101) (output logic y);
  sub u (.a(K[2]), .y(y));
endmodule
