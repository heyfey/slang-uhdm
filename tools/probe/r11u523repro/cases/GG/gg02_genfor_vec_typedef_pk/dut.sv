module top (input logic [1:0] s, output logic [1:0][15:0] o);
  typedef logic [7:0] b_t;
  for (genvar i = 0; i < 2; i++) begin : g
    b_t [1:0] be;
    assign be[0] = {8{s[i]}};
    assign be[1] = 8'h5a;
    assign o[i] = be;
  end
endmodule
