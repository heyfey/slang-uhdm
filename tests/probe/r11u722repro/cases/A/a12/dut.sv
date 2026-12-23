package pk;
  parameter logic [3:0][1:0] T = {8'ha5};
endpackage
module m #(parameter logic [3:0][1:0] SP = '0) (output logic [7:0] o);
  assign o = SP;
endmodule
module dut import pk::*; (output logic [7:0] o, output logic [7:0] o2, output logic [7:0] o3);
  m #(.SP(T)) u (.o(o));
  m #(.SP(T)) u2 (.o(o2));
  m #(.SP(T)) u3 (.o(o3));
endmodule
