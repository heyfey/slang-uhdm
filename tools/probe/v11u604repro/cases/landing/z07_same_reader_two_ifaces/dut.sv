interface bus_if #(parameter int P = 4);
  logic [15:0] d;
endinterface
module rd (bus_if s, output logic [7:0] o);
  for (genvar i = 0; i < s.P; i++) begin : g
    assign o[i] = s.d[i];
  end
endmodule
module top (output logic [7:0] o, output logic [7:0] q);
  bus_if #(.P(3)) b1 ();
  bus_if #(.P(5)) b2 ();
  rd u1 (.s(b1), .o(o));
  rd u2 (.s(b2), .o(q));
endmodule
