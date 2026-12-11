module top (input logic [7:0] x, output logic [7:0] o);
  int v;
  always_comb begin
    v = 0;
    v[7] = x[0];
  end
  assign o = v[7:0];
endmodule
