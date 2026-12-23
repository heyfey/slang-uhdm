module top #(parameter bit EN = 1'b1) (input logic [5:0] x, output logic [5:0] o);
  if (EN) begin : g
    logic [5:0] acc [8];
    always_comb begin
      acc = '{default: '0};
      acc[6] = x;
      acc[7] = x;
    end
    assign o = acc[7];
  end
endmodule
