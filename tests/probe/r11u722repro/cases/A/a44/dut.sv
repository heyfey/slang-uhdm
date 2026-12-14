package pk;
  parameter logic [1:0][1:0][1:0] T = {4'ha, 4'h5};
endpackage
module m #(parameter logic [1:0][1:0][1:0] SP = '0) (output logic [7:0] o);
  assign o = SP;
endmodule
module dut import pk::*; (output logic [7:0] o);
  m #(.SP(T)) u (.o(o));
endmodule
