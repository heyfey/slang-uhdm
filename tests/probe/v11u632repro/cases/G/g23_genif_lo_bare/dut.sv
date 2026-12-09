module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top #(parameter int LB = 2) (input logic [7:0] bus, output logic yy);
  if (LB > 0) begin : gx
    sink #(.SW(8-LB)) uq(.xi(bus[7:LB]), .xo(yy));
  end
endmodule
