module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  if (EN) begin : g
    logic [7:0] v;
    if (1) begin : h
      for (genvar i = 0; i < 1; i++) begin : k
        always_comb begin
          v = '0;
          v[7] = x[0];
        end
      end
    end
    assign o = v;
  end
endmodule
