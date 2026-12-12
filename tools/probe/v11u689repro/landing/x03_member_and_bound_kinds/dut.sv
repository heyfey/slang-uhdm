package p;
  typedef struct packed { int unsigned W; logic H; } in_t;
  typedef struct packed { in_t in; logic [3:0] V; int S; } cfg_t;
  localparam cfg_t CFG_DEF = '{in: '{W: 3, H: 1'b0}, V: 4'd2, S: 2};
endpackage
interface a_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.in.W];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.in.W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
interface b_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.V];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.V; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
interface c_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.S];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.S; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
interface d_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic [CFG.in.W:0] vec;
  assign vec[0] = 1'b1;
  for (genvar i = 1; i <= CFG.in.W; i++) begin : g
    assign vec[i] = vec[i-1];
  end
endinterface
interface e_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [CFG.in.W:0];
  logic two [0:CFG.in.W][0:1];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.in.W; i++) begin : g
    assign dly[i] = dly[i-1];
    assign two[i][0] = dly[i];
  end
endinterface
interface f_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [CFG.in.W + 1];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.in.W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
module top (output logic [5:0] o);
  a_if a (); b_if b (); c_if c (); d_if d (); e_if e (); f_if f ();
  assign o = {a.dly[1], b.dly[1], c.dly[1], d.vec[1], e.dly[1], f.dly[1]};
endmodule
