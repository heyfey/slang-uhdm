module sub #(parameter P = 1) (input logic [7:0] a, output logic [7:0] y);
  logic [P+10:0] t;
  assign t = a;
  assign y = t[7:0];
endmodule
module dut(input logic [7:0] a, output logic [7:0] y);
  sub u1(.a(a), .y(y));
  defparam u1.P = -3;
endmodule
