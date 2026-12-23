package pk;
  parameter logic [199:0] P = {96'({80'h1, 16'h2}), 104'({72'h3, 32'h4})};
endpackage
module top(output logic [199:0] o);
  assign o = pk::P;
endmodule
