module dut ();
  if (0) begin : a
    assign x = 1;
  end else begin
    if (1) begin : b
      logic w;
    end
  end
  logic x;
endmodule
