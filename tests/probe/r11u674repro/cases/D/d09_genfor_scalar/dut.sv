module top (input logic a, output logic y [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    logic s, f;
    assign s = a;
    assign f = s;
    assign y[r] = f;
  end
endmodule
