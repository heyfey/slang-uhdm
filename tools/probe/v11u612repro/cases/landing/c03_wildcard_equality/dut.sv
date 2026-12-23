module dut #(parameter logic [3:0] MODE = 4'b1010) (output logic o);
  localparam bit HIT = (MODE ==? 4'b1x1x);
  assign o = HIT;
endmodule
