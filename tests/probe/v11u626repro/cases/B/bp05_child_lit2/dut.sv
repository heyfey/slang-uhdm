module chld(output logic [7:0] o);
  logic [7:0] r;
  if (1) begin : gc
    assign r = 1'b1 ? 8'h5 : 8'd0;
  end
  assign o = r;
endmodule
module dut(output logic [7:0] o1, o2);
  chld u1(.o(o1));
  chld u2(.o(o2));
endmodule
