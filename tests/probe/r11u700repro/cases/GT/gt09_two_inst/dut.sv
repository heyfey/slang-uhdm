module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [3:0] t_t;
    t_t v;
    assign v = i[3:0];
    assign o[3:0] = v;
  end
endmodule
module wrap (input logic [7:0] i, output logic [7:0] o, o2);
  top u1 (.i(i), .o(o));
  top u2 (.i(i), .o(o2));
endmodule
