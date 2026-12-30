module top #(parameter logic [7:0] P = 3) (input logic a, input logic c, input logic [3:0] v, output logic b);
  foo #(.W(P + 1)) u1(.x(a), .y(b));
endmodule
