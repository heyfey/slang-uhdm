module bm #(parameter int unsigned W = 4) (input logic [W-1:0] d, output logic [W-1:0] o);
  typedef logic mask_t [W];
  mask_t M;
  for (genvar i = 0; i < W; i++) begin : g
    assign M[i] = d[i];
    assign o[i] = M[i];
  end
endmodule
module top(input logic [7:0] d, output logic [7:0] o, output logic [3:0] p);
  bm #(.W(8)) a (.d(d), .o(o));
  bm b (.d(d[3:0]), .o(p));
endmodule
