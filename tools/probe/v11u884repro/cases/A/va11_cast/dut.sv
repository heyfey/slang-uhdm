module sub (input int x);
endmodule
module top #(parameter P = 1) (input logic a, output logic o);
  wire w;
  sub u [2] (.x(int'(1)));
endmodule
