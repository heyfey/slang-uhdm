module dut ();
  if (0) begin : a
  end else begin
    if (1) begin : b
      localparam int POWER =  2;
      for (genvar l = 0; l < 2; l++) begin : g_level
      end
    end
  end
endmodule
