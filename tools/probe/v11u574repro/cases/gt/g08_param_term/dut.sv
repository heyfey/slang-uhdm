module dut #(parameter logic P = 1'b1)(input logic a, output wire o1, o2);
  and g1(o1, a, P);
  and g2(o2, a, 4'd3);
endmodule
