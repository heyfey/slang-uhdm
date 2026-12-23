module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top (input logic [7:0] bus, output logic [1:0] yy);
  for (genvar gv = 0; gv < 2; gv++) begin : gx
    localparam int LO = gv*4;
    sink #(.SW(4)) uq(.xi(bus[LO+3:LO]), .xo(yy[gv]));
  end
endmodule
