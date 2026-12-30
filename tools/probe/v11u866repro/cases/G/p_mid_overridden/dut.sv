module mid #(parameter Q = 1)(input logic a);
  foo u1(.x(Q));
endmodule
module top(input logic a, output logic b);
  mid #(.Q(3)) m(.a(a));
endmodule
