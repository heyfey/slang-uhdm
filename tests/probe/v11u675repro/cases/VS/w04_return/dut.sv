function automatic string g();
  return "a very \
long";
endfunction
module dut(output logic [7:0] y);
  string s;
  initial s = g();
  assign y = 8'd5;
endmodule
