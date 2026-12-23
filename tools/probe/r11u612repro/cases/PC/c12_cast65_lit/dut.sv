package pk;
  parameter logic [64:0] P = 65'(8'h1);
endpackage
module top(output logic [64:0] o);
  assign o = pk::P;
endmodule
