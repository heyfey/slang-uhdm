module sub (input struct { logic [3:0] slot[2]; logic v; } i, output logic [3:0] q);
  assign q = i.slot[1];
endmodule
module top (input logic [3:0] d, output logic [3:0] q);
  sub u (.i('{slot: '{d, d}, v: 1'b1}), .q(q));
endmodule
