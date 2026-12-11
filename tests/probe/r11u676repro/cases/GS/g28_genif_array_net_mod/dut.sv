module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  logic [7:0] m [2];
  if (EN) begin : g
    always_comb begin
      m = '{default: '0};
      m[1] = x;
    end
  end
  assign o = m[1];
endmodule
