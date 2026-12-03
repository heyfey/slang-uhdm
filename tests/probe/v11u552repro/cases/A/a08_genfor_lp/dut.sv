interface intf #(parameter int W = 32) ();
  logic [W-1:0] d;
  logic [W-1:0] e [2];
  modport mp (input d, e);
endinterface
module m(intf p, output logic [15:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    localparam GH = 8;
    assign o[k*GH+:GH] = p.d[k*GH+:GH];
  end
endmodule
module top(output logic [15:0] o);
  intf #(.W(32)) i0 (); m u (.p(i0), .o(o));
endmodule
