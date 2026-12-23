module ch #(parameter int N = 3, parameter int SEED = 5) (input logic [2:0] hv, output logic [15:0] s [3], output logic [15:0] f [3], output logic [4:0] q [3]);
  function automatic bit [N-1:0][15:0] gsl(int n);
    bit [N-1:0][15:0] list;
    int idx;
    bit [15:0] cur;
    list = '0; idx = 0; cur = 16'(n);
    while (cur > 0 && idx < N) begin
      if (cur >= 4) list[idx] = 4;
      else          list[idx] = cur;
      cur -= list[idx];
      idx += 1;
    end
    return list;
  endfunction
  function automatic bit [N-1:0][15:0] gol(bit [N-1:0][15:0] sub);
    bit [N-1:0][15:0] list;
    for (int i = 0; i < N; ++i) begin
      if (i == 0) list[i] = 0;
      else        list[i] = sub[i-1] + list[i-1];
    end
    return list;
  endfunction
  typedef struct packed { logic h; logic [3:0] i; } pick_t;
  localparam bit [N-1:0][15:0] SUB = gsl(SEED);
  localparam bit [N-1:0][15:0] OFF = gol(SUB);
  pick_t pick [3];
  assign s[0] = SUB[0]; assign s[1] = SUB[1]; assign s[2] = SUB[2];
  assign f[0] = OFF[0]; assign f[1] = OFF[1]; assign f[2] = OFF[2];
  for (genvar k = 0; k < 3; k++) begin : g
    assign pick[k] = '{h: hv[k], i: 4'(k + 2)};
    assign q[k] = pick[k];
  end
endmodule
module top (input logic [2:0] hv, output logic [15:0] s [5][3], output logic [15:0] f [5][3], output logic [4:0] q [5][3]);
  ch a (.hv(hv), .s(s[0]), .f(f[0]), .q(q[0]));
  ch #(.SEED(9)) b (.hv(hv), .s(s[1]), .f(f[1]), .q(q[1]));
  ch c (.hv(hv), .s(s[2]), .f(f[2]), .q(q[2]));
  for (genvar i = 0; i < 2; i++) begin : gi
    ch #(.N(4), .SEED(11)) d (.hv(hv), .s(s[3+i]), .f(f[3+i]), .q(q[3+i]));
  end
endmodule
