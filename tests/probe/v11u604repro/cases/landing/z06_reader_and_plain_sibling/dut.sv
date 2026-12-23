interface bus_if #(parameter int P = 4);
  logic [15:0] d;
endinterface
module plain (input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
module rd (bus_if s, output logic [7:0] o);
  logic [s.P-1:0] x;
  assign o = s.d[7:0];
endmodule
module top (output logic [7:0] o, output logic [7:0] q);
  bus_if b ();
  plain p (.i(8'd1), .o(q));
  rd u (.s(b), .o(o));
endmodule
