package pk;
  parameter int W = 6;
endpackage
module top(output logic [5:0] o);
  parameter logic [pk::W-1:0] P = 10/0;
  assign o = P;
endmodule
