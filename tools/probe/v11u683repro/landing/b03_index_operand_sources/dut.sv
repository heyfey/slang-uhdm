package bp;
  localparam int P = 2;
endpackage
interface ifc (input logic [3:0] hv, input logic [1:0] s);
  typedef struct packed { logic h; logic [1:0] i; } pick_t;
  pick_t pick [4];
  logic r;
  for (genvar k = 0; k < 4; k++) begin : g_leaf
    assign pick[k] = '{h: hv[k], i: 2'd1};
  end
  if (1) begin : gb
    assign r = pick[s+1].h;
  end
endinterface
module dut #(parameter int N = 1) (input logic [3:0] hv, input logic [1:0] s, output logic [6:0] o);
  typedef struct packed { logic h; logic [1:0] i; } pick_t;
  pick_t pick [4];
  localparam int L = 1;
  function automatic logic [1:0] f(input logic [1:0] a); return a; endfunction
  for (genvar k = 0; k < 4; k++) begin : g_leaf
    assign pick[k] = '{h: hv[k], i: 2'd1};
  end
  for (genvar k = 0; k < 2; k++) begin : gk
    assign o[k] = pick[k+1].h;
  end
  if (N == 1) begin : gb
    assign o[2] = pick[N+1].h;
    assign o[3] = pick[L+bp::P].h;
    assign o[4] = pick[s+N].h;
    assign o[5] = pick[f(s)+1].h;
    assign o[6] = pick[$bits(s)+1].h;
  end
endmodule
module top(input logic [3:0] hv, input logic [1:0] s, output logic [6:0] o, output logic q);
  ifc u(.hv(hv), .s(s));
  dut d(.hv(hv), .s(s), .o(o));
  assign q = u.r;
endmodule
