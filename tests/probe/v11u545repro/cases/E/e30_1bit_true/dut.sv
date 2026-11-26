module top #(parameter bit P = 1) (input logic x, output logic o);
  assign o = P ? 1'b1 : x;
endmodule
