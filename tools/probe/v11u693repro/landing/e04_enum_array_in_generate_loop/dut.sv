module dut #(parameter int N = 4) (input logic [1:0] a [N], output logic [1:0] o [N]);
  typedef enum logic [1:0] { S0, S1, S2, S3 } st_e;
  st_e st [N];
  st_e nx [N];
  for (genvar i = 0; i < N; i++) begin : g
    assign st[i] = st_e'(a[i]);
    assign nx[i] = (st[i] == S3) ? S0 : st_e'(st[i] + 2'd1);
    assign o[i] = nx[i];
  end
endmodule
module top (input logic [1:0] a [4], input logic [1:0] b [2],
    output logic [1:0] o [4], output logic [1:0] p [2]);
  dut d0 (a, o);
  dut #(.N(2)) d1 (b, p);
endmodule
