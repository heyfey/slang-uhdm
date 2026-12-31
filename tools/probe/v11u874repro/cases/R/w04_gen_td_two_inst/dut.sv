module blk #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  typedef logic [W-1:0] t_t;
  if (1) begin : g
    function automatic t_t f(t_t x);
      return x;
    endfunction
    assign o = f(i);
  end
endmodule
module top;
  logic [7:0] a, b;
  logic [3:0] c, d;
  blk #(.W(8)) u0(.i(a), .o(b));
  blk #(.W(4)) u1(.i(c), .o(d));
endmodule
