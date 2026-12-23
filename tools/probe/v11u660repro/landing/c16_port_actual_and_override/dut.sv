module ch #(parameter int W = 1)(input logic [31:0] d, output logic [31:0] q);
  assign q = d + W;
endmodule
module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  ch #(.W(f(2))) c (.d(f(1)), .q(o));
endmodule
