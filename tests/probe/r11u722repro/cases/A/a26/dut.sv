package pk;
  parameter logic [3:0][1:0] T = {8'ha5};
endpackage
module m #(parameter logic [3:0][1:0] SP = '0) (output logic [15:0] o);
  assign o = SP;
endmodule
module dut import pk::*; (output logic [15:0] o);
  m #(.SP(T)) u (.o(o));
endmodule
