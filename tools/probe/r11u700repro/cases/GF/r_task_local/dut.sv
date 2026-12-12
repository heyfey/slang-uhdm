module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  typedef logic [W-1:0] t_t;
  if (1) begin : g
    task automatic tk(input t_t x, output t_t y);
      t_t r;
      r = x;
      y = r;
    endtask
    always_comb tk(i, o);
  end
endmodule
