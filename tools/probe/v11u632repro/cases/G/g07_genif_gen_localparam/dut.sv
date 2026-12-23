module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top #(parameter int HB = 3) (input logic [7:0] bus, output logic yy);
  if (HB > 0) begin : gx
    localparam int GL = HB;
    sink #(.SW(GL+1)) uq(.xi(bus[GL:0]), .xo(yy));
  end
endmodule
