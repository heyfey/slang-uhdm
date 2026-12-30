module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  foo #(.W(8'b1010_0101)) u1(.x(a), .y(b));
endmodule
