module dut #(parameter int WD = 2) (input logic [WD-1:0] in, output logic [WD-1:0] out);
  typedef enum logic [WD-1:0] { IDLE, RUN, DONE } st_t;
  st_t cur;
  assign cur = st_t'(in);
  assign out = cur;
endmodule
module top(input logic [1:0] a, input logic [2:0] b, output logic [1:0] x, output logic [2:0] y);
  dut u0 (a, x);
  dut #(.WD(3)) u1 (b, y);
endmodule
