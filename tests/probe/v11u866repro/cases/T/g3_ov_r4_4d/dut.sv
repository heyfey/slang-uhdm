module top(input logic a, input logic [3:0] v, output logic b);
  parameter [3:0] P = 4'd2;
  foo #(.W(P)) u1(.x(a));
endmodule
