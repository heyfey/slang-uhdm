module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top #(parameter int HB = 3) (input logic [7:0] bus, output logic [1:0] yy, output logic [1:0] zz);
  for (genvar gv = 0; gv < 2; gv++) begin : gx
    sink #(.SW(HB+1)) ua(.xi(bus[HB:0]), .xo(yy[gv]));
    sink #(.SW(HB)) ub(.xi(bus[HB-1:0]), .xo(zz[gv]));
  end
endmodule
