module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    wire [7:0] w;
    logic [7:0] v;
    assign w = x;
    always_comb begin
      v = w;
      v[7] = w[0];
    end
    assign o = v;
  end
endmodule
