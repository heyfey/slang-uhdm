module dut ();
  if (0) begin : a
  end else begin
    localparam int X = 1;
    if (X) begin : b
      logic w;
    end
  end
endmodule
