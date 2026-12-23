module dut ();
  for (genvar k = 0; k < 2; k++) begin : l
    if (k == 5) begin : a
      logic z;
    end else begin
      if (1) begin : b
        logic w;
        assign w = 1'b0;
      end
    end
  end
endmodule
