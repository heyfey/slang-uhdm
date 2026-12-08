module dut(output logic o);
  if (1) begin : gb
    logic q;
    assign q = !4'd3;
    assign o = q;
  end
endmodule
