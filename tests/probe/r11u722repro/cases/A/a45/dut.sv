package pk;
  parameter logic [3:0][1:0] T = { {2'b10, 2'b10}, {2'b01, 2'b01} };
endpackage
module m #(parameter logic [3:0][1:0] SP = '0) (output logic [7:0] o);
  assign o = SP;
endmodule
module dut import pk::*; (output logic [7:0] o);
  m #(.SP(T)) u (.o(o));
endmodule
