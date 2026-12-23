package p;
  typedef struct packed { int unsigned DAT; } bus_t;
  typedef struct packed { bus_t BUS; } cfg_t;
  localparam cfg_t CFG_DEF = '{BUS: '{DAT: 32}};
endpackage
interface bus_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  localparam int unsigned BYT = CFG.BUS.DAT/8;
  logic [BYT-1:0] ben;
endinterface
module child #(parameter bit ALIGNED = 1) (bus_if sub, output logic [3:0] o);
  if (ALIGNED) begin : aligned
    for (genvar i = 0; i < sub.BYT; i++) begin : g
      assign o[i] = sub.ben[i];
    end
  end
endmodule
module top (input logic [3:0] ben_i, output logic [3:0] o);
  import p::*;
  bus_if #(CFG_DEF) sub ();
  assign sub.ben = ben_i;
  child #(.ALIGNED(1)) c (.sub(sub), .o(o));
endmodule
