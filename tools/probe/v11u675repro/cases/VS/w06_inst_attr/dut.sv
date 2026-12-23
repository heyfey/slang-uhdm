module ch(output logic [7:0] y);
  assign y = 8'd5;
endmodule
module dut(output logic [7:0] y);
  (* desc = "a very \
long attribute" *) ch u (.y(y));
endmodule
