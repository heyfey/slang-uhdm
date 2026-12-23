module m #(parameter int W = 8) (input logic [3:0] a, output logic [71:0] o);
  if (1) begin : g
    logic [71:0] v;
    assign v = {64'h1, 8'h2};
    assign o = v;
  end
endmodule
module dut (input logic [3:0] a, output logic [71:0] o);
  m u (.a(a), .o(o));
endmodule
