module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [7:0] t_t;
    logic v = 1'b1;
    assign o = {7'd0, v} ^ i;
  end
endmodule
