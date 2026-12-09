package pk; localparam int PB = 3; endpackage
module kid #(parameter int K = 4) (input logic [K-1:0] x, output logic z);
endmodule
module dut #(parameter int D = 4, parameter int HB = 3) (input logic [15:0] bus, output logic p);
  
  if (1) begin : g
    kid  u (.x(bus[pk::PB:0]), .z(p));
  end
endmodule
