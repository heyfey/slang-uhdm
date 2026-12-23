package pk;
  parameter logic [3:0] V = '1;
endpackage
module top(output logic [3:0] o);
  assign o = pk::V;
endmodule
