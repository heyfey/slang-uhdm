package pk;
  
  parameter logic [7:0] P = 8'(3);
endpackage
module top(output logic [7:0] o);
  assign o = pk::P;
endmodule
