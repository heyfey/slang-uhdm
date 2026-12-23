module top #(parameter bit EN = 1'b1) (input logic [5:0] x, output logic [5:0] o);
  if (EN) begin : g
    logic [5:0] acc [8];
    logic [5:0] cp [8];
    always_comb begin
      acc[7] = x;
      cp = acc;
    end
    assign o = cp[7];
  end
endmodule
