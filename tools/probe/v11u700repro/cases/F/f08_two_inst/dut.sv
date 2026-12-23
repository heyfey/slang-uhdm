module blk #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  typedef logic [W-1:0] t_t;
  if (1) begin : g
    function automatic t_t f(t_t x);
      t_t r;
      r = x;
      return r;
    endfunction
    assign o = f(i);
  end
endmodule
module top (input logic [7:0] i, input logic [3:0] j, output logic [7:0] o, output logic [3:0] p);
  blk #(.W(8)) u0 (.i(i), .o(o));
  blk #(.W(4)) u1 (.i(j), .o(p));
endmodule
