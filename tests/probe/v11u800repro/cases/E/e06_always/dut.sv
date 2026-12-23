module dut(input logic c);
  always @(posedge c) fork : q join_any : q
  always @(negedge c) fork join_none
endmodule
