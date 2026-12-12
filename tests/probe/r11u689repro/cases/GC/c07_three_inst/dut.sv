package p;
  typedef struct packed { int unsigned W; logic H; } cfg_t;
  localparam cfg_t CFG_DEF = '{W: 3, H: 1'b0};
endpackage
interface bus_if #(parameter p::cfg_t CFG = p::CFG_DEF);
  logic dly [0:CFG.W];
  assign dly[0] = 1'b1;
  generate
  for (genvar i = 1; i <= CFG.W; i++) begin : g
    assign dly[i] = dly[i-1];
  end
  endgenerate
endinterface
module top (output logic o, output logic o2, output logic o3);
  bus_if b ();
  bus_if b2 ();
  bus_if b3 ();
  assign o = b.dly[1];
  assign o2 = b2.dly[1];
  assign o3 = b3.dly[1];
endmodule
