module top #(parameter int unsigned W = 4) (input logic [W-1:0] d, output logic [W-1:0] o);
  typedef logic mask_t [W];
  mask_t M;
  assign M = get_mask(3);
  for (genvar i = 0; i < W; i++) begin : g
    assign o[i] = d[i] & M[i];
  end
  function automatic mask_t get_mask(input int unsigned seed);
    mask_t m;
    for (int unsigned i = 0; i < W; i++) m[i] = ((i + seed) % 3) != 0;
    return m;
  endfunction
endmodule
