// pass 784 grid Q: n09 with a written continuous assignment in the generate-for
module dut (input logic [3:0] a [5], output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = $high(a);
  end
endmodule
