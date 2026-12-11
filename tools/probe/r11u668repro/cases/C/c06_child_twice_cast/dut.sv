module dec #(parameter int N = 4) (input logic [1:0] i, output logic [N-1:0] o);
  assign o = (N)'(1'b1 << i);
endmodule
module top (input logic [1:0] i, output logic [3:0] o, output logic [7:0] p);
  dec u (.i(i), .o(o));
  dec #(.N(8)) v (.i(i), .o(p));
endmodule
