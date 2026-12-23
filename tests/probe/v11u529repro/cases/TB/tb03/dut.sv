module top(input logic [1:0] sel, output logic [3:0] o);
  typedef logic [3:0] nib_t [0:3];
  always_comb begin : blk
    nib_t n;
    n[0] = 4'h1; n[1] = 4'h2; n[2] = 4'h4; n[3] = 4'h8;
    o = n[sel];
  end
endmodule
