module kid #(parameter int K = 4) (input logic [K-1:0] x, output logic z);
endmodule
module dut #(parameter int HB = 3) (input logic [15:0] bus, output logic p, output logic q);
  kid t (.x(bus[HB:0]), .z(q));
  if (1) begin : g
    if (1) begin : h
      kid u (.x(bus[HB:0]), .z(p));
    end
  end
endmodule
