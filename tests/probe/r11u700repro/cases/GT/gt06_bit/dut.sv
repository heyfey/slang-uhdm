module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef bit [3:0] t_t;
    t_t v;
    assign v = i[3:0];
    assign o[3:0] = v;
  end
endmodule
