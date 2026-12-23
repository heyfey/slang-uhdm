module dut #(parameter int D = 8) (input logic [3:0] a, output logic [3:0] b);
  if (D > 2) begin : g
    logic [$clog2(D):0] w;
    assign w = a;
    assign b = w;
  end
endmodule
