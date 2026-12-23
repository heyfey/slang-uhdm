module sink #(parameter int SW = 4) (input logic [SW-1:0] xi, output logic xo);
  assign xo = ^xi;
endmodule
module top #(parameter int NN = 16) (input logic [7:0] bus, output logic yy);
  if (NN > 0) begin : gx
    sink #(.SW($clog2(NN))) uq(.xi(bus[$clog2(NN)-1:0]), .xo(yy));
  end
endmodule
