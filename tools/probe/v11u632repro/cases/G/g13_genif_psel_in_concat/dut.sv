module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top #(parameter int HB = 3) (input logic [7:0] bus, input logic ee, output logic yy);
  if (HB > 0) begin : gx
    sink #(.SW(HB+2)) uq(.xi({bus[HB:0], ee}), .xo(yy));
  end
endmodule
