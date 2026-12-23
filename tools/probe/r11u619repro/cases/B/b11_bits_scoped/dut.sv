package pk; parameter logic [2:0] P = 3'h1; endpackage
module dut(output int o);
  logic [$bits(pk::P)/1-1:0] b = '1;
  assign o = int'(b);
endmodule
