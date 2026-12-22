module top(output longint o);
  function automatic longint pick(longint k);
    if (k > 64'd4000000000) return 7;
    return 5;
  endfunction
  assign o = pick(64'd5000000000);
endmodule
