module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top #(parameter int HB = 3) (input logic [1:0][7:0] bus, output logic yy);
  if (HB > 0) begin : gx
    sink #(.SW(HB+1)) uq(.xi(bus[1][HB:0]), .xo(yy));
  end
endmodule
