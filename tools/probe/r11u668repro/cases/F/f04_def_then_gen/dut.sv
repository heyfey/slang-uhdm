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
module top (input logic [7:0] d, output logic [7:0] m, output logic [3:0] m2);
  bm ud (.d(d[3:0]), .m(m2));
  for (genvar h = 0; h < 2; h++) begin : g
    bm #(.W(4), .Seed(h + 1)) u (.d(d[h*4 +: 4]), .m(m[h*4 +: 4]));
  end
endmodule
