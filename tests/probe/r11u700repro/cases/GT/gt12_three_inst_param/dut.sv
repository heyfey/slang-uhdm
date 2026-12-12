module child #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  if (W > 2) begin : g
    typedef logic [W-1:0] t_t;
    t_t v;
    assign v = i;
    assign o = v;
  end
endmodule
module top (input logic [7:0] i, output logic [7:0] o1, o2, o3);
  child #(.W(8)) u1 (.i(i), .o(o1));
  child #(.W(4)) u2 (.i(i[3:0]), .o(o2[3:0]));
  child u3 (.i(i), .o(o3));
endmodule
