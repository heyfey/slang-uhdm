interface bus_if;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG = '{W: 3, H: 1'b0};
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
endinterface
module top (output logic o);
  bus_if b ();
  assign o = b.dly[1];
endmodule
