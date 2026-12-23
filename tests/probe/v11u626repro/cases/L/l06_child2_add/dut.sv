module chld(output logic [7:0] o);
  if (1) begin : gc
    logic [7:0] q;
    assign q = 1'b1 ? (8'd2 + 8'd3) : 8'd6;
  end
endmodule
module dut(output logic [7:0] o1, o2);
  chld u1(.o(o1));
  chld u2(.o(o2));
endmodule
