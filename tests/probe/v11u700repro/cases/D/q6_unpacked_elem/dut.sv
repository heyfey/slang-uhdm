module blk #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  for (genvar k = 0; k < 3; k++) begin : st
    typedef logic [W-1:0] t_t;
    t_t v [2];
    assign v[0] = '0;
  end
  assign o = i;
endmodule
module top (input logic [7:0] i, input logic [3:0] j, output logic [7:0] o, output logic [3:0] p);
  blk #(.W(8)) u0 (.i(i), .o(o));
  blk #(.W(4)) u1 (.i(j), .o(p));
endmodule
