module dut #(parameter logic [3:0] MODE = 4'b1010,
             parameter bit IS_A = (MODE === 4'b1010)) (output logic o);
  assign o = IS_A;
endmodule
