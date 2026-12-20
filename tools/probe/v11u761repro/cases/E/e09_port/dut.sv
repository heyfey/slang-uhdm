module c #(parameter bit WB = 1'b0, localparam int S = WB ? 2 : 1) (input logic i [S+1], output logic o);
  assign o = i[0];
endmodule
module top(input logic i [2], output logic o);
  c u(.i(i), .o(o));
endmodule
