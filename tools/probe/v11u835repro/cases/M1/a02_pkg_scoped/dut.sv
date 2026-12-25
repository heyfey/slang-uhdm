package pk;
  parameter int P = 4'b1010;
endpackage
module top(output logic [31:0] o);
  assign o = pk::P;
endmodule
