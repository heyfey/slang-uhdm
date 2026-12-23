package pk;
  
  parameter P = 5;
endpackage
module top(output logic [31:0] o);
  assign o = pk::P;
endmodule
