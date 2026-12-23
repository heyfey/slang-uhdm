module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module mid #(parameter int MB = 3) (input logic [7:0] bus, output logic yy);
  if (MB > 0) begin : gm
    sink #(.SW(MB+1)) uq(.xi(bus[MB:0]), .xo(yy));
  end
endmodule
module top (input logic [7:0] bus, output logic y1, output logic y2);
  mid #(.MB(3)) m3(.bus(bus), .yy(y1));
  mid #(.MB(1)) m1(.bus(bus), .yy(y2));
endmodule
