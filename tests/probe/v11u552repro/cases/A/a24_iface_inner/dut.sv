interface intf2 #(parameter int W = 32) ();
  logic [W-1:0] d;
  localparam IH = W/2;
  logic [IH-1:0] lo;
  assign lo = d[0+:IH];
endinterface
module m(intf2 p, output logic [15:0] o);
  localparam HALF = 16;
  assign o = p.d[HALF+:HALF] ^ p.lo;
endmodule
module top(output logic [15:0] o);
  intf2 i0 (); m u (.p(i0), .o(o));
endmodule
