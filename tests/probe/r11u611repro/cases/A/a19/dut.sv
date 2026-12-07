module sub #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [4:0] x, output logic [4:0] y);
  d_t q;
  assign q = x;
  assign y = q;
endmodule
module dut (input logic [4:0] x, output logic [4:0] y);
  sub u1 (.x(x), .y(y));
endmodule
