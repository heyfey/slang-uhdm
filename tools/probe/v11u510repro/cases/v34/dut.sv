module top #(parameter type T = logic) (input wire T [3:0] d, output wire T [3:0] q);
  assign q = d;
endmodule
