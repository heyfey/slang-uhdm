package pk;
  parameter logic [3:0] A = 4'ha;
  parameter logic [3:0][1:0] T = {A, 4'h5};
endpackage
module m #(parameter logic [3:0][1:0] SP = '0) (output logic [7:0] o);
  assign o = SP;
endmodule
module dut import pk::*; (output logic [7:0] o);
  m #(.SP(T)) u (.o(o));
endmodule
