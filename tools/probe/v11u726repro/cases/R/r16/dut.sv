package rp;
  typedef bit [1:0][2:0][2:0] tab_t;
  localparam tab_t TB = {{3'b100, 3'b010, 3'b000}, {3'b011, 3'b101, 3'b111}};
endpackage
module c #(parameter rp::tab_t P = '0)
  (output logic [2:0][2:0] r);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
endmodule
module m #(parameter rp::tab_t P = '0)
  (output logic [2:0][2:0] r);
  c #(.P(P)) k (.r(r));
endmodule
module top(output logic [2:0][2:0] r);
  m #(.P(rp::TB)) u (.r(r));
endmodule
