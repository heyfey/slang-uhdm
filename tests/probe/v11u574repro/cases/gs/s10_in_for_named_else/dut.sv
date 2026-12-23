module dut ();
  for (genvar k = 0; k < 2; k++) begin : l
    if (k == 0) begin : a
      logic z;
    end else begin : e
      if (1) begin : b
        logic w;
      end
    end
  end
endmodule
