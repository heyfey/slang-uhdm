module dut (output logic [7:0] o);
  localparam real Q = 1.5;
  if (1) begin : g
    assign o = Q ? 8'd1 : 8'd2;
  end
endmodule
