package p;
  typedef struct packed { logic a; logic [2:0] b; } info_t;
  parameter int N = 4;
  parameter info_t [N-1:0] Info = '{ '{a:1'b1, b:3'd2}, '{a:1'b0, b:3'd5}, '{a:1'b0, b:3'd1}, '{a:1'b1, b:3'd0} };
endpackage
module dut import p::*; (input logic [1:0] d, output logic [3:0] x);
  always_comb begin
    x = '0;
    for (int k = 0; k < N; k++) if (Info[k].a) x[k] = 1'b1;
  end
endmodule
