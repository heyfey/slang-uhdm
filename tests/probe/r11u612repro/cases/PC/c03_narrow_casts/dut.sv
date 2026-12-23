package pk;
  parameter logic [31:0] P = {16'({8'h1, 8'h2}), 16'({8'h3, 8'h4})};
endpackage
module top(output logic [31:0] o);
  assign o = pk::P;
endmodule
