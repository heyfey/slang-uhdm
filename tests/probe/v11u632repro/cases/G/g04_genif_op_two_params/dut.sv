module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top #(parameter int HB = 2, parameter int LB = 2) (input logic [7:0] bus, output logic yy);
  if (HB > 0) begin : gx
    sink #(.SW(HB+LB)) uq(.xi(bus[HB+LB-1:0]), .xo(yy));
  end
endmodule
