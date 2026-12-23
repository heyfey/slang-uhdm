package pk;
  parameter logic [95:0] P = {16'h0, 80'(8'h1)};
endpackage
module top(output logic [95:0] o);
  assign o = pk::P;
endmodule
