package pk;
  parameter logic [3:0] V = '0;
endpackage
module top(output logic [3:0] o);
  assign o = pk::V;
endmodule
