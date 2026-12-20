package pk;
  
  parameter logic [7:0] P = 8'(3);
endpackage
module top(output logic [7:0] o);
  always_comb o = pk::P;
endmodule
