module leaf #(parameter int unsigned W = 4, parameter int unsigned Seed = 3) (input logic [W-1:0] d, output logic [W-1:0] o);
  typedef logic mask_t [W];
  mask_t Mask;
  assign Mask = get_mask(Seed);
  assign o = d;
  function automatic mask_t get_mask(input int unsigned seed);
    mask_t m;
    for (int unsigned i = 0; i < W; i++) m[i] = ((i + seed) % 3) != 0;
    return m;
  endfunction
endmodule
module mid (input logic [3:0] d, output logic [3:0] o);
  for (genvar h = 0; h < 1; h++) begin : gm
    leaf um (.d(d), .o(o));
  end
endmodule
module dut (input logic [7:0] d, output logic [7:0] o);
  mid m (.d(d[3:0]), .o(o[3:0]));
  leaf #(.Seed(1)) ux (.d(d[7:4]), .o(o[7:4]));
endmodule
