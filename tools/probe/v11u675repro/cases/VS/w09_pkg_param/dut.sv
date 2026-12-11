package pk;
  parameter string S = "a very \
long";
endpackage
module dut(output logic [7:0] y);
  import pk::*;
  string s;
  initial s = S;
  assign y = 8'd5;
endmodule
