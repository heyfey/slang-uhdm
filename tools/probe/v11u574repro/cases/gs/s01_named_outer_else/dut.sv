module dut ();
  if (0) begin : a
  end else begin : outer
    if (1) begin : b
      logic w;
    end
  end
endmodule
