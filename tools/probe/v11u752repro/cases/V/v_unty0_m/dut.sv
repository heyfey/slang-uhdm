package pk;
  
  parameter P = '0;
endpackage
module top(output logic [31:0] o);
  assign o = pk::P;
endmodule
