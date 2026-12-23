module ch(output logic [31:0] q);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  assign q = f(2);
endmodule
module top(output logic [31:0] o [4]);
  for (genvar i = 0; i < 2; i++) begin : l
    ch c (.q(o[i]));
  end
  ch c1 (.q(o[2]));
  ch c2 (.q(o[3]));
endmodule
