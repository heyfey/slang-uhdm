module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top #(parameter int WD = 4) (input logic [7:0] bus, output logic [1:0] yy);
  for (genvar gv = 0; gv < 2; gv++) begin : gx
    localparam int GW = WD;
    sink #(.SW(WD)) uq(.xi(bus[gv*GW+GW-1:gv*GW]), .xo(yy[gv]));
  end
endmodule
