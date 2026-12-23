module top (input logic [7:0] d, output logic [7:0] o);
  typedef logic [3:0] nib_t [2];
  always_comb begin
    nib_t n;
    n[0] = d[3:0];
    n[1] = d[7:4];
    o = {n[0], n[1]};
  end
endmodule
