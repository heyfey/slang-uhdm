module top (input logic [7:0] x, output logic [7:0] o, output logic [7:0] q);
  logic [7:0] v;
  logic [7:0] w;
  always_comb begin
    v = '0;
    v[7] = x[0];
    v[3:0] = x[7:4];
    w = v;
  end
  assign o = v;
  assign q = w;
endmodule
