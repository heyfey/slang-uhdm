// v11u500 attack: $bits(T) in a generate condition.
module leaf #(parameter type d_t = logic [4:0]) (output logic o);
  localparam int D = $bits(d_t);
  if ($bits(d_t) > 4) begin : g_wide
    localparam int K = $bits(d_t) - 4;
    assign o = 1'b1;
  end else begin : g_narrow
    assign o = 1'b0;
  end
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [2:0])) u2 (.o(o2));
endmodule
