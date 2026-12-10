package pk;
  enum logic [2:0] {PK0, PK1 = 3'd4} [1:0] pkv = '0;
endpackage
module top(output logic [5:0] o);
  assign o = pk::pkv;
endmodule
