module dut #(parameter int WD = 2) (input logic [WD-1:0] in, output logic [WD-1:0] out [2]);
  typedef enum logic [WD-1:0] { IDLE, RUN, DONE } st_t;
  st_t cur [2];
  for (genvar k = 0; k < 2; k++) begin : gf
    assign cur[k] = st_t'(in);
    assign out[k] = cur[k];
  end
endmodule
module top(input logic [1:0] a, input logic [2:0] b, output logic [1:0] x [2], output logic [2:0] y [2]);
  dut u0 (a, x);
  dut #(.WD(3)) u1 (b, y);
endmodule
