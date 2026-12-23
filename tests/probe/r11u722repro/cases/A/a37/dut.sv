package pk;
  parameter logic [3:0][1:0] T = {8'ha5};
endpackage
module m #(parameter logic [3:0][1:0] SP = '0) (output logic [7:0] o);
  assign o = SP;
endmodule
module dut import pk::*; (output logic [7:0] o);
  localparam logic [3:0][1:0] L = T;
  m #(.SP(L)) u (.o(o));
endmodule
