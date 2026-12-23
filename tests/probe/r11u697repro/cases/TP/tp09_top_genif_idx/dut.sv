module top (input logic [1:0] p, output logic [15:0] o);
  if (1) begin : g
    logic [3:0][15:0] mem;
    logic [1:0] q;
    assign q = p;
    assign o = mem[q];
  end
endmodule
