package pk;
  var [3:0] pv;
  var signed sv;
endpackage
module top(input logic [3:0] a, output logic [3:0] o);
  assign o = a ^ pk::pv;
endmodule
