package p;
  typedef struct packed { int unsigned DLY; logic HLD; } hsk_t;
  typedef struct packed { hsk_t HSK; int unsigned DAT; } cfg_t;
  localparam cfg_t CFG_DEF = '{HSK: '{1, 1'b0}, DAT: 32};
endpackage
interface bus_if #(parameter p::cfg_t CFG = '0);
  logic dly [0:CFG.HSK.DLY];
  assign dly[0] = 1'b1;
  generate
    for (genvar i = 1; i <= CFG.HSK.DLY; i++) begin: g
      logic tmp;
      assign dly[i] = tmp;
    end
  endgenerate
endinterface
module top (output logic o);
  import p::*;
  bus_if #(CFG_DEF) b ();
  assign o = b.dly[1];
endmodule
