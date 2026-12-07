package pk;
  parameter logic [95:0] P = {16'h0, 40'(8'h1), 40'h0};
endpackage
module top(output logic [95:0] o);
  assign o = pk::P;
endmodule
