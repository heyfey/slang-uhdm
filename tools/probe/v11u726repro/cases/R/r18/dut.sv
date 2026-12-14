package rp;
  localparam bit [1:0][2:0][2:0] TB = {{3'b100, 3'b010, 3'b000}, {3'b011, 3'b101, 3'b111}};
endpackage
module c #(parameter bit [17:0] P = 0)
  (output logic [17:0] w);
  assign w = P;
endmodule
module m #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [17:0] w);
  c #(.P(P)) k (.w(w));
endmodule
module top(output logic [17:0] w);
  m #(.P(rp::TB)) u (.w(w));
endmodule
