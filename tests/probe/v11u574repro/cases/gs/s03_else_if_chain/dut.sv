module dut ();
  localparam int K = 2;
  if (K == 0) begin : a
  end else if (K == 1) begin : b
  end else begin
    if (K == 2) begin : c
      logic w;
    end
  end
endmodule
