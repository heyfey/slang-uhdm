module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    logic [1:0][3:0] v;
    always_comb begin
      v = '0;
      v[1][2] = x[0];
    end
    assign o = v;
  end
endmodule
