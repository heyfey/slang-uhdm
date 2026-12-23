package pk;
  
  parameter logic [199:0] P = '0;
endpackage
module top(output logic [199:0] o);
  assign o = pk::P;
endmodule
