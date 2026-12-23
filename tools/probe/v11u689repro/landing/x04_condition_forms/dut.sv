package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
endpackage
interface a_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  if (CFG.W == 3) begin : g
    assign dly[1] = dly[0];
  end
endinterface
interface b_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  if (2 < CFG.W) begin : g
    assign dly[1] = dly[0];
  end
endinterface
interface c_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  if (CFG.W > 1 && !CFG.H) begin : g
    assign dly[1] = dly[0];
  end
endinterface
interface d_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  case (CFG.W)
    3: begin : g assign dly[1] = dly[0]; end
    default: begin : g assign dly[1] = 1'b0; end
  endcase
endinterface
interface e_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  if (CFG.W != 0) begin : g
    assign dly[1] = dly[0];
  end else begin : g
    assign dly[1] = 1'b0;
  end
endinterface
interface f_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  if (CFG.H) begin : g
    assign dly[1] = dly[0];
  end else if (CFG.W >= 2) begin : g
    assign dly[1] = 1'b0;
  end
endinterface
module top (output logic [5:0] o);
  a_if a (); b_if b (); c_if c (); d_if d (); e_if e (); f_if f ();
  assign o = {a.dly[0], b.dly[0], c.dly[0], d.dly[0], e.dly[0], f.dly[0]};
endmodule
