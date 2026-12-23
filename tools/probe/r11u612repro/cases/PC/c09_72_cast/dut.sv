package pk;
  parameter logic [71:0] P = {40'({8'h1, 32'h2}), 32'h2};
endpackage
module top(output logic [71:0] o);
  assign o = pk::P;
endmodule
