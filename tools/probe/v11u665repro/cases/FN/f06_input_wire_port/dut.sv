module dut (input wire [7:0] w [4], output logic [7:0] o);
  always_comb begin
    o = 8'd0;
    foreach (w[i]) o = o ^ w[i];
  end
endmodule
