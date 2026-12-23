interface ifc (input logic [1:0] p);
  logic [7:0] o;
  if (1) begin : g
    logic [7:0] mem [4];
    logic [1:0] q;
    assign mem = '{8'd1, 8'd2, 8'd3, 8'd4};
    assign q = p;
    assign o = mem[q];
  end
endinterface
module top (input logic [1:0] p, output logic [7:0] o);
  ifc i (.p(p));
  assign o = i.o;
endmodule
