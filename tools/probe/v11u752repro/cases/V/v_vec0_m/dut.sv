package pk;
  
  parameter logic [3:0] P = '0;
endpackage
module top(output logic [3:0] o);
  assign o = pk::P;
endmodule
