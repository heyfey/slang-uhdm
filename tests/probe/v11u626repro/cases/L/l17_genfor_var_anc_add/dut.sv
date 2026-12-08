module dut(output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : gf
    logic [7:0] q;
    if (1) begin : in
      assign q = 1'b1 ? (8'd2 + 8'd3) : 8'd6;
    end
  end
endmodule
