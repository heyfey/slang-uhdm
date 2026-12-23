interface ifc (input logic [127:0] a_i, input logic [3:0] b_i);
  logic [3:0] o [2][2];
  for (genvar q = 0; q < 2; q++) begin : gq
    logic [3:0] m [2];
    assign m = '{a_i[q*4+1 +: 4], b_i};
    assign o[q] = m;
  end
endinterface
module top (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2]);
  ifc i(.a_i(a_i), .b_i(b_i));
  assign o = i.o[1];
endmodule
