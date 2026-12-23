package pk;
  
  parameter logic [64:0] P = '0;
endpackage
module top(output logic [64:0] o);
  assign o = pk::P;
endmodule
