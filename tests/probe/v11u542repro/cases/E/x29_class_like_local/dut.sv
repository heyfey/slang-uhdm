module dut #(parameter int D = 8) (input logic [3:0] a, output logic [3:0] b);
  always_comb begin
    logic [$clog2(D):0] t;
    t = a;
    b = t;
  end
endmodule
