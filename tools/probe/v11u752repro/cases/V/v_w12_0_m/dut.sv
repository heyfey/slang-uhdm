package pk;
  
  parameter logic [11:0] P = '0;
endpackage
module top(output logic [11:0] o);
  assign o = pk::P;
endmodule
