module top(output logic [3:0] o);
  assign o = get();
  function automatic logic [3:0] get();
    logic [3:0] a [2] = '{4'h3, 4'h5};
    return a[0];
  endfunction
endmodule
