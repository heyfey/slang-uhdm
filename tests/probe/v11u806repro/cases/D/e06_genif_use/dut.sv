module c #(parameter W = 2)(output [31:0] o);
  localparam S = W;
  if (S > 4) begin : g
    assign o = 1;
  end else begin : h
    assign o = 0;
  end
endmodule
module dut(output [31:0] o);
  c u(o);
  defparam u.W = 6;
endmodule
