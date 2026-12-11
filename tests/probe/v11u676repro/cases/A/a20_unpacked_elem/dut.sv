module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  if (EN) begin : g
    logic [7:0] v [2];
    always_comb begin
      v[0] = x;
      v[1] = ~x;
      o2 = v[0];
    end
    assign o = v[1];
  end
endmodule
