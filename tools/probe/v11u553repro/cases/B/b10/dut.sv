module sub #(parameter logic [3:0] P = 4'h0, parameter Q = 0) (output logic [3:0] o);
  if (P[0]) begin : g1
    assign o = P;
  end else begin : g2
    assign o = ~P;
  end
endmodule
module dut (output logic [3:0] a, output logic [3:0] b);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d[3:2] = g[1:0];
    d[1:0] = g[3:2];
    return d;
  endfunction
  sub #(.P(f(4'b0100))) u1 (.o(a));
  sub #(.P(4'h2), .Q(f(4'b1000))) u2 (.o(b));
endmodule
