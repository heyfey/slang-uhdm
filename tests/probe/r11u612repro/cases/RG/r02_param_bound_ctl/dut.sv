package pp;
  parameter int NumA = 2;
endpackage
module top import pp::*; (output logic [NumA+1:0] o);
  assign o = '0;
endmodule
