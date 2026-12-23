interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module child (bus_if sub, output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < sub.P; j++) begin : h
      assign o[i*4+j] = sub.d[j];
    end
  end
endmodule
module top (output logic [7:0] o);
  bus_if b ();
  child c (.sub(b), .o(o));
endmodule
