module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  logic [7:0] v;
  always_comb v[7] = x[0];
  if (EN) begin : g
    always_comb begin
      v[6:0] = '0;
      o2 = v;
    end
  end
  assign o = v;
endmodule
