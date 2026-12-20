package pk;
  
  parameter logic [7:0] P = 3 + 4;
endpackage
module top(output logic [7:0] o);
  assign o = pk::P;
endmodule
