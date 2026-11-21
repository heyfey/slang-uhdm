// v11u500 attack: two signals over two type parameters in one $bits sum, and the same signal twice.
module leaf #(parameter type a_t = logic [4:0], parameter type b_t = logic [1:0]) (input a_t x, input b_t y, output logic o);
  localparam int S = $bits(x) + $bits(y);
  localparam int T = $bits(x) * $bits(x);
  assign o = x[0] ^ y[0];
endmodule
module dut(input logic [4:0] i, input logic [1:0] j, input logic [6:0] k, output logic o1, o2);
  leaf u1 (.x(i), .y(j), .o(o1));
  leaf #(.a_t(logic [6:0])) u2 (.x(k), .y(j), .o(o2));
endmodule
