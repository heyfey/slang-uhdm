package pk;
  
  parameter logic [3:0] P = 'x;
endpackage
module top(output logic [3:0] o);
  always_comb o = pk::P;
endmodule
