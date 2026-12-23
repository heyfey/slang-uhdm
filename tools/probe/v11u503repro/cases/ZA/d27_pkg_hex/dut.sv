package p;
  parameter logic [15:0] P = 8'hx1;
endpackage
module top(output logic [15:0] o);
  assign o = p::P;
endmodule
