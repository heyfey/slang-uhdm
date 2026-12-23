module top(output logic [7:0] o);
  function automatic logic [7:0] bar(int a);
    return a + 2;
  endfunction
  logic [7:0] w = bar(4);
  assign o = w;
endmodule
