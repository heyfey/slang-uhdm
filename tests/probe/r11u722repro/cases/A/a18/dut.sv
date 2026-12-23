package pk;
  parameter logic [3:0][1:0] T = {8'ha5};
endpackage
module m #(parameter logic [3:0][1:0] SP = '0) (output logic [7:0] o, output logic [7:0] p);
  assign o = SP;
  assign p = SP;
endmodule
module dut import pk::*; (output logic [7:0] o, output logic [7:0] p);
  m #(.SP(T)) u (.o(o), .p(p));
endmodule
