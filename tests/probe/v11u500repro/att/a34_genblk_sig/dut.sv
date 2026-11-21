// v11u500 attack: signal over a type parameter declared in a generate block, $bits read there.
module leaf #(parameter type d_t = logic [4:0]) (output logic o);
  if (1) begin : g
    d_t s;
    localparam int SW = $bits(s);
    assign s = '0;
  end
  assign o = g.s[0];
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.d_t(logic [1:0])) u2 (.o(o2));
endmodule
