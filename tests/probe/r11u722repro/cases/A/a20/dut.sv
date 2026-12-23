package pk;
  parameter logic [3:0][1:0] T = {8'ha5};
endpackage
module c #(parameter logic [3:0][1:0] Q = '0) (output logic [7:0] o);
  assign o = Q;
endmodule
module m #(parameter logic [3:0][1:0] SP = '0) (output logic [7:0] o);
  c #(.Q(SP)) k (.o(o));
endmodule
module dut import pk::*; (output logic [7:0] o);
  m #(.SP(T)) u (.o(o));
endmodule
