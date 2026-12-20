package pk;
  
  parameter logic [7:0] P = 3 + 4;
endpackage
module top(output logic [7:0] o);
  always_comb o = pk::P;
endmodule
