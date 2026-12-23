module dut (output logic [15:0] o);
  if (1) begin : g
    assign o = $unsigned({4'h5, 4'h3});
  end
endmodule
