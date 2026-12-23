package pk;
  parameter int A = 5;
  parameter logic [3:0][1:0] T = {A};
endpackage
module m #(parameter logic [3:0][1:0] SP = '0) (output logic [7:0] o);
  assign o = SP;
endmodule
module dut import pk::*; (output logic [7:0] o);
  m #(.SP(T)) u (.o(o));
endmodule
