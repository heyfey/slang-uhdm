module child2(input logic [3:0] i, input logic [3:0] j, output logic [3:0] o);
  assign o = i ^ j;
endmodule
module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
  localparam int N = 4;
  logic [7:0] wide;
  assign wide = {a, b};
  if (1) begin : g
    child2 u(.i(inc(a ^ b)), .j(wide[N-1:0]), .o(y));
  end
endmodule
