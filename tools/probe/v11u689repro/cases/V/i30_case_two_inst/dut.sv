package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
endpackage
interface bus_if #(parameter p::cfg_t CFG = p::CFG_DEF, parameter int K = 1);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  case (CFG.W)
    3: begin : g assign dly[1] = dly[0]; end
    default: begin : g assign dly[1] = 1'b0; end
  endcase
endinterface
module top (output logic o);
  bus_if b ();
  bus_if #(.CFG('{W: 2, H: 1'b1})) c ();
  assign o = b.dly[1] ^ c.dly[1];
endmodule
