package pk;
  
  parameter bit [3:0] P = '0;
endpackage
module top(output bit [3:0] o);
  assign o = pk::P;
endmodule
