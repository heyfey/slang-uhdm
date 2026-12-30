module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo #(.W(8'd12)) u1(.x(a), .y(b));
endmodule
