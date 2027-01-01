// landing 878 z01: instances of modules no file defines: named, ordered, with parameters, in a generate block
module top (input a, input [3:0] b, output y, output [3:0] z);
  parameter W = 4;
  wire t;
  nodef1 u1 (.i(a), .o(t));
  nodef2 u2 (a, b, y);
  nodef3 #(.WIDTH(W), .MODE("x")) u3 (.d(b), .q(z), .en(a & t));
  nodef1 u4 (.i(), .o());
  if (W == 4) begin : g
    nodef2 u5 (t, b[1:0], );
  end
endmodule
