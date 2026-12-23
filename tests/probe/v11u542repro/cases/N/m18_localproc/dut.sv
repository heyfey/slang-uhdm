module dut (input logic [5:0] s, output logic [5:0] w);
  always_comb begin
    logic [3:-2] t;
    t = s;
    w = t;
  end
endmodule
