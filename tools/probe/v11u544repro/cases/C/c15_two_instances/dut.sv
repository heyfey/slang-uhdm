module sub #(parameter int P = 2) (input logic [7:0] a, output logic [7:0] o);
  if (P > 0) begin : g
    function automatic logic [7:0] f(logic [7:0] x);
      return x + P;
    endfunction
    assign o = f(a);
  end else begin : h
    assign o = a;
  end
endmodule
module dut (input logic [7:0] a, output logic [7:0] o1, o2);
  sub #(.P(1)) u1 (.a(a), .o(o1));
  sub #(.P(0)) u2 (.a(a), .o(o2));
endmodule
