interface intf #(parameter int W = 32) ();
  logic [W-1:0] d;
  logic [W-1:0] e [2];
  modport mp (input d, e);
endinterface
module m(intf p, output logic [15:0] o);
  localparam HALF = 16;
  localparam Q = 8;
  assign o = {p.d[0+:Q], p.d[Q+:Q]};
endmodule
module top(output logic [15:0] o);
  intf #(.W(32)) i0 (); m u (.p(i0), .o(o));
endmodule
