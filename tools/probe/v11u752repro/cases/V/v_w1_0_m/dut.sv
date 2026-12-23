package pk;
  
  parameter logic P = '0;
endpackage
module top(output logic o);
  assign o = pk::P;
endmodule
