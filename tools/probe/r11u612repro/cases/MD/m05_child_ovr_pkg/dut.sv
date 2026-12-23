package rp;
  localparam bit [1:0][2:0] TA = {3'b011, 3'b101};
endpackage
module c #(parameter bit [1:0][2:0] M = '0)(output logic [2:0] o);
  assign o = M[1];
endmodule
module top(output logic [2:0] o);
  c #(.M(rp::TA)) u(.o(o));
endmodule
