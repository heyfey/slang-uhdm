package p;
  parameter logic [7:0] P = 4'bz1;
endpackage
module top(output logic [7:0] o);
  assign o = p::P;
endmodule
