module dut(input logic [1:0] a, output logic [1:0] x);
  if (1) begin : g
    wire t [2];
    assign t[0] = a[0];
    assign t[1] = a[0];
    always_comb x[0] = t[0];
  end
  assign x[1] = a[1];
endmodule
