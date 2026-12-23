interface I #(parameter int W = 4, parameter int V = 2) ();
  logic [W-1:0] d;
  logic [V-1:0] e;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  I #(.W(8), .V(3)) u ();
  c c0 (.i(u), .y(y));
endmodule
