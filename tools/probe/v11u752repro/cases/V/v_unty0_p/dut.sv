package pk;
  
  parameter P = '0;
endpackage
module top(output logic [31:0] o);
  always_comb o = pk::P;
endmodule
