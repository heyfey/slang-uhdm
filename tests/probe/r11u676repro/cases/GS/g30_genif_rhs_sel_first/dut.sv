module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    logic [7:0] v;
    logic w;
    always_comb begin
      v = x;
      w = v[3];
      v[7] = w;
    end
    assign o = v;
  end
endmodule
