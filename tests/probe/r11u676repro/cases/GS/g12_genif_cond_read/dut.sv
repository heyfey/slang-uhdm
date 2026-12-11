module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    logic [7:0] v;
    always_comb begin
      v[7] = x[0];
      if (v != 0) o = v;
      else o = x;
    end
  end
endmodule
