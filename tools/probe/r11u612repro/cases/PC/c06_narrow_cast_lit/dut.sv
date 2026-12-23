package pk;
  parameter logic [31:0] P = {16'(8'h1), 16'h2};
endpackage
module top(output logic [31:0] o);
  assign o = pk::P;
endmodule
