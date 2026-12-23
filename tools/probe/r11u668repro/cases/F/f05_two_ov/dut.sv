module bm #(parameter int unsigned W = 4, parameter int unsigned Seed = 3) (input logic [W-1:0] d, output logic [W-1:0] m);
  typedef logic mask_t [W];
  mask_t Mask;
  assign Mask = get_mask(Seed);
  for (genvar i = 0; i < W; i++) begin : gb
    assign m[i] = d[i] & Mask[i];
  end
  function automatic mask_t get_mask(input int unsigned seed);
    mask_t x;
    for (int unsigned i = 0; i < W; i++) x[i] = ((i + seed) % 3) != 0;
    return x;
  endfunction
endmodule
module top (input logic [7:0] d, output logic [7:0] m);
  bm #(.Seed(1)) u0 (.d(d[3:0]), .m(m[3:0]));
  bm #(.Seed(2)) u1 (.d(d[7:4]), .m(m[7:4]));
endmodule
