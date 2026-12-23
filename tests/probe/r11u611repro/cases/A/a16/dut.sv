module sub #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [7:0] x, output logic [7:0] y);
  d_t q;
  assign q = x;
  assign y = q;
endmodule
module dut (input logic [7:0] x, output logic [7:0] y);
  sub #(.d_t(logic [7:0])) u1 (.x(x), .y(y));
endmodule
