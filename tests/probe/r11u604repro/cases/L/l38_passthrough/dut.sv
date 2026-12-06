interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module gchild (bus_if s, output logic [7:0] o);
  for (genvar i = 0; i < s.L; i++) begin : g
    assign o[i] = s.d[i];
  end
endmodule
module child (bus_if sub, output logic [7:0] o);
  gchild gc (.s(sub), .o(o));
endmodule
module top (output logic [7:0] o);
  bus_if b ();
  child c (.sub(b), .o(o));
endmodule
