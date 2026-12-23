interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module child (bus_if sub, output logic [7:0] o);
  for (genvar i = 0; i < sub.L; i++) begin : g
    assign o[i] = sub.d[i];
  end
endmodule
module mid (output logic [7:0] o);
  bus_if b ();
  child c (.sub(b), .o(o));
endmodule
module top (output logic [7:0] o, o2);
  mid m1 (.o(o));
  mid m2 (.o(o2));
endmodule
