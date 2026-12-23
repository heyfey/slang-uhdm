package p;
  parameter [1:0][3:0] P = 8'h5a;
endpackage
module top(output logic [7:0] o);
  assign o = p::P;
endmodule
