module dut(output logic [7:0] y);
  (* desc = "a very \
long attribute" *) assign y = 8'd5;
endmodule
