interface I #(parameter int W = 4) ();
  logic [W-1:0] d;
  modport m (input d);
endinterface
module c (I.m i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y);
  I #(.W(8)) u ();
  c c0 (.i(u), .y(y));
endmodule
