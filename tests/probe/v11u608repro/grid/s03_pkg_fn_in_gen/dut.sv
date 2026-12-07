package p;
  function automatic logic [3:0] f(logic [3:0] x); return ~x; endfunction
endpackage
module top (output logic [3:0] o0, o1);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [3:0] w;
    assign w = p::f(i);
  end
  assign o0 = g[0].w; assign o1 = g[1].w;
endmodule
