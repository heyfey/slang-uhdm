module top #(parameter bit EN = 1'b1) (input logic [5:0] x, output logic [5:0] o);
  if (EN) begin : g
    logic [5:0] acc [8];
    always_comb begin
      acc[7] = x;
      acc = '{default: '0};
    end
    assign o = acc[7];
  end
endmodule
