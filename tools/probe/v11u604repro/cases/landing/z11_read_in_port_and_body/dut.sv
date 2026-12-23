interface bus_if #(parameter int P = 4);
  logic [15:0] d;
endinterface
module rd (bus_if s, output logic [s.P-1:0] o);
  logic [s.P:0] x;
  if (s.P == 4) begin : g
    assign o = s.d[3:0];
  end
endmodule
module top (output logic [3:0] o);
  bus_if b ();
  rd u (.s(b), .o(o));
endmodule
