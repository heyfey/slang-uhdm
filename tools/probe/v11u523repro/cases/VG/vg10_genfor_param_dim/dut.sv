typedef logic [7:0] by_t;
module sub #(parameter int W = 2) (input logic [7:0] d, input logic [W-1:0] m, output logic [8*W-1:0] o);
  for (genvar i = 0; i < 1; i++) begin : g
    by_t [W-1:0] be;
    for (genvar k = 0; k < W; k++) begin : b
      assign be[k] = m[k] ? d : '0;
    end
    assign o = be;
  end
endmodule
module top(input logic [7:0] d, input logic [3:0] m, output logic [31:0] o);
  sub #(.W(4)) u(.d(d), .m(m), .o(o));
endmodule
