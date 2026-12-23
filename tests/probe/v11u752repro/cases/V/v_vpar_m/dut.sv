package pk;
  
  parameter logic [7:0] A = 8'h21; parameter logic [7:0] P = A;
endpackage
module top(output logic [7:0] o);
  assign o = pk::P;
endmodule
