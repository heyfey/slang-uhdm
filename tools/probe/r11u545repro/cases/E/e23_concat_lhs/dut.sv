module top #(parameter int P = 0) (input logic [1:0] x, output logic a, output logic b);
  assign {a, b} = (P != 0) ? {x[0], x[1]} : 2'b10;
endmodule
