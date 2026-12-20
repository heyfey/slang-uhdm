package pk;
  
  parameter logic [3:0] P = '1;
endpackage
module top(output logic [3:0] o);
  always_comb o = pk::P;
endmodule
