package pk;
  
  parameter bit [3:0] P = '0;
endpackage
module top(output bit [3:0] o);
  always_comb o = pk::P;
endmodule
