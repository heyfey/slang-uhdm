module top(output logic [7:0] o);
  assign o = get();
  function automatic logic [7:0] get();
    logic [7:0] a [2] = '{8'h1, 8'h2};
    return a[1];
  endfunction
endmodule
