module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  if (EN) begin : g
    logic [7:0] v;
    always_comb begin
      v[7] = x[0];
      begin : b
        logic [7:0] v;
        v = x;
        o2 = v;
      end
    end
    assign o = v;
  end
endmodule
