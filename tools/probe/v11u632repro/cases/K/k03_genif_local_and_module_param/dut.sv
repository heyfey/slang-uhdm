module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top #(parameter int HB = 3) (input logic [7:0] bus, output logic yy);
  if (HB > 0) begin : gx
    localparam int GL = 1;
    sink #(.SW(HB+1-GL)) uq(.xi(bus[HB:GL]), .xo(yy));
  end
endmodule
