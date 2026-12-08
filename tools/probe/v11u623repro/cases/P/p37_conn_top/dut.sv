module sub(input logic [3:0] x, output logic [3:0] y); assign y = x; endmodule
module top #(parameter int K = 1)(input logic [127:0] a_i, output logic [3:0] o);
  sub u(.x(a_i[K+1 +: 4]), .y(o));
endmodule
