module y02;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  localparam int N = 2;
  localparam s_t S = '{a: 4'd1 + 4'd2, b: N * 2};
  localparam int ARR [0:2] = '{N, N + 1, N << 2};
  localparam logic [7:0] R [2] = '{default: 8'd3 - 8'd1};
  s_t v;
  int q [0:2];
  initial begin
    v = '{a: N + 1, b: 4'(N)};
    q = '{0: N - 2, default: N * N};
  end
endmodule
