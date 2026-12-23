interface ifc;
  (* desc = "a very \
long attribute" *) logic [7:0] q;
endinterface
module dut(output logic [7:0] y);
  ifc i();
  assign y = 8'd5;
endmodule
