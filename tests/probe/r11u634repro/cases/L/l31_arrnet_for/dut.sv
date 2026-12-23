module dut(input logic [1:0] a, output logic [1:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    wire t [2];
    assign t[0] = a[i];
    assign t[1] = a[i];
    always_comb x[i] = t[0];
  end
endmodule
