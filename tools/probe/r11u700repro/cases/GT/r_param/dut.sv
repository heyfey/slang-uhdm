module top (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    typedef logic [7:0] t_t;
    localparam t_t P = 'hA5;
    assign o = P ^ i;
  end
endmodule
