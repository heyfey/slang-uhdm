interface bus_if #(parameter int P = 2, parameter int Q = 2);
  logic [15:0] d;
endinterface
module rd (bus_if s, output logic [7:0] o);
  for (genvar i = 0; i < s.P; i++) begin : g
    for (genvar j = 0; j < s.Q; j++) begin : h
      assign o[i*2+j] = s.d[i*2+j];
    end
  end
endmodule
module top (output logic [7:0] o);
  bus_if b ();
  rd u (.s(b), .o(o));
endmodule
