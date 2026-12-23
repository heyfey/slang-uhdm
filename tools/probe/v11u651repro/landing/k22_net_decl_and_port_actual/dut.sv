module ch(input logic [7:0] d, output logic [31:0] q);
  assign q = d;
endmodule
module top(output logic [31:0] o);
  function automatic int f(int a);
    return a + 3;
  endfunction
  localparam logic [7:0] P = f(1);
  wire [7:0] w = P;
  logic [31:0] q;
  ch c (.d(P), .q(q));
  assign o = q + w;
endmodule
