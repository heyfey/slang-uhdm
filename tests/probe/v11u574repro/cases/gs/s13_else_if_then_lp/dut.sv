module dut ();
  if (0) begin : a
  end else begin
    if (1) begin : b
      logic w;
    end
    localparam int X = 1;
  end
endmodule
