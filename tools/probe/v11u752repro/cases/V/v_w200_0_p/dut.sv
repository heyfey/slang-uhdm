package pk;
  
  parameter logic [199:0] P = '0;
endpackage
module top(output logic [199:0] o);
  always_comb o = pk::P;
endmodule
