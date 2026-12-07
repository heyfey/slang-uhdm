package pk;
  parameter logic [63:0] P = 64'(8'h1);
endpackage
module top(output logic [63:0] o);
  assign o = pk::P;
endmodule
