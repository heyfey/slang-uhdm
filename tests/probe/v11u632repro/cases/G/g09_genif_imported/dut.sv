package pq;
  parameter int PH = 3;
endpackage
module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top import pq::*; (input logic [7:0] bus, output logic yy);
  if (PH > 0) begin : gx
    sink #(.SW(PH+1)) uq(.xi(bus[PH:0]), .xo(yy));
  end
endmodule
