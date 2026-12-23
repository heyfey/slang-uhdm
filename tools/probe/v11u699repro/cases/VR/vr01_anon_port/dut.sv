module sub (input struct { struct { logic [3:0] a; logic c; } slot[2]; logic v; } i, output logic [3:0] q);
  assign q = i.slot[1].a;
endmodule
module top (input logic [3:0] d, output logic [3:0] q);
  sub u (.i('{slot: '{'{a: d, c: 1'b0}, '{a: d, c: 1'b1}}, v: 1'b1}), .q(q));
endmodule
