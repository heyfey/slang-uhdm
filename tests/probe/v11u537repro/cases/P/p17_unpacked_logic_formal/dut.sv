module top(output logic [3:0] o);
  assign o = get('{4'd5, 4'd6});
  function automatic logic [3:0] get(logic [3:0] a [2]);
    return a[0];
  endfunction
endmodule
