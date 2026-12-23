package pk;
  parameter logic [95:0] P = 96'(80'h1);
endpackage
module top(output logic [95:0] o);
  assign o = pk::P;
endmodule
