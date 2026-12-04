module dut(input logic [1:0] a, output wire [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    and gi(o[i], a[i], 1'b1);
  end
endmodule
