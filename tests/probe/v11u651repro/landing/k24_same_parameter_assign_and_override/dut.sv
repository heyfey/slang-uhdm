module ch #(parameter logic [7:0] V = 0)(output logic [31:0] q);
  assign q = V;
endmodule
module top(output logic [31:0] o);
  function automatic int f(int a);
    return a + 3;
  endfunction
  localparam logic [7:0] P = f(1);
  logic [31:0] q;
  ch #(.V(P)) c (.q(q));
  assign o = P;
endmodule
