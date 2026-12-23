module ch(output logic [31:0] q);
  function automatic int f(int a);
    return a + 3;
  endfunction
  localparam logic [7:0] P = f(1);
  assign q = P;
endmodule
module top(output logic [31:0] o [5]);
  for (genvar i = 0; i < 3; i++) begin : l
    ch c (.q(o[i]));
  end
  if (1) begin : g
    ch c (.q(o[3]));
  end
  ch c2 (.q(o[4]));
endmodule
