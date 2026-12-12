module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef union packed { logic [3:0] a; logic [3:0] b; } t_t;
    t_t v;
    assign v = i[3:0];
    assign o[3:0] = v;
  end
endmodule
