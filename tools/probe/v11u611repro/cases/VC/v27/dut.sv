interface bi;
  logic [3:0] v;
endinterface
module sub(input logic [3:0] a);
  logic [3:0] r;
  assign r = a;
endmodule
module dut #(parameter int N = 2, parameter int K = 1) (input logic [3:0] x, output logic [3:0] y);
  bi b[2]();
  assign b[0].v = x;
  assign b[1].v = ~x;
  sub s(.a(~b[K].v));
  assign y = s.r;
endmodule
