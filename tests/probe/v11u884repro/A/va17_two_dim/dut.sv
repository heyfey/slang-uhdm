module sub (input logic x);
endmodule
module top #(parameter P = 1) (input logic a, output logic o);
  wire w;
  sub u [2][2] (.x(1'b1));
endmodule
