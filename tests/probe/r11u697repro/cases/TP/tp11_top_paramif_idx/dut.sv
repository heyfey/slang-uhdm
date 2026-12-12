module top #(parameter int D = 4) (input logic [1:0] p, output logic [15:0] o);
  if (D > 1) begin : g
    logic [15:0] mem [D];
    logic [1:0] q;
    assign q = p;
    assign o = mem[q];
  end
endmodule
