package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
endpackage
interface a_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  localparam int N = CFG.W;
  logic dly [0:N];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= N; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
interface b_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  logic [31:0] cnt;
  always_comb cnt = CFG.W;
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
interface c_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  function automatic int width();
    return CFG.W;
  endfunction
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
interface d_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = CFG.H;
  for (genvar i = 1; i <= CFG.W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
interface e_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.W; i++) begin : g
    logic t [0:CFG.W];
    assign t[0] = dly[i-1];
    assign dly[i] = t[0];
  end
endinterface
interface f_if #(parameter int unsigned W = 3);
  logic dly [0:W];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
module top (output logic [5:0] o);
  a_if a (); b_if b (); c_if c (); d_if d (); e_if e (); f_if f ();
  assign o = {a.dly[1], b.dly[1], c.dly[1], d.dly[1], e.dly[1], f.dly[1]};
endmodule
