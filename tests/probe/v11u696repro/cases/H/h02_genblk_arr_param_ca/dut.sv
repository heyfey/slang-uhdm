module top #(parameter int P = 1) (input logic [3:0] d, output logic y);
  for (genvar i = 0; i < 3; ++i) begin : g
    logic [3:0] s;
    assign s = d ^ i[3:0];
  end
  assign y = g[P].s[0];
endmodule
