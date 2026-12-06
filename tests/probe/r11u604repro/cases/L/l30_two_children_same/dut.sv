interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module child (bus_if sub, output logic [7:0] o);
  for (genvar i = 0; i < sub.L; i++) begin : g
    assign o[i] = sub.d[i];
  end
endmodule
module child2 (bus_if s2, output logic [7:0] o);
  for (genvar i = 0; i < s2.L; i++) begin : g
    assign o[i] = s2.d[i];
  end
endmodule
module top (output logic [7:0] o, o2);
  bus_if b ();
  child c (.sub(b), .o(o));
  child2 c2 (.s2(b), .o(o2));
endmodule
