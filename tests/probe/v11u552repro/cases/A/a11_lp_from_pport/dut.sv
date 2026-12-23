interface intf #(parameter int W = 32) ();
  logic [W-1:0] d;
  logic [W-1:0] e [2];
  modport mp (input d, e);
endinterface
module m #(parameter int WW = 32) (intf p, output logic [15:0] o);
  localparam int HH = WW / 2;
  assign o = p.d[HH+:HH];
endmodule
module top(output logic [15:0] o);
  intf #(.W(32)) i0 (); m u (.p(i0), .o(o));
endmodule
