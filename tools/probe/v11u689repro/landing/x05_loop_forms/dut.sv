package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
endpackage
interface a_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[CFG.W] = 1'b1;
  for (genvar i = CFG.W; i > 0; i--) begin : g
    assign dly[i-1] = dly[i];
  end
endinterface
interface b_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i <= CFG.W; i = i + 1) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
interface c_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  assign dly[2] = 1'b0;
  for (genvar i = 1; i <= CFG.W; i += 2) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
interface d_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic sq [0:CFG.W][0:CFG.W];
  for (genvar i = 0; i <= CFG.W; i++) begin : gi
    for (genvar j = 0; j <= CFG.W; j++) begin : gj
      assign sq[i][j] = (i == j);
    end
  end
endinterface
interface e_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  for (genvar i = 1; i < CFG.W + 1; i++) begin : g
    assign dly[i] = dly[i-1];
  end
endinterface
module top (output logic [5:0] o);
  a_if a (); b_if b (); c_if c (); d_if d (); e_if e ();
  b_if #(.CFG('{W: 0, H: 1'b0})) z ();
  assign o = {a.dly[0], b.dly[1], c.dly[1], d.sq[0][0], e.dly[1], z.dly[0]};
endmodule
