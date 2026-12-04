module dut ();
  if (0) begin : a
  end else begin
    if (1) begin : b
      logic w;
    end else begin : bb
      logic v;
    end
  end
endmodule
