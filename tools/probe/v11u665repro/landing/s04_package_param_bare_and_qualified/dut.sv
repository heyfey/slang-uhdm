package pk;
  parameter int PW = 8;
endpackage
module top(input logic [31:0] a, output logic [31:0] o, output logic [31:0] p);
  import pk::*;
  assign o = {<<PW{a}};
  assign p = {<<pk::PW{a}};
endmodule
