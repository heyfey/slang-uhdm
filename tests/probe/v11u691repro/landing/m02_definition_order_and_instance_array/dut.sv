module dut (input logic [7:0] d, output logic [7:0] o, output logic [3:0] o2, o3);
  wrap w0 (.d(d[3:0]), .o(o2));
  leaf #(.W(4), .Seed(2)) ua [2] (.d(d), .o(o));
  leaf ud (.d(d[7:4]), .o(o3));
endmodule
module wrap (input logic [3:0] d, output logic [3:0] o);
  logic [3:0] t;
  leaf #(.Seed(6)) x (.d(d), .o(t));
  leaf #(.Seed(7)) y (.d(t), .o(o));
endmodule
module leaf #(parameter int unsigned W = 4, parameter int unsigned Seed = 3) (input logic [W-1:0] d, output logic [W-1:0] o);
  typedef logic mask_t [W];
  mask_t Mask;
  assign Mask = get_mask(Seed);
  for (genvar i = 0; i < W; i++) begin : g
    assign o[i] = d[i] & Mask[i];
  end
  function automatic mask_t get_mask(input int unsigned seed);
    mask_t m;
    for (int unsigned i = 0; i < W; i++) m[i] = ((i + seed) % 3) != 0;
    return m;
  endfunction
endmodule
