module sub #(parameter struct { struct { logic [3:0] a; logic c; } slot[2]; logic v; } P = '{slot: '{'{a: 4'h1, c: 1'b0}, '{a: 4'h2, c: 1'b1}}, v: 1'b1}) (input logic [3:0] d, output logic [3:0] q);
  assign q = d ^ P.slot[1].a;
endmodule
module top (input logic [3:0] d, output logic [3:0] q0, output logic [3:0] q1);
  sub u0 (.d(d), .q(q0));
  sub #(.P('{slot: '{'{a: 4'h5, c: 1'b0}, '{a: 4'h6, c: 1'b1}}, v: 1'b0})) u1 (.d(d), .q(q1));
endmodule
