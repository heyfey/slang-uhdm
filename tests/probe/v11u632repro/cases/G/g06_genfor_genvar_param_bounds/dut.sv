module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top #(parameter int WD = 4) (input logic [7:0] bus, output logic [1:0] yy);
  for (genvar gv = 0; gv < 2; gv++) begin : gx
    sink #(.SW(WD)) uq(.xi(bus[gv*WD+WD-1:gv*WD]), .xo(yy[gv]));
  end
endmodule
