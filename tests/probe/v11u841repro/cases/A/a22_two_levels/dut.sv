module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module mid #(parameter M = 1) (input logic [7:0] x, output logic [7:0] y);
  sub u(.a(M + 1), .y(y));
endmodule
module top(input logic [7:0] x, output logic [7:0] y);
  mid #(.M(4)) m(.x(x), .y(y));
endmodule
