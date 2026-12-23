localparam D = 6;
module dut;
  if (1) begin : g
    typedef logic [D-1:0] t_t;
    t_t r;
  end
endmodule
