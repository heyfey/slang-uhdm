module chld #(parameter bit P = 0) (output logic [7:0] o);
  logic [7:0] r;
  if (1) begin : gc
    assign r = P ? 8'd5 : 8'd6;
  end
  assign o = r;
endmodule
module dut(output logic [7:0] o1, o2);
  chld #(.P(1)) u1(.o(o1));
  chld #(.P(0)) u2(.o(o2));
endmodule
