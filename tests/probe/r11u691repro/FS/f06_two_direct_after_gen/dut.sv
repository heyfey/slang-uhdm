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
module dut (input logic [15:0] d, output logic [15:0] o);
  for (genvar h = 0; h < 2; h++) begin : gh
    leaf #(.W(4), .Seed(h + 1)) u (.d(d[h*4 +: 4]), .o(o[h*4 +: 4]));
  end
  leaf ud (.d(d[11:8]), .o(o[11:8]));
  leaf #(.Seed(5)) ue (.d(d[15:12]), .o(o[15:12]));
endmodule
