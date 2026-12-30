module top #(parameter P = 3) (input logic a, input logic c, input logic [3:0] v, output logic b);
  foo #(.W(P)) u1(.x(a), .y(b));
endmodule
