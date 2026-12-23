interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module child (bus_if sub, output logic [7:0] o, o2);
  for (genvar i = 0; i < sub.L; i++) begin : g
    assign o[i] = sub.d[i];
  end
  for (genvar j = 0; j < sub.L; j++) begin : h
    assign o2[j] = sub.d[j];
  end
endmodule
module top (output logic [7:0] o, o2);
  bus_if b ();
  child c (.sub(b), .o(o), .o2(o2));
endmodule
