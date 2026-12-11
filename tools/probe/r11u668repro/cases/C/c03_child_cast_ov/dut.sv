module dec #(parameter int N = 4) (input logic [1:0] i, output logic [N-1:0] o);
  assign o = (N)'(1'b1 << i);
endmodule
module top (input logic [1:0] i, output logic [7:0] o);
  dec #(.N(8)) u (.i(i), .o(o));
endmodule
