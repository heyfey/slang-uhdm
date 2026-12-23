interface bus_if #(parameter int P = 4);
  localparam int L = P*2;
  logic [15:0] d;
endinterface
module child #(parameter bit A = 0) (bus_if sub, output logic [7:0] o);
  if (A) begin : ga
    for (genvar i = 0; i < sub.L; i++) begin : g
      assign o[i] = sub.d[i];
    end
  end else begin : gb
    assign o = 0;
  end
endmodule
module top (output logic [7:0] o);
  bus_if b ();
  child c (.sub(b), .o(o));
endmodule
