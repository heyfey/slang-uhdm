package pk;
  parameter logic [11:0] REQ = '0;
  parameter logic [0:0] RSP = '0;
endpackage
module top import pk::*; (output logic o);
  assign o = RSP;
endmodule
