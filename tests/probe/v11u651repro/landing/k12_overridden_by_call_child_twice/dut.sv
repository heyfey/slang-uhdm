module ch #(parameter logic [7:0] P = 8'd1)(output logic [31:0] q);
  assign q = P;
endmodule
module top(output logic [31:0] o [3]);
  function automatic int f(int a);
    return a + 3;
  endfunction
  ch #(.P(f(1))) c0 (.q(o[0]));
  ch #(.P(f(2))) c1 (.q(o[1]));
  ch c2 (.q(o[2]));
endmodule
