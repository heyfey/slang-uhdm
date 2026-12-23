localparam D = 6;
module dut;
  if (1) begin : g
    struct packed { logic [D-1:0] a; } s;
  end
endmodule
