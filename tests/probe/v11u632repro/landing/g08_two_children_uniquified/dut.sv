module kid #(parameter int K = 4) (input logic [K-1:0] x, output logic z);
endmodule
module dut #(parameter int HB = 3) (input logic [15:0] bus, output logic p, output logic q);
  if (1) begin : g
    kid #(.K(4)) u (.x(bus[HB:0]), .z(p));
    kid #(.K(8)) v (.x(bus[HB+4:0]), .z(q));
  end
endmodule
