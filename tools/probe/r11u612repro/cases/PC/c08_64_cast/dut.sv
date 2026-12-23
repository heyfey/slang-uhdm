package pk;
  parameter logic [63:0] P = {32'({16'h1, 16'h2}), 32'h2};
endpackage
module top(output logic [63:0] o);
  assign o = pk::P;
endmodule
