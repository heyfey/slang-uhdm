module dut(output logic [7:0] y);
  (* desc = "a very \
long attribute" *) logic [7:0] q;
  assign q = 8'd5;
  assign y = q;
endmodule
