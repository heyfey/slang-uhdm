module c #(parameter int W = 8) (input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    always_comb begin
      for (int unsigned i = 0; i < 2; i++)
        x[i] = (W'(a) == i);
    end
  end
endmodule
module dut(input logic [1:0] a, output logic [1:0] x, y);
  c #(.W(8)) u0(a, x);
  c #(.W(16)) u1(a, y);
endmodule
