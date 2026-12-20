package pk;
  
  parameter logic [64:0] P = '1;
endpackage
module top(output logic [64:0] o);
  always_comb o = pk::P;
endmodule
