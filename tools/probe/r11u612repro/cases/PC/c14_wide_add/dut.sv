package pk;
  parameter logic [95:0] P = 96'h1 + 96'h2;
endpackage
module top(output logic [95:0] o);
  assign o = pk::P;
endmodule
