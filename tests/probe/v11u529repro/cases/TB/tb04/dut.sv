module top(input logic [1:0] sel, output logic [3:0] o, output logic [3:0] p);
  typedef logic [3:0] nib_t [4];
  always_comb begin
    nib_t n;
    for (int i = 0; i < 4; i++) n[i] = 4'(i * 3);
    o = n[sel];
  end
  always_comb begin
    automatic nib_t m = '{4'd9, 4'd8, 4'd7, 4'd6};
    p = m[sel];
  end
endmodule
