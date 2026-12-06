interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module child (bus_if sub, output logic [7:0] o, o2);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [sub.L-1:0] x;
    assign x = sub.d[7:0];
  end
  assign o = 0;
  assign o2 = 0;
endmodule
module top (output logic [7:0] o, o2);
  bus_if b ();
  child c (.sub(b), .o(o), .o2(o2));
endmodule
