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
module dut (input logic [7:0] d, output logic [7:0] o, output logic [3:0] o2);
  leaf #(.W(4), .Seed(1)) u (.d(d[3:0]), .o(o[3:0]));
  leaf ud (.d(d[3:0]), .o(o2));
endmodule
