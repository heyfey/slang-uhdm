module dut(output logic [7:0] o);
  localparam logic [7:0] P = 8'd2 && 8'd3;
  if (1) begin : gb
    logic [7:0] q;
    assign q = P;
    assign o = q;
  end
endmodule
