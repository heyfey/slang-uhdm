module top (input logic [7:0] x, output logic [7:0] o, output logic [7:0] p);
  logic [7:0] v;
  if (1) begin : g
    always_comb begin
      v = '0;
      v[7] = x[0];
    end
  end
  if (1) begin : h
    always_comb p = v;
  end
  assign o = v;
endmodule
