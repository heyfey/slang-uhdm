// § std2023Default833 abstention: a 1800-2023 construct beside `class automatic`. Golden reads both;
// 1800-2017 rejects `soft`, 1800-2023 rejects `automatic` after `class`: the row stays rejected.
module top(input logic [7:0] a, output logic [7:0] o);
  typedef union soft { logic [7:0] w; logic [3:0] n; } u_t;
  class automatic C;
    int x = 4;
  endclass
  u_t u;
  assign u.w = a;
  assign o = u.w;
endmodule
