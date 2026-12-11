module dut(output logic [7:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    (* desc = "a very \
long attribute" *) logic [7:0] q;
    assign q = 8'd5;
  end
  assign y = g[0].q;
endmodule
