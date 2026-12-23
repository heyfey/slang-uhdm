module top (input logic [7:0] x, output logic [7:0] o [3], output logic [7:0] p [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] v;
    logic [7:0] w;
    always_comb begin
      v = '0;
      v[7] = x[0];
      v[3:0] = x[7:4];
      w = v;
    end
    assign o[i] = v;
    assign p[i] = w;
  end
endmodule
