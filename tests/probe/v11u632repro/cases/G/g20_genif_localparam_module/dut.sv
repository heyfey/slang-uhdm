module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top (input logic [7:0] bus, output logic yy);
  localparam int ML = 3;
  if (ML > 0) begin : gx
    sink #(.SW(ML+1)) uq(.xi(bus[ML:0]), .xo(yy));
  end
endmodule
