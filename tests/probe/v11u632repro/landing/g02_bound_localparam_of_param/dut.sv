
module kid #(parameter int K = 4) (input logic [K-1:0] x, output logic z);
endmodule
module dut #(parameter int D = 4, parameter int HB = 3) (input logic [15:0] bus, output logic p);
  localparam int LB = HB;
  if (1) begin : g
    kid  u (.x(bus[LB:0]), .z(p));
  end
endmodule
