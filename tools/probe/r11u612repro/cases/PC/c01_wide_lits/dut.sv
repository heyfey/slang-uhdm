package pk;
  parameter logic [199:0] P = {96'h1, 104'h2};
endpackage
module top(output logic [199:0] o);
  assign o = pk::P;
endmodule
