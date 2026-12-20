package pk;
  
  parameter logic P = '0;
endpackage
module top(output logic o);
  always_comb o = pk::P;
endmodule
