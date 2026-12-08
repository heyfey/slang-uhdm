module dut(output logic [7:0] o);
  typedef enum logic {N0, N1} n_t;
  logic [7:0] r;
  if (1) begin : gb
    assign r = (N1 == N1) ? 8'd5 : 8'd0;
  end
  assign o = r;
endmodule
