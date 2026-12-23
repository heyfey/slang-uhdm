module dut ();
  if (0) begin : a
  end else begin
    if (1) begin : b
      logic w;
    end
    if (1) begin : c
      logic v;
    end
  end
endmodule
